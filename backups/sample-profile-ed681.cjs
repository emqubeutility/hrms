// LOCAL sample data for the My profile page of ED-681. Run from the repo root with the backend running.
// Remove the extra sections later with: DELETE FROM employee_highlights WHERE "employeeId" = 6;
require('dotenv/config');
const { Client } = require('pg');
const B = 'http://localhost:3000/api/v1';

(async () => {
  const url = process.env.DATABASE_URL;
  if (!/@(localhost|127\.0\.0\.1)[:/]/.test(url)) throw new Error('Local database only');
  const login = await (await fetch(B + '/auth/dev-login', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ username: 'ea-315' }) })).json();
  const H = { authorization: 'Bearer ' + (login.data?.accessToken ?? login.accessToken), 'content-type': 'application/json' };
  const db = new Client({ connectionString: url });
  await db.connect();
  const id = (await db.query(`SELECT id FROM employees WHERE "employeeCode" = 'ED-681'`)).rows[0].id;
  const values = (await (await fetch(`${B}/employees/${id}/profile`, { headers: H })).json()).data.values;

  const additions = {
    personal: { bloodGroup: 'B+', religion: 'Hindu', languages: ['English', 'Hindi', 'Malayalam'], officialMobile: '+971 50 000 0681', officialEmail: 'arun.sample@example.com', emergencyName: 'Sample Contact', emergencyNumber: '+971 50 000 2210', presentAddress: ['Dubai', 'Dubai', 'Al Barsha', 'Sample Street', 'Building 12', '00000'] },
    organization: { workLocation: 'Head office, 3rd floor', payrollSite: '19' },
    attendance: { weeklyOff: 'Saturday, Sunday' },
    bank: { bankName: 'Emirates NBD', bankBranch: 'Al Barsha', accountHolder: 'ARUN PADMAKUMAR REMABHAI', iban: 'AE070331234567890123456', swiftCode: 'EBILAEAD' },
    documents: { documents: [
      { documentType: 'Passport', documentNumber: 'W0090587', issueDate: '2017-01-24', expiryDate: '2027-01-23' },
      { documentType: 'Visa', documentNumber: 'SAMPLE-9034', issueDate: '2026-01-05', expiryDate: '2028-01-04' },
      { documentType: 'Emirates ID', documentNumber: 'SAMPLE-1176', issueDate: '2026-01-05', expiryDate: '2028-01-04' },
    ] },
  };
  for (const [section, extra] of Object.entries(additions)) {
    const res = await fetch(`${B}/employees/${id}/profile/${section}`, { method: 'PUT', headers: H, body: JSON.stringify({ data: { ...values[section], ...extra } }) });
    console.log(section, res.status, res.ok ? '' : (await res.text()).slice(0, 400));
  }

  const have = (await (await fetch(`${B}/employees/${id}/dependants`, { headers: H })).json()).data;
  if (!have.length) {
    const rel = (await db.query(`SELECT p.id, p.text FROM parameters p JOIN parameter_types t ON t.id = p."parameterTypeId" WHERE t.name ILIKE '%relation%'`)).rows;
    console.log('relations', rel.map((r) => r.text).join(', ') || 'none');
    for (const [firstName, lastName, want] of [['Sample', 'Spouse', /spouse|wife/i], ['Sample', 'Daughter', /daughter|child/i]]) {
      const res = await fetch(`${B}/employees/${id}/dependants`, { method: 'POST', headers: H, body: JSON.stringify({ firstName, lastName, relationTypeId: rel.find((r) => want.test(r.text))?.id }) });
      console.log('dependant', res.status);
    }
  }

  // Written directly: the profile API currently rejects every skill proficiency value.
  const skills = [{ skill: 'Network administration', proficiency: 'Expert' }, { skill: 'Cloud infrastructure', proficiency: 'Advanced' }, { skill: 'Team leadership', proficiency: 'Intermediate' }];
  await db.query(`UPDATE employee_profile_sections SET data = jsonb_set(data, '{skills}', $2::jsonb) WHERE "employeeId" = $1 AND "sectionKey" = 'education'`, [id, JSON.stringify(skills)]);

  await db.query(`DELETE FROM employee_highlights WHERE "employeeId" = $1`, [id]);
  const rows = [
    ['CAREER', 'IT Support Engineer', 'Joined', 'Dubai', '2026-01-05'],
    ['CAREER', 'Systems Administrator', 'Confirmed', 'Probation cleared', '2026-03-01'],
    ['CAREER', 'Senior Systems Engineer', 'Promotion', 'Grade G3', '2026-05-01'],
    ['CAREER', 'Moved to Dubai Head Office', 'Transfer', 'Branch change', '2026-07-01'],
    ['CAREER', 'IT Manager', 'Promotion', 'Current role', '2026-10-01'],
    ['AWARD', 'Perfect attendance', 'Q1 2026', null, '2026-03-31'],
    ['AWARD', 'Best idea', 'Q2 2026', null, '2026-06-30'],
    ['AWARD', 'Team player', 'Q3 2026', null, '2026-09-30'],
    ['AWARD', 'Star performer', 'Nov 2026', null, '2026-11-30'],
    ['KUDOS', 'Sujay CM', 'Got the office network back in an hour.', null, '2026-11-20'],
    ['KUDOS', 'Saritha Devi', 'Very patient with new joiners.', null, '2026-10-12'],
    ['KUDOS', 'Priya Nair', 'Made the laptop rollout painless.', null, '2026-09-03'],
    ['GOAL', 'Close support tickets', null, null, null, 90, 120],
    ['GOAL', 'Cloud migration', null, null, null, 60, 100],
    ['GOAL', 'Training hours', null, null, null, 28, 40],
    ['TRAINING', 'Cyber security awareness', 'Certificate · Mar 2026', null, '2026-03-10'],
    ['TRAINING', 'Cloud fundamentals', 'In progress', null, '2026-11-01'],
    ['ASSET', 'Laptop · Dell Latitude', 'Issued Jan 2026', null, '2026-01-05'],
  ];
  for (const [kind, title, detail, tag, date, current = null, target = null] of rows) {
    await db.query(`INSERT INTO employee_highlights ("employeeId", kind, title, detail, tag, "eventDate", current, target) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)`, [id, kind, title, detail, tag, date, current, target]);
  }
  console.log('highlights', rows.length);
  await db.end();
})();
