// Dummy leave requests for trying out the leave screens. Sent through the running API, so the usual
// checks, balances and attendance apply. Every request has the reason "SAMPLE-LV"; to undo one, cancel it in the app.
// Needs the development sign-in. Usage: node backups/sample-leave.cjs http://localhost:3000/api/v1
const B = process.argv[2] || 'http://localhost:3000/api/v1';
const tokens = {};
const call = async (method, path, user, body) => {
  if (user && !tokens[user]) {
    const l = await (await fetch(B + '/auth/dev-login', { method: 'POST', headers: { 'content-type': 'application/json' }, body: JSON.stringify({ username: user }) })).json();
    tokens[user] = l.data?.accessToken ?? l.data?.token;
  }
  const r = await fetch(B + path, { method, headers: { 'content-type': 'application/json', authorization: 'Bearer ' + tokens[user] }, body: body && JSON.stringify(body) });
  return { status: r.status, body: await r.json().catch(() => ({})) };
};
const why = (b) => JSON.stringify(b.message ?? b.error ?? b).slice(0, 160);
// [who, type code, from, to, what happens next]
const PLAN = [
  ['ea-320', 'AL', '2026-12-17', '2026-12-18', 'pending'],
  ['ea-318', 'AL', '2026-12-23', '2026-12-24', 'approve'],
  ['ea-352', 'AL', '2026-12-29', '2026-12-31', 'approve'],
  ['ea-316', 'STUDY', '2027-01-04', '2027-01-05', 'approve'],
  ['ea-320', 'STUDY', '2027-01-11', '2027-01-12', 'reject'],
  ['ed-681', 'AL', '2027-01-18', '2027-01-19', 'manager'],
  ['ea-318', 'AL', '2027-01-20', '2027-01-22', 'pending'],
  ['ea-352', 'STUDY', '2027-01-25', '2027-01-25', 'pending'],
  ['ea-315', 'AL', '2027-01-28', '2027-01-28', 'pending'],
  ['ea-320', 'AL', '2027-02-01', '2027-02-02', 'cancel'],
];
(async () => {
  const types = (await call('GET', '/leave/types', 'ea-315')).body.data;
  for (const [who, code, fromDate, toDate, next] of PLAN) {
    const type = types.find((t) => t.code === code);
    const a = await call('POST', '/leave/applications', who, { leaveTypeId: type.id, fromDate, toDate, reason: 'SAMPLE-LV' });
    if (a.status >= 300) { console.log(who, code, fromDate, 'not added:', why(a.body)); continue; }
    const id = a.body.data.id;
    let d;
    if (next === 'approve' || next === 'reject') d = await call('PUT', `/leave/applications/${id}/decision`, 'ea-315', { approve: next === 'approve' });
    if (next === 'manager') d = await call('PUT', `/leave/applications/${id}/decision`, 'ea-316', { approve: true });
    if (next === 'cancel') d = await call('PUT', `/leave/applications/${id}/cancel`, who);
    console.log(who, code, fromDate, next, d && d.status >= 300 ? 'but the next step failed: ' + why(d.body) : 'ok');
  }
})().catch((e) => console.log(e.message));
