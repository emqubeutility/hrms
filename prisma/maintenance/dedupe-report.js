// READ-ONLY report of duplicate rows that block the missing primary keys and unique indexes.
// It deletes nothing. Review the output, then use dedupe-apply.sql (written after review).
//
// Run from the project root:  node prisma/maintenance/dedupe-report.js

const root = require('path').resolve(__dirname, '..', '..');
require(root + '/node_modules/dotenv').config({ path: root + '/.env', quiet: true });
const { Client } = require(root + '/node_modules/pg');

const GROUPS = [
  {
    title: 'employees: duplicate id (primary key)',
    table: 'employees',
    key: 'id',
    // Rows that reference each employee, so you can see which copy is in use.
    refs: `(select count(*) from attendance a where a."employeeId" = t.id) as attendance_rows,
           (select count(*) from leave_applications l where l."employeeId" = t.id) as leave_applications,
           (select count(*) from leave_credits l where l."employeeId" = t.id) as leave_credits,
           (select count(*) from employees e where e."reportingToId" = t.id) as direct_reports`,
  },
  {
    title: 'leave_allocations: duplicate id (primary key)',
    table: 'leave_allocations',
    key: 'id',
    refs: `'' as refs`,
  },
  {
    title: 'menu_user_type_permissions: duplicate id (primary key)',
    table: 'menu_user_type_permissions',
    key: 'id',
    refs: `'' as refs`,
  },
];

const LEAVE_CREDIT_GROUP = {
  title: 'leave_credits: duplicate (employeeId, leaveTypeId, source, sourceRef) (unique index)',
  table: 'leave_credits',
  groupCols: ['employeeId', 'leaveTypeId', 'source', 'sourceRef'],
};

(async () => {
  const c = new Client({ connectionString: process.env.DATABASE_URL, ssl: { rejectUnauthorized: false } });
  await c.connect();

  for (const g of GROUPS) {
    const dup = await c.query(
      `select "${g.key}" as k from ${g.table} group by "${g.key}" having count(*) > 1 order by "${g.key}"`
    );
    console.log(`\n== ${g.title}: ${dup.rowCount} duplicated value(s)`);
    for (const { k } of dup.rows) {
      const rows = await c.query(
        `select t.*, ${g.refs} from ${g.table} t where t."${g.key}" = $1 order by t.ctid`,
        [k]
      );
      console.table(rows.rows);
    }
  }

  const lc = LEAVE_CREDIT_GROUP;
  const cols = lc.groupCols.map((x) => `"${x}"`).join(', ');
  const lcDup = await c.query(
    `select ${cols}, count(*) as copies from ${lc.table} group by ${cols} having count(*) > 1 order by ${cols}`
  );
  console.log(`\n== ${lc.title}: ${lcDup.rowCount} duplicated group(s)`);
  console.table(lcDup.rows.slice(0, 20));
  if (lcDup.rowCount > 20) console.log(`(showing 20 of ${lcDup.rowCount} groups)`);

  // Largest copy counts, to see whether these are one-off repeats or a bulk import.
  const bySource = await c.query(
    `select source, count(*) as duplicate_copies from (
       select source, "employeeId", "leaveTypeId", "sourceRef", count(*) as n
         from ${lc.table} group by 1,2,3,4 having count(*) > 1) d
       group by source order by duplicate_copies desc`
  );
  console.log('\nleave_credits duplicates by source:');
  console.table(bySource.rows);

  await c.end();
})().catch((e) => {
  console.error('ERR', e.message);
  process.exit(1);
});
