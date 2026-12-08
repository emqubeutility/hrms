// LOCAL sample leave so the dashboard chart has "on leave" data for the last working days.
// Remove later with: DELETE FROM attendance WHERE remarks = 'SAMPLE-LEAVE-NEW';
//                    DELETE FROM leave_applications WHERE reason = 'Sample leave (dashboard)';
// Attendance rows that already existed keep their old values in backups/sample-leave-week.before.json.
require('dotenv/config');
const fs = require('fs');
const path = require('path');
const { Client } = require('pg');

(async () => {
  const url = process.env.DATABASE_URL;
  if (!/@(localhost|127\.0\.0\.1)[:/]/.test(url)) throw new Error('Local database only');
  const db = new Client({ connectionString: url });
  await db.connect();
  const done = await db.query(`SELECT 1 FROM leave_applications WHERE reason = 'Sample leave (dashboard)' LIMIT 1`);
  if (done.rowCount) throw new Error('Already added');
  const type = (await db.query(`SELECT id FROM leave_types WHERE "isActive" ORDER BY "sortOrder", id LIMIT 1`)).rows[0].id;
  const code = (await db.query(`SELECT code FROM attendance_statuses WHERE code = 'ON_LEAVE'`)).rows[0].code;
  const ids = Object.fromEntries((await db.query(`SELECT "employeeCode" c, id FROM employees`)).rows.map((r) => [r.c, r.id]));
  // one separate leave per person and day
  const plan = [
    ['2026-12-02', ['EA-317']],
    ['2026-12-03', ['EA-318', 'EA-320']],
    ['2026-12-04', ['ED-714']],
    ['2026-12-07', ['EA-316', 'ED-568']],
    ['2026-12-08', ['EA-317', 'EA-320', 'ED-714']],
    ['2026-12-09', ['EA-318']],
  ];
  const before = [];
  await db.query('BEGIN');
  for (const [date, codes] of plan) {
    for (const c of codes) {
      const app = (await db.query(
        `INSERT INTO leave_applications ("employeeId","leaveTypeId","fromDate","toDate","requestedDays","totalDays",status,reason,"decidedAt","createdAt")
         VALUES ($1,$2,$3,$3,1,1,'APPROVED','Sample leave (dashboard)',$3::date - 2,$3::date - 5) RETURNING id`,
        [ids[c], type, date])).rows[0].id;
      const old = (await db.query(`SELECT * FROM attendance WHERE "employeeId" = $1 AND date = $2`, [ids[c], date])).rows[0];
      if (old) {
        before.push(old);
        await db.query(`UPDATE attendance SET "statusCode" = $1, "isPresent" = false, "lateMinutes" = 0, "firstInAt" = NULL, "lastOutAt" = NULL, "workedMinutes" = NULL, "leaveApplicationId" = $2 WHERE id = $3`, [code, app, old.id]);
      } else {
        await db.query(`INSERT INTO attendance ("employeeId", date, "statusCode", "leaveApplicationId", remarks) VALUES ($1,$2,$3,$4,'SAMPLE-LEAVE-NEW')`, [ids[c], date, code, app]);
      }
    }
  }
  fs.writeFileSync(path.join(__dirname, 'sample-leave-week.before.json'), JSON.stringify(before, (k, v) => (typeof v === 'bigint' ? String(v) : v), 1));
  await db.query('COMMIT');
  console.log('added', plan.reduce((n, p) => n + p[1].length, 0), 'leave days; attendance rows changed', before.length);
  await db.end();
})().catch((e) => { console.error(e.message); process.exit(1); });
