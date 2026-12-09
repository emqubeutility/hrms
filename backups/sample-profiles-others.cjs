// LOCAL sample data for My profile, for every employee except System Admin (EA-319) and ED-681 (own script).
// Only fills what is empty. Run from the repo root with the backend running.
// Remove the extra sections later with: DELETE FROM employee_highlights;
require('dotenv/config');
const { Client } = require('pg');
const B = 'http://localhost:3000/api/v1';

const empty = (v) => v === undefined || v === null || v === '' || (Array.isArray(v) && v.length === 0);
const iso = (d) => d.toISOString().slice(0, 10);

(async () => {
  const url = process.env.DATABASE_URL;
  if (!/@(localhost|127\.0\.0\.1)[:/]/.test(url)) throw new Error('Local database only');
  const login = await (await fetch(B + '/auth/dev-login', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ username: 'admin' }) })).json();
  const H = { authorization: 'Bearer ' + (login.data?.accessToken ?? login.accessToken), 'content-type': 'application/json' };
  const db = new Client({ connectionString: url });
  await db.connect();
  const people = (await db.query(`SELECT e.id, e."employeeCode" code, e.designation, e."dateOfJoining" joined, p.id pid, p.name, p."lastName" last FROM employees e JOIN profiles p ON p.id = e."profileId" WHERE e."employeeCode" NOT IN ('EA-319', 'ED-681') ORDER BY e.id`)).rows;
  const relations = (await db.query(`SELECT p.id, p.text FROM parameters p JOIN parameter_types t ON t.id = p."parameterTypeId" WHERE t.name ILIKE '%relation%'`)).rows;

  for (const [i, e] of people.entries()) {
    const n = String(i + 1).padStart(2, '0');
    const full = [e.name, e.last].filter(Boolean).join(' ');
    const get = await fetch(`${B}/employees/${e.id}/profile`, { headers: H });
    if (!get.ok) { console.log(e.code, 'cannot read profile', get.status); continue; }
    const profile = (await get.json()).data;
    const values = profile.values;
    const uae = profile.employee.country === 'AE';
    const options = (key) => profile.sections.flatMap((s) => s.groups.flatMap((g) => g.fields ?? [])).find((f) => f.key === key)?.optionItems ?? [];
    const results = [];

    /** Saves a section with only the missing keys added. */
    const fill = async (section, extra) => {
      const current = values[section];
      if (!current) return;
      const add = Object.fromEntries(Object.entries(extra).filter(([k, v]) => empty(current[k]) && !empty(v)));
      if (!Object.keys(add).length) return;
      const res = await fetch(`${B}/employees/${e.id}/profile/${section}`, { method: 'PUT', headers: H, body: JSON.stringify({ data: { ...current, ...add } }) });
      results.push(res.ok ? section : `${section} FAILED ${(await res.text()).slice(0, 250)}`);
    };

    const joined = new Date(e.joined.getTime() + 12 * 3600e3);
    await fill('personal', {
      dateOfBirth: `19${85 + i}-0${(i % 8) + 1}-1${i}`,
      gender: /saritha|ekta/i.test(full) ? 'Female' : 'Male',
      nationality: 'Indian',
      maritalStatus: i % 2 ? 'Single' : 'Married',
      firstName: e.name,
      lastName: e.last || 'Sample',
      bloodGroup: ['A+', 'B+', 'O+', 'AB+'][i % 4],
      languages: ['English', 'Hindi'],
      personalMobile: `+971 50 000 01${n}`,
      officialMobile: `+971 50 000 02${n}`,
      emergencyName: 'Sample Contact',
      emergencyNumber: `+971 50 000 03${n}`,
      presentAddress: uae ? ['Dubai', 'Dubai', 'Al Barsha', 'Sample Street', `Building ${i + 1}`, '00000'] : undefined,
    });
    // Some records hold the payroll site as a branch name; the API expects the option value for the same branch.
    const site = options('payrollSite').find((o) => o.label === values.organization?.payrollSite);
    if (site) values.organization.payrollSite = site.value;
    await fill('organization', { workLocation: 'Head office', legalEntityCountry: 'AE', department: 'HR', designation: e.designation });
    await fill('attendance', { weeklyOff: 'Saturday, Sunday', shift: options('shift')[0]?.value });
    await fill('bank', { bankName: 'Emirates NBD', bankBranch: 'Al Barsha', accountHolder: full, ...(uae ? { iban: 'AE070331234567890123456', swiftCode: 'EBILAEAD' } : {}) });

    // Documents: add the types the employee does not have yet.
    if (values.documents) {
      const have = values.documents.documents ?? [];
      const missing = ['Passport', 'Visa', 'Emirates ID']
        .filter((t) => !have.some((d) => d.documentType === t))
        .map((t, k) => ({ documentType: t, documentNumber: `SAMPLE-${n}${k}${k}`, issueDate: '2026-01-01', expiryDate: iso(new Date(Date.UTC(2028, i % 12, 10 + k))) }));
      if (missing.length) {
        const res = await fetch(`${B}/employees/${e.id}/profile/documents`, { method: 'PUT', headers: H, body: JSON.stringify({ data: { ...values.documents, documents: [...have, ...missing] } }) });
        results.push(res.ok ? 'documents' : `documents FAILED ${(await res.text()).slice(0, 250)}`);
      }
    }

    // Skills are written directly: the profile API currently rejects every proficiency value.
    const skills = JSON.stringify([{ skill: e.designation || 'Role skills', proficiency: 'Advanced' }, { skill: 'Teamwork', proficiency: 'Expert' }, { skill: 'Microsoft Office', proficiency: 'Intermediate' }]);
    await db.query(
      `INSERT INTO employee_profile_sections ("employeeId", "sectionKey", data, "updatedAt") VALUES ($1, 'education', jsonb_build_object('skills', $2::jsonb), now())
       ON CONFLICT ("employeeId", "sectionKey") DO UPDATE SET data = jsonb_set(employee_profile_sections.data, '{skills}', $2::jsonb)
       WHERE coalesce(jsonb_array_length(employee_profile_sections.data->'skills'), 0) = 0`,
      [e.id, skills],
    );

    const dependants = (await (await fetch(`${B}/employees/${e.id}/dependants`, { headers: H })).json()).data ?? [];
    if (!dependants.length && i % 2 === 0) {
      const relation = relations.find((r) => r.text === 'Parent');
      const res = await fetch(`${B}/employees/${e.id}/dependants`, { method: 'POST', headers: H, body: JSON.stringify({ firstName: 'Sample', lastName: 'Parent', relationTypeId: relation?.id }) });
      results.push(res.ok ? 'dependant' : `dependant FAILED ${res.status}`);
    }

    const existing = (await db.query(`SELECT count(*)::int c FROM employee_highlights WHERE "employeeId" = $1`, [e.id])).rows[0].c;
    if (!existing) {
      const role = e.designation || 'Team member';
      const start = iso(joined);
      const confirmed = iso(new Date(Date.UTC(joined.getUTCFullYear(), joined.getUTCMonth() + 3, 1)));
      const rows = [
        ['CAREER', role, 'Joined', 'Dubai', start],
        ['CAREER', role, 'Confirmed', 'Current role', confirmed],
        ['AWARD', 'Team player', 'Q2 2026', null, '2026-06-30'],
        ['AWARD', i % 2 ? 'Best idea' : 'Perfect attendance', 'Q3 2026', null, '2026-09-30'],
        ['KUDOS', 'Priya Nair', 'Always ready to help the team.', null, '2026-10-12'],
        ['KUDOS', 'Omar Ali', 'Reliable and quick to respond.', null, '2026-11-18'],
        ['GOAL', 'Training hours', null, null, null, 20 + i * 2, 40],
        ['GOAL', 'Yearly objectives', null, null, null, 55 + i * 5, 100],
        ['TRAINING', 'Workplace safety', 'Certificate · Mar 2026', null, '2026-03-10'],
        ['ASSET', 'Staff access card', `Issued ${joined.getUTCFullYear()}`, null, start],
      ];
      for (const [kind, title, detail, tag, date, current = null, target = null] of rows) {
        await db.query(`INSERT INTO employee_highlights ("employeeId", kind, title, detail, tag, "eventDate", current, target) VALUES ($1,$2,$3,$4,$5,$6,$7,$8)`, [e.id, kind, title, detail, tag, date, current, target]);
      }
      results.push('highlights');
    }
    console.log(e.code, full, '->', results.join(', ') || 'nothing missing');
  }
  await db.end();
})();
