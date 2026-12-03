-- DRAFT cleanup for duplicate rows that block the missing constraints.
-- NOT RUN. Review the output of dedupe-report.js first.
-- Run inside one transaction; every change is reversible until COMMIT.

BEGIN;

-- 1) leave_allocations: two rows share id 1 with different data. Renumber the extra copies.
--    No row is deleted; only the primary key changes.
UPDATE leave_allocations t
   SET id = nextval(pg_get_serial_sequence('leave_allocations', 'id'))
 WHERE t.ctid IN (
   SELECT ctid FROM (
     SELECT ctid, row_number() OVER (PARTITION BY id ORDER BY ctid) AS rn FROM leave_allocations
   ) x WHERE x.rn > 1
 );

-- 2) menu_user_type_permissions: four ids are used twice, each with a different
--    (userTypeId, menuItemId) pair. Renumber the extra copies; nothing is deleted.
UPDATE menu_user_type_permissions t
   SET id = nextval(pg_get_serial_sequence('menu_user_type_permissions', 'id'))
 WHERE t.ctid IN (
   SELECT ctid FROM (
     SELECT ctid, row_number() OVER (PARTITION BY id ORDER BY ctid) AS rn FROM menu_user_type_permissions
   ) x WHERE x.rn > 1
 );

-- 3) employees: TWO employees share id 1 (EA-315 and EA-319). Needs a decision on which
--    employee keeps id 1, and which leave_credits / employee references belong to whom.
--    Not automated. Ask before writing this part.

-- 4) leave_credits: 86 duplicated ACCRUAL groups (each pair is the same credit recorded twice).
--    Deleting one copy changes leave balances, so this part waits for the accrual decision.
--    Example of what it would look like, once confirmed (keeps the earliest copy):
--
-- DELETE FROM leave_credits t
--  WHERE t.ctid IN (
--    SELECT ctid FROM (
--      SELECT ctid, row_number() OVER (PARTITION BY "employeeId", "leaveTypeId", source, "sourceRef" ORDER BY ctid) AS rn
--        FROM leave_credits
--    ) x WHERE x.rn > 1
--  );

-- Check before COMMIT: the unique-key and primary-key counts must now be clean.
SELECT 'leave_allocations dup ids' AS check, count(*) - count(DISTINCT id) AS n FROM leave_allocations
UNION ALL
SELECT 'menu_user_type_permissions dup ids', count(*) - count(DISTINCT id) FROM menu_user_type_permissions;

-- If the checks above are 0 and the result looks right, run:  COMMIT;
-- Otherwise run:                                                ROLLBACK;
ROLLBACK;
