import { useEffect, useState, type CSSProperties } from 'react';
import Link from 'next/link';
import { useAuth } from '../lib/auth';
import { Dependant, EmployeeProfileResponse, getEmployeeDependants, getEmployeePhotoUrl, getEmployeeProfile } from '../lib/api';
import { AttendanceRow, getMyAttendance } from '../lib/attendance-marking-api';
import { getHighlights, type Highlights } from '../lib/highlights-api';
import { Icon, type IconName } from '../components/dashboard/ui';

/** Blocks switched off for now. Set one to true to bring it back. */
const SHOW = { family: false, kudos: false, goals: false, trainingAssets: false };
type Tab = 'Work' | 'Personal' | 'Contact' | 'Family' | 'Bank';
const TABS = (['Work', 'Personal', 'Contact', 'Family', 'Bank'] as Tab[]).filter((t) => t !== 'Family' || SHOW.family);
const DAY = 86400000;
const ATTENDANCE_DAYS = 45;

/** Calendar dates are read as UTC so they never slip a day. */
const parse = (value: string) => new Date(`${value.slice(0, 10)}T00:00:00Z`);
const isoDay = (time: number) => new Date(time).toISOString().slice(0, 10);
const date = (value: string) => {
  const d = value ? parse(value) : null;
  return d && !isNaN(d.getTime()) ? d.toLocaleDateString('en-GB', { day: 'numeric', month: 'short', year: 'numeric', timeZone: 'UTC' }) : value;
};
const daysUntil = (value: string): number | null => {
  const d = value ? parse(value) : null;
  return d && !isNaN(d.getTime()) ? Math.round((d.getTime() - parse(isoDay(Date.now())).getTime()) / DAY) : null;
};
const initialsOf = (name: string) => name.split(/\s+/).filter(Boolean).slice(0, 2).map((w) => w[0]).join('').toUpperCase();
const lastFour = (value: string) => (value ? `•••• ${value.slice(-4)}` : '');
const tenure = (joined: string) => {
  const from = parse(joined);
  const now = new Date();
  let months = (now.getFullYear() - from.getUTCFullYear()) * 12 + now.getMonth() - from.getUTCMonth();
  if (now.getDate() < from.getUTCDate()) months -= 1;
  if (isNaN(months) || months < 0) return '—';
  return months < 12 ? `${months}m` : `${Math.floor(months / 12)}y ${months % 12}m`;
};

function CopyButton({ value }: { value: string }) {
  const [done, setDone] = useState(false);
  return (
    <button type="button" onClick={() => navigator.clipboard?.writeText(value).then(() => setDone(true)).catch(() => {})} onBlur={() => setDone(false)}>
      {done ? 'Copied' : 'Copy'}
    </button>
  );
}

/** My profile: a read-only page for the signed-in employee. Changes go through HR. */
export default function MyProfilePage() {
  const { isLoading, user } = useAuth();
  const employeeId = user?.employeeId ?? null;
  const [data, setData] = useState<EmployeeProfileResponse | null>(null);
  const [dependants, setDependants] = useState<Dependant[]>([]);
  const [error, setError] = useState('');
  const [tab, setTab] = useState<Tab>('Work');
  const [photo, setPhoto] = useState<string | null>(null);
  // The two below are extras: undefined while loading, null if they could not be loaded.
  const [attendance, setAttendance] = useState<AttendanceRow[] | null | undefined>();
  const [extra, setExtra] = useState<Highlights | null | undefined>();

  useEffect(() => {
    if (isLoading || !employeeId) return;
    Promise.all([getEmployeeProfile(employeeId), getEmployeeDependants(employeeId)])
      .then(([p, d]) => {
        setData(p.data);
        setDependants(d.data);
      })
      .catch((e) => setError(e.message || 'Could not load your profile'));
    getHighlights(employeeId).then((r) => setExtra(r.data)).catch(() => setExtra(null));
    getMyAttendance(isoDay(Date.now() - (ATTENDANCE_DAYS - 1) * DAY), isoDay(Date.now()))
      .then((r) => setAttendance(r.data))
      .catch(() => setAttendance(null));
  }, [isLoading, employeeId]);

  const hasPhoto = data?.employee.hasPhoto;
  useEffect(() => {
    if (!employeeId || !hasPhoto) return;
    let url: string | null = null;
    getEmployeePhotoUrl(employeeId).then((u) => setPhoto((url = u))).catch(() => {});
    return () => {
      if (url) URL.revokeObjectURL(url);
    };
  }, [employeeId, hasPhoto]);

  if (isLoading) return <p className="p-6 text-sm text-gray-500">Loading…</p>;
  if (!employeeId) {
    return (
      <div className="p-6">
        <h1 className="text-lg font-semibold text-gray-900">My profile</h1>
        <p className="mt-2 text-sm text-gray-600">Your account is not linked to an employee record, so there is no profile to show.</p>
      </div>
    );
  }
  if (error) return <div role="alert" className="m-6 rounded-lg border border-red-200 bg-red-50 p-4 text-sm text-red-700">{error}</div>;
  if (!data) return <p className="p-6 text-sm text-gray-500">Loading your profile…</p>;

  const values = data.values ?? {};
  const fields = data.sections.flatMap((x) => x.groups.flatMap((g) => g.fields ?? []));

  /** Stored value; list values are joined. */
  const raw = (sec: string, key: string): string => {
    const x = values[sec]?.[key];
    if (x === undefined || x === null) return '';
    return Array.isArray(x) ? x.filter(Boolean).join(', ') : String(x);
  };
  /** The option label where the field has a list of options, otherwise the stored value. */
  const show = (sec: string, key: string): string => {
    const value = raw(sec, key);
    return fields.find((f) => f.key === key)?.optionItems?.find((o) => o.value === value)?.label ?? value;
  };

  const name = data.employee.name;
  const documents: Record<string, string>[] = Array.isArray(values.documents?.documents) ? values.documents.documents : [];
  const skills: Record<string, string>[] = Array.isArray(values.education?.skills) ? values.education.skills : [];
  const expired = documents.filter((d) => (daysUntil(d.expiryDate) ?? 0) < 0).length;
  const expiring = documents.filter((d) => { const n = daysUntil(d.expiryDate); return n !== null && n >= 0 && n <= 90; }).length;

  const designation = raw('organization', 'designation');
  const department = show('organization', 'department');
  const branch = show('organization', 'branch');
  const manager = show('employment', 'reportingManager');
  const joined = raw('employment', 'dateOfJoining');
  const dob = raw('personal', 'dateOfBirth');
  const bloodGroup = show('personal', 'bloodGroup');
  const accountNumber = raw('bank', 'accountNumber') || raw('bank', 'iban');
  const address = raw('personal', 'presentAddress');

  // Share of the details shown on this page that are filled in.
  const wanted = [
    designation, department, branch, manager, joined, dob,
    raw('personal', 'gender'), raw('personal', 'maritalStatus'), raw('personal', 'nationality'), bloodGroup,
    raw('personal', 'personalMobile') || raw('personal', 'officialMobile'),
    raw('personal', 'personalEmail') || raw('personal', 'officialEmail'),
    address, raw('personal', 'emergencyName'), raw('personal', 'emergencyNumber'),
    raw('bank', 'bankName'), accountNumber, documents.length ? 'yes' : '', data.employee.hasPhoto ? 'yes' : '',
  ];
  const complete = Math.round((wanted.filter(Boolean).length / wanted.length) * 100);

  let age: number | null = null;
  let birthdayIn: number | null = null;
  if (dob && !isNaN(parse(dob).getTime())) {
    const born = parse(dob);
    const today = parse(isoDay(Date.now()));
    const next = new Date(Date.UTC(today.getUTCFullYear(), born.getUTCMonth(), born.getUTCDate()));
    if (next < today) next.setUTCFullYear(next.getUTCFullYear() + 1);
    birthdayIn = Math.round((next.getTime() - today.getTime()) / DAY);
    age = next.getUTCFullYear() - born.getUTCFullYear() - (birthdayIn === 0 ? 0 : 1);
  }

  const byDate = new Map((attendance ?? []).map((r) => [r.date.slice(0, 10), r]));
  const days = Array.from({ length: ATTENDANCE_DAYS }, (_, i) => isoDay(Date.now() - (ATTENDANCE_DAYS - 1 - i) * DAY));
  // If the extra data is unavailable, read the days from the weekly off name ("Saturday, Sunday").
  const offName = show('attendance', 'weeklyOff');
  const offDays = extra?.weeklyOffDays.length
    ? extra.weeklyOffDays
    : ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'].flatMap((day, i) => (offName.includes(day) ? [i] : []));
  const present = (attendance ?? []).filter((r) => r.isPresent).length;
  const late = (attendance ?? []).filter((r) => r.lateMinutes > 0).length;
  const working = (attendance ?? []).filter((r) => r.isPresent || !offDays.includes(parse(r.date).getUTCDay())).length;
  // Annual leave first.
  const leave = [...(extra?.leave ?? [])].sort((a, b) => Number(/annual/i.test(b.name)) - Number(/annual/i.test(a.name)));
  const leaveLeft = leave[0];
  const records = (kind: string) => (extra?.records ?? []).filter((r) => r.kind === kind);
  const career = records('CAREER');
  const awards = records('AWARD');
  const kudos = records('KUDOS').slice().reverse();
  const goals = records('GOAL');
  const learning = [...records('TRAINING'), ...records('ASSET')];
  const promotions = career.filter((c) => c.detail === 'Promotion').length;
  const boss = extra?.manager ?? null;
  const managerName = boss?.name ?? manager.replace(/\s*\([^)]*\)$/, '');
  const shift = extra?.shift ?? null;
  const hours = (t: string) => Number(t.slice(0, 2)) + Number(t.slice(3)) / 60;
  const shiftLength = shift ? (hours(shift.end) - hours(shift.start) + 24) % 24 : 0;
  let anniversary = joined ? `Joined ${date(joined)}` : 'Joining date not on file';
  if (joined && !isNaN(parse(joined).getTime())) {
    const start = parse(joined);
    const today = parse(isoDay(Date.now()));
    const next = new Date(Date.UTC(today.getUTCFullYear(), start.getUTCMonth(), start.getUTCDate()));
    if (next <= today) next.setUTCFullYear(next.getUTCFullYear() + 1);
    const inDays = Math.round((next.getTime() - today.getTime()) / DAY);
    const years = next.getUTCFullYear() - start.getUTCFullYear();
    if (years > 0 && inDays <= 60) anniversary = `${years} year anniversary in ${inDays} days`;
  }
  const monthYear = (value: string | null) => (value ? parse(value).toLocaleDateString('en-GB', { month: 'short', year: 'numeric', timeZone: 'UTC' }) : '');

  const contacts = [
    { label: 'Personal mobile', value: raw('personal', 'personalMobile'), href: 'tel:', action: 'Call' },
    { label: 'Official mobile', value: raw('personal', 'officialMobile'), href: 'tel:', action: 'Call' },
    { label: 'Personal email', value: raw('personal', 'personalEmail'), href: 'mailto:', action: 'Write' },
    { label: 'Official email', value: raw('personal', 'officialEmail'), href: 'mailto:', action: 'Write' },
  ].filter((c) => c.value);
  const emergency = { name: raw('personal', 'emergencyName'), relation: show('personal', 'emergencyRelation'), number: raw('personal', 'emergencyNumber') };

  // Parents sit above the employee in the family tree, everyone else below.
  const isParent = (d: Dependant) => /parent|father|mother/i.test(extra?.relations[d.id] ?? '');
  const parents = dependants.filter(isParent);
  const others = dependants.filter((d) => !isParent(d));
  const person = (d: Dependant) => {
    const full = [d.dependantProfile.name, d.dependantProfile.lastName].filter(Boolean).join(' ');
    const relation = extra?.relations[d.id];
    return (
      <div key={d.id} className="person">
        <span className="av">{initialsOf(full)}</span>
        <div>
          <strong>{full}</strong>
          <small>{d.dependantProfile.contactNo || d.dependantProfile.email || 'Dependant'}</small>
        </div>
        {relation && <span className="pill">{relation}</span>}
      </div>
    );
  };

  const COLOURS = ['var(--p)', 'var(--blue)', 'var(--gold)', 'var(--green)'];
  const vars = (v: Record<string, string | number>) => v as CSSProperties;
  const none = <p className="muted">{extra === undefined ? 'Loading…' : extra === null ? 'Could not be loaded.' : 'Nothing recorded yet.'}</p>;
  const statCard = (label: string, value: string, hint: string, icon: IconName, colour: string) => (
    <article className="card stat c3">
      <div className="top">
        {label}
        <span className="ico" style={vars({ '--c': colour })}><Icon name={icon} /></span>
      </div>
      <b>{value}</b>
      <small>{hint}</small>
    </article>
  );

  return (
    <div className="mp">
      <div className="grid">
        <header className="hero">
          <div className="ring" style={vars({ '--v': complete })} title={`Profile ${complete}% complete`}>
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <span>{photo ? <img src={photo} alt="" /> : initialsOf(name)}</span>
          </div>
          <div>
            <h1>{name}</h1>
            <p>{[designation, department, branch].filter(Boolean).join(' · ')}</p>
            <div className="chips">
              <span className="chip">● {data.employee.isActive ? 'Active' : 'Inactive'}</span>
              <span className="chip">{data.employee.employeeCode}</span>
              {managerName && <span className="chip">Reports to {managerName}</span>}
              {shift && <span className="chip">{shift.name} {shift.start}–{shift.end}</span>}
              <span className="chip">Profile {complete}% complete</span>
            </div>
          </div>
          <div className="actions">
            <Link href="/leave/my">Apply leave</Link>
            <Link href="/account">Change password</Link>
          </div>
        </header>

        {expired > 0 && (
          <div role="alert" className="c12 rounded-2xl border border-red-200 bg-red-50 px-5 py-3 text-sm font-medium text-red-700">
            {expired} document{expired > 1 ? 's have' : ' has'} expired. Please send the renewed copy to HR.
          </div>
        )}

        {statCard('With the company', joined ? tenure(joined) : '—', anniversary, 'calendar', 'var(--p)')}
        {statCard('Attendance', working ? `${Math.round((present / working) * 100)}%` : '—', `Last ${ATTENDANCE_DAYS} days · ${late} late`, 'clock', 'var(--green)')}
        {statCard('Leave left', leaveLeft ? String(leaveLeft.left) : '—', leaveLeft ? leaveLeft.name : 'No leave balance yet', 'calendar', 'var(--blue)')}
        {statCard('Awards', String(awards.length), awards.length ? `Latest: ${awards[awards.length - 1].title}` : 'None yet', 'gift', 'var(--gold)')}

        <article className="card c8">
          <div className="head">
            <h3>My details</h3>
            <div className="tabs" role="tablist" aria-label="My details">
              {TABS.map((t) => (
                <button key={t} type="button" role="tab" id={`tab-${t}`} aria-selected={tab === t} aria-controls="my-details" onClick={() => setTab(t)}>{t}</button>
              ))}
            </div>
          </div>
          <div key={tab} id="my-details" role="tabpanel" aria-labelledby={`tab-${tab}`}>
            {tab === 'Work' && (
              <div className="bento" id="work">
                <div className="idcard">
                  <div className="split"><span className="brand">HRMS · STAFF CARD</span><span className="live">● {data.employee.isActive ? 'Active' : 'Inactive'}</span></div>
                  <div className="chipset" aria-hidden="true" />
                  <div><strong>{designation || '—'}</strong><span>{department}</span></div>
                  <div className="split foot">
                    <div><small>Employee code</small><b>{data.employee.employeeCode}</b></div>
                    <div><small>Joined</small><b>{date(joined) || '—'}</b></div>
                  </div>
                </div>
                <div className="tile wide boss">
                  <span className="av">{managerName ? initialsOf(managerName) : '—'}</span>
                  <div><small>Reports to</small><strong>{managerName || '—'}</strong><small>{boss?.designation}</small></div>
                  {boss?.email && <a href={`mailto:${boss.email}`}>Email</a>}
                </div>
                <div className="tile wide">
                  <div className="split"><small>Work shift</small><small>{shift ? `${Math.round(shiftLength * 10) / 10} hours · ${shift.name}` : ''}</small></div>
                  <strong>{shift ? `${shift.start} – ${shift.end}` : show('attendance', 'shift') || '—'}</strong>
                  {shift && (
                    <>
                      <div className="day" role="img" aria-label={`Shift from ${shift.start} to ${shift.end}`}>
                        <i style={{ left: `${(hours(shift.start) / 24) * 100}%`, width: `${(Math.min(shiftLength, 24 - hours(shift.start)) / 24) * 100}%` }} />
                      </div>
                      <div className="split ticks"><span>00</span><span>06</span><span>12</span><span>18</span><span>24</span></div>
                    </>
                  )}
                </div>
                <div className="tile">
                  <small>Weekly off</small>
                  <strong>{offDays.length ? offDays.map((d) => ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'][d]).join(', ') : show('attendance', 'weeklyOff') || '—'}</strong>
                  <div className="week">
                    {[1, 2, 3, 4, 5, 6, 0].map((d) => <i key={d} className={offDays.includes(d) ? 'off' : ''}>{'SMTWTFS'[d]}</i>)}
                  </div>
                </div>
                <div className="tile span3">
                  <small>Where I work</small>
                  <div className="path">
                    <div><b>{branch || '—'}</b><small>Branch</small></div>
                    <div><b>{raw('organization', 'workLocation') || '—'}</b><small>Work site</small></div>
                    <div><b>{show('organization', 'payrollSite') || '—'}</b><small>Payroll site</small></div>
                  </div>
                </div>
              </div>
            )}

            {tab === 'Personal' && (
              <div className="tab-personal">
                <div className="passport">
                  <div className="split"><span className="brand">PERSONAL IDENTITY</span><span className="brand">{data.employee.employeeCode}</span></div>
                  <div className="pp-body">
                    <span className="pp-photo">{initialsOf(name)}</span>
                    <dl>
                      <div><dt>Surname</dt><dd>{raw('personal', 'lastName') || '—'}</dd></div>
                      <div><dt>Given name</dt><dd>{raw('personal', 'firstName') || '—'}</dd></div>
                      <div><dt>Nationality</dt><dd className="uppercase">{show('personal', 'nationality') || '—'}</dd></div>
                      <div><dt>Gender</dt><dd className="uppercase">{show('personal', 'gender') || '—'}</dd></div>
                    </dl>
                  </div>
                  <code aria-hidden="true">{`P<<${raw('personal', 'lastName')}<<${raw('personal', 'firstName')}`.replace(/ /g, '<').toUpperCase().padEnd(44, '<')}</code>
                </div>
                <div className="tile birthday">
                  <div className="donut" style={vars({ '--v': birthdayIn === null ? 0 : Math.round(((365 - birthdayIn) / 365) * 100), '--c': 'var(--p)' })}><span>{age ?? '—'}</span></div>
                  <div>
                    <small>Date of birth</small>
                    <strong>{date(dob) || '—'}</strong>
                    {birthdayIn !== null && <span className="pill">🎂 {birthdayIn === 0 ? 'Happy birthday!' : `Birthday in ${birthdayIn} days`}</span>}
                  </div>
                </div>
                <div className="trio">
                  <div className="tile center">{bloodGroup ? <span className="drop">{bloodGroup}</span> : <strong>—</strong>}<small>Blood group</small></div>
                  <div className="tile center">
                    <span className="rings2" aria-hidden="true"><i /><i /></span>
                    <small>{show('personal', 'maritalStatus') || '—'}</small>
                  </div>
                  <div className="tile center">
                    {show('personal', 'nationality') === 'Indian' ? <span className="flag" aria-hidden="true"><i /><i /><i /></span> : <span className="text-3xl leading-10" aria-hidden="true">🌐</span>}
                    <small>{show('personal', 'nationality') || '—'}</small>
                  </div>
                </div>
              </div>
            )}

            {tab === 'Contact' && (
              <div className="tab-contact">
                {contacts.map((c) => (
                  <div key={c.label} className="reach">
                    <span className="bubble" aria-hidden="true">{c.action === 'Call' ? '📱' : '✉️'}</span>
                    <small>{c.label}</small>
                    <strong>{c.value}</strong>
                    <div className="btns">
                      <a href={`${c.href}${c.value}`}>{c.action}</a>
                      <CopyButton value={c.value} />
                    </div>
                  </div>
                ))}
                <div className="map">
                  <span className="pin" aria-hidden="true" />
                  <div><small>Current address</small><strong>{address || 'Not on file'}</strong></div>
                </div>
                <div className="sos">
                  <span className="siren">SOS</span>
                  <div>
                    <small>Emergency contact</small>
                    <strong>{emergency.name || 'Not on file'}</strong>
                    <small>{[emergency.relation, emergency.number].filter(Boolean).join(' · ')}</small>
                  </div>
                  {emergency.number && <a href={`tel:${emergency.number}`}>Call now</a>}
                </div>
              </div>
            )}

            {tab === 'Family' && (
              <div className="tab-family">
                {parents.length > 0 && (
                  <>
                    <div className="kin">{parents.map(person)}</div>
                    <div className="branch up" aria-hidden="true" />
                  </>
                )}
                <div className="me"><span className="av">{initialsOf(name)}</span><b>{raw('personal', 'firstName') || name}</b><small>You</small></div>
                {others.length > 0 && (
                  <>
                    <div className="branch" aria-hidden="true" />
                    <div className="kin">{others.map(person)}</div>
                  </>
                )}
                {dependants.length === 0 && <p className="muted mt-3">No dependants on file.</p>}
              </div>
            )}

            {tab === 'Bank' && (
              <div className="tab-bank">
                <div className="bankcard">
                  <div className="split"><strong>{raw('bank', 'bankName') || 'Bank not on file'}</strong><span className="brand">SALARY ACCOUNT</span></div>
                  <div className="split"><span className="chipset" /><span className="wave" aria-hidden="true">)))</span></div>
                  <code>•••• &nbsp;•••• &nbsp;•••• &nbsp;{accountNumber ? accountNumber.slice(-4) : '••••'}</code>
                  <div className="split">
                    <div><small>Account holder</small><b>{raw('bank', 'accountHolder') || name}</b></div>
                    <div className="shrink-0"><small>Currency</small><b>{data.employee.currency}</b></div>
                  </div>
                </div>
                <div className="bankside">
                  {[
                    ['Bank', raw('bank', 'bankName')],
                    ['Bank branch', raw('bank', 'bankBranch')],
                    data.employee.country === 'AE' ? ['IBAN', lastFour(raw('bank', 'iban'))] : ['Account number', lastFour(raw('bank', 'accountNumber'))],
                    data.employee.country === 'IN' ? ['IFSC code', raw('bank', 'ifscCode')] : ['SWIFT code', raw('bank', 'swiftCode')],
                  ].map(([label, value]) => (
                    <div key={label} className="line2"><span>{label}</span><b>{value || '—'}</b></div>
                  ))}
                  <p className="secure">🔒 Numbers are masked. To change your bank account, contact HR.</p>
                </div>
              </div>
            )}
          </div>
        </article>

        <article className="card c4 journey">
          <div className="head">
            <h3>Career journey</h3>
            {promotions > 0 && <span className="pill">{promotions} promotion{promotions > 1 ? 's' : ''}</span>}
          </div>
          {career.length === 0 ? none : (
            <div className="career">
              {career.map((c, i) => (
                <div key={c.id} className={`step ${i === career.length - 1 ? 'now' : ''}`}>
                  <span className="dot" />
                  <div>
                    <section><b>{c.title}</b><small>{[monthYear(c.date), c.detail].filter(Boolean).join(' · ')}</small></section>
                    {c.tag && <span className="pill" style={vars({ '--c': COLOURS[i % COLOURS.length] })}>{c.tag}</span>}
                  </div>
                </div>
              ))}
            </div>
          )}
        </article>

        <article className={`card ${SHOW.kudos ? 'c8' : 'c12'}`}>
          <div className="head">
            <h3>Awards and recognition</h3>
            {awards.length > 0 && <span className="pill" style={vars({ '--c': 'var(--gold)' })}>{awards.length} earned</span>}
          </div>
          {awards.length === 0 ? none : (
            <div className="awards">
              {awards.slice(-4).reverse().map((a, i) => (
                <div key={a.id} className="award" style={vars({ '--c': ['#d69e2e', '#703d57', '#3b6fb6', '#0f9d76'][i % 4] })}>
                  <div className="medal" aria-hidden="true">{['🏆', '🤝', '💡', '⏱️'][i % 4]}</div>
                  <b>{a.title}</b>
                  <small>{a.detail}</small>
                </div>
              ))}
            </div>
          )}
        </article>
        {SHOW.kudos && (
          <article className="card c4">
            <div className="head"><h3>Kudos from the team</h3></div>
            {kudos.length === 0 ? none : kudos.slice(0, 3).map((k) => (
              <div key={k.id} className="row">
                <span className="av">{initialsOf(k.title)}</span>
                <div><b>{k.title}</b><small>“{k.detail}”</small></div>
              </div>
            ))}
          </article>
        )}

        <article className={`card ${SHOW.goals ? 'c5' : 'c8'}`}>
          <div className="head"><h3>Attendance, last {ATTENDANCE_DAYS} days</h3></div>
          <div className="heat" role="img" aria-label={attendance ? `${present} days present, ${late} late` : 'Attendance not loaded'}>
            {days.map((d) => {
              const r = byDate.get(d);
              const off = offDays.includes(parse(d).getUTCDay());
              const colour = r ? (r.lateMinutes > 0 ? '#e8b04b' : r.isPresent ? 'var(--p)' : off ? '#eee7e9' : 'var(--s3)') : '#eee7e9';
              return <i key={d} style={vars({ '--c': colour })} title={`${date(d)}: ${r ? r.statusName : off ? 'Weekly off' : 'No record'}`} />;
            })}
          </div>
          <div className="legend">
            <span style={vars({ '--c': 'var(--p)' })}><em />Present</span>
            <span style={vars({ '--c': '#e8b04b' })}><em />Late</span>
            <span style={vars({ '--c': 'var(--s3)' })}><em />Absent or leave</span>
            <span style={vars({ '--c': '#eee7e9' })}><em />Off or no record</span>
          </div>
        </article>
        {SHOW.goals && (
          <article className="card c3">
            <div className="head"><h3>Goals this year</h3></div>
            {goals.length === 0 ? none : goals.map((g) => (
              <div key={g.id}>
                <div className="split"><span>{g.title}</span><b>{g.target === 100 ? `${g.current}%` : `${g.current}/${g.target}`}</b></div>
                <div className="meter" style={vars({ '--w': `${Math.min(100, ((g.current ?? 0) / (g.target || 1)) * 100)}%` })}><i /></div>
              </div>
            ))}
          </article>
        )}
        <article className="card c4">
          <div className="head">
            <h3>Leave balance</h3>
            <Link href="/leave/my" className="pill">View leave</Link>
          </div>
          {leave.length === 0 ? none : (
            <div className="rings">
              {leave.slice(0, 3).map((l, i) => (
                <div key={l.name}>
                  <div className="donut" style={vars({ '--v': l.granted ? (l.left / l.granted) * 100 : 0, '--c': COLOURS[i % COLOURS.length] })}><span>{Math.round(l.left * 10) / 10}</span></div>
                  {l.name}
                  <br />
                  <small>of {Math.round(l.granted * 10) / 10}</small>
                </div>
              ))}
            </div>
          )}
        </article>

        <article className="card c12">
          <div className="head">
            <h3>My documents</h3>
            {expiring > 0 && <span className="pill" style={vars({ '--c': 'var(--amber)' })}>{expiring} expiring soon</span>}
          </div>
          {documents.length === 0 ? <p className="muted">No documents on file.</p> : (
            <div className="wallet">
              {documents.map((d, i) => {
                const n = daysUntil(d.expiryDate);
                const [label, colour] = n === null ? ['No expiry', '#555'] : n < 0 ? ['Expired', '#c92a2a'] : n <= 90 ? [`${n} days`, '#9a6108'] : ['Valid', '#0f7a5c'];
                const [a, b] = [['#703d57', '#402a2c'], ['#3d6b6e', '#1f3f42'], ['#957186', '#5d4253']][i % 3];
                return (
                  <div key={i} className="id" style={vars({ '--a': a, '--b': b })}>
                    <b>{d.documentType || 'Document'}</b>
                    <code>{lastFour(String(d.documentNumber ?? '')) || '—'}</code>
                    <div className="split">
                      <span>{d.expiryDate ? `Expires ${date(d.expiryDate)}` : 'No expiry date'}</span>
                      <span className="tag" style={vars({ '--c': colour })}>{label}</span>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </article>

        <article className={`card ${SHOW.trainingAssets ? 'c4' : 'c6'}`}>
          <div className="head"><h3>My team</h3></div>
          {!boss && !extra?.team.length ? none : [...(boss ? [boss] : []), ...(extra?.team ?? [])].slice(0, 4).map((p) => (
            <div key={p.id} className="row">
              <span className="av">{initialsOf(p.name)}</span>
              <div><b>{p.name}</b><small>{p.designation}</small></div>
              {p.id === boss?.id && <span className="pill">Manager</span>}
            </div>
          ))}
        </article>
        <article className={`card ${SHOW.trainingAssets ? 'c4' : 'c6'}`}>
          <div className="head"><h3>Skills</h3></div>
          {skills.length === 0 ? <p className="muted">No skills on file.</p> : skills.map((k, i) => (
            <div key={i}>
              <div className="split"><span>{k.skill}</span><b>{k.proficiency}</b></div>
              <div className="meter" style={vars({ '--w': `${({ Beginner: 30, Intermediate: 60, Advanced: 85, Expert: 100 } as Record<string, number>)[k.proficiency] ?? 0}%` })}><i /></div>
            </div>
          ))}
        </article>
        {SHOW.trainingAssets && (
          <article className="card c4">
            <div className="head"><h3>Training and assets</h3></div>
            {learning.length === 0 ? none : learning.map((l) => (
              <div key={l.id} className="row">
                <span className="ico" aria-hidden="true">{l.kind === 'ASSET' ? '💻' : '🎓'}</span>
                <div><b>{l.title}</b><small>{l.detail}</small></div>
              </div>
            ))}
          </article>
        )}
      </div>
      <p className="muted" style={{ marginTop: 16, fontSize: 12 }}>Read-only. Account and ID numbers are masked. To change any detail, contact HR.</p>
    </div>
  );
}
