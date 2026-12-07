import { useEffect, useState, type ReactNode } from 'react';
import { useAuth } from '../lib/auth';
import { Dependant, EmployeeProfileResponse, getEmployeeDependants, getEmployeeProfile } from '../lib/api';

/** My profile: a standalone, read-only page for the signed-in employee. Changes go through HR. */
export default function MyProfilePage() {
  const { isLoading, user } = useAuth();
  const employeeId = user?.employeeId ?? null;
  const [data, setData] = useState<EmployeeProfileResponse | null>(null);
  const [dependants, setDependants] = useState<Dependant[]>([]);
  const [error, setError] = useState('');

  useEffect(() => {
    if (isLoading || !employeeId) return;
    Promise.all([getEmployeeProfile(employeeId), getEmployeeDependants(employeeId)])
      .then(([p, d]) => {
        setData(p.data);
        setDependants(d.data);
      })
      .catch((e) => setError(e.message || 'Could not load your profile'));
  }, [isLoading, employeeId]);

  if (isLoading) return <p className="p-6 text-sm text-gray-500">Loading…</p>;
  if (!employeeId) {
    return (
      <div className="p-6">
        <h1 className="text-lg font-semibold text-gray-900">My profile</h1>
        <p className="mt-2 text-sm text-gray-600">Your account is not linked to an employee record, so there is no profile to show.</p>
      </div>
    );
  }
  if (error) return <div className="m-6 rounded-lg border border-red-200 bg-red-50 p-4 text-sm text-red-700">{error}</div>;
  if (!data) return <p className="p-6 text-sm text-gray-500">Loading your profile…</p>;

  const values = data.values ?? {};
  const fields = data.sections.flatMap((s) => s.groups.flatMap((g) => g.fields ?? []));

  /** Stored value; list values are joined. */
  const raw = (sec: string, key: string): string => {
    const x = values[sec]?.[key];
    if (x === undefined || x === null) return '';
    return Array.isArray(x) ? x.join(', ') : String(x);
  };
  /** Shows the option label where the field has a list of options, otherwise the stored value. */
  const show = (sec: string, key: string): string => {
    const value = raw(sec, key);
    if (!value) return '';
    const option = fields.find((f) => f.key === key)?.optionItems?.find((o) => o.value === value);
    return option?.label ?? value;
  };
  const date = (s: string): string => {
    if (!s) return '';
    const d = new Date(s);
    return isNaN(d.getTime()) ? s : d.toLocaleDateString('en-GB', { day: 'numeric', month: 'short', year: 'numeric' });
  };
  const daysUntil = (s: string): number | null => {
    if (!s) return null;
    const d = new Date(s);
    return isNaN(d.getTime()) ? null : Math.ceil((d.getTime() - Date.now()) / 86400000);
  };

  const name = data.employee.name;
  const initials = name.split(' ').map((p) => p[0]).slice(0, 2).join('').toUpperCase();
  const documents: Record<string, string>[] = Array.isArray(values.documents?.documents) ? values.documents.documents : [];
  const skills: Record<string, string>[] = Array.isArray(values.education?.skills) ? values.education.skills : [];
  const expiredCount = documents.filter((d) => { const n = daysUntil(d.expiryDate); return n !== null && n < 0; }).length;

  const Item = ({ label, children, empty }: { label: string; children: ReactNode; empty?: boolean }) => (
    <div>
      <p className="text-xs text-gray-500">{label}</p>
      <p className={`mt-0.5 text-sm font-semibold ${empty ? 'text-gray-300' : 'text-gray-900'}`}>{children || '—'}</p>
    </div>
  );
  const Card = ({ title, sub, icon, children, className = '' }: { title: string; sub: string; icon: string; children: ReactNode; className?: string }) => (
    <section className={`rounded-2xl border border-gray-200 bg-white p-5 shadow-sm ${className}`}>
      <div className="mb-4 flex items-center gap-3">
        <span className="flex h-9 w-9 items-center justify-center rounded-xl bg-indigo-50 text-base">{icon}</span>
        <div>
          <h2 className="text-sm font-semibold text-gray-900">{title}</h2>
          <p className="text-xs text-gray-500">{sub}</p>
        </div>
      </div>
      {children}
    </section>
  );

  const tone = (n: number | null) =>
    n === null ? 'bg-gray-100 text-gray-600' : n < 0 ? 'bg-red-50 text-red-700' : n <= 90 ? 'bg-amber-50 text-amber-800' : 'bg-green-50 text-green-700';
  const toneLabel = (n: number | null) => (n === null ? 'No expiry' : n < 0 ? 'Expired' : n <= 90 ? `${n} days left` : 'Valid');
  const proficiencyWidth: Record<string, number> = { Beginner: 30, Intermediate: 60, Advanced: 85, Expert: 100 };

  return (
    <div className="mx-auto max-w-6xl space-y-5 p-4 md:p-6">
      <section className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-indigo-950 via-indigo-900 to-indigo-700 p-7 text-white shadow-lg">
        <div className="pointer-events-none absolute -right-16 -top-16 h-64 w-64 rounded-full bg-white/10 blur-3xl" />
        <div className="relative flex flex-wrap items-center gap-6">
          <div className="flex h-20 w-20 shrink-0 items-center justify-center rounded-3xl bg-gradient-to-br from-indigo-200 to-violet-200 text-3xl font-bold text-indigo-900">
            {initials}
          </div>
          <div className="min-w-[220px] flex-1">
            <h1 className="text-2xl font-semibold tracking-tight">{name}</h1>
            <p className="mt-1 text-indigo-100">{show('organization', 'designation') || raw('organization', 'designation')}{show('organization', 'branch') ? ` · ${show('organization', 'branch')}` : ''}</p>
            <div className="mt-3 flex flex-wrap gap-2 text-xs">
              <span className={`rounded-full border px-3 py-1 ${data.employee.isActive ? 'border-emerald-300/50 bg-emerald-400/25' : 'border-white/20 bg-white/10'}`}>● {data.employee.isActive ? 'Active' : 'Inactive'}</span>
              <span className="rounded-full border border-white/20 bg-white/10 px-3 py-1 font-mono">{data.employee.employeeCode}</span>
              {show('employment', 'reportingManager') && <span className="rounded-full border border-white/20 bg-white/10 px-3 py-1">Reports to {show('employment', 'reportingManager')}</span>}
            </div>
          </div>
        </div>
      </section>

      <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {[
          ['Work shift', show('attendance', 'shift')],
          ['Weekly off', show('attendance', 'weeklyOff')],
          ['Work site', raw('organization', 'workLocation')],
          ['Payroll site', show('organization', 'payrollSite')],
        ].map(([label, value]) => (
          <div key={label} className="rounded-2xl border border-gray-200 bg-white p-4 shadow-sm">
            <p className="text-xs text-gray-500">{label}</p>
            <p className="mt-1 text-base font-semibold text-gray-900">{value || '—'}</p>
          </div>
        ))}
      </div>

      {expiredCount > 0 && (
        <div className="flex items-center gap-3 rounded-2xl border border-red-200 bg-red-50 px-5 py-3 text-sm font-medium text-red-700">
          <span className="h-2.5 w-2.5 rounded-full bg-red-500" />
          {expiredCount} document{expiredCount > 1 ? 's have' : ' has'} expired. Please send the renewed copy to HR.
        </div>
      )}

      <div className="grid grid-cols-1 gap-5 lg:grid-cols-12">
        <Card title="Basic information" sub="Your identity at the company" icon="🪪" className="lg:col-span-6">
          <div className="grid grid-cols-2 gap-x-6 gap-y-4">
            <Item label="Employee code">{data.employee.employeeCode}</Item>
            <Item label="Nationality">{show('personal', 'nationality')}</Item>
            <Item label="First name">{raw('personal', 'firstName')}</Item>
            <Item label="Last name">{raw('personal', 'lastName')}</Item>
          </div>
        </Card>

        <Card title="Work details" sub="Where and for whom you work" icon="💼" className="lg:col-span-6">
          <div className="grid grid-cols-2 gap-x-6 gap-y-4">
            <Item label="Branch">{show('organization', 'branch')}</Item>
            <Item label="Designation">{raw('organization', 'designation')}</Item>
            <Item label="Reporting to">{show('employment', 'reportingManager')}</Item>
            <Item label="Payroll site">{show('organization', 'payrollSite')}</Item>
            <Item label="Work site">{raw('organization', 'workLocation')}</Item>
            <Item label="Work shift">{show('attendance', 'shift')}</Item>
          </div>
        </Card>

        <Card title="Personal" sub="Personal details on file" icon="👤" className="lg:col-span-6">
          <div className="grid grid-cols-2 gap-x-6 gap-y-4">
            <Item label="Date of birth">{date(raw('personal', 'dateOfBirth'))}</Item>
            <Item label="Gender">{show('personal', 'gender')}</Item>
            <Item label="Marital status">{show('personal', 'maritalStatus')}</Item>
            <Item label="Blood group">{show('personal', 'bloodGroup')}</Item>
          </div>
        </Card>

        <Card title="Attendance" sub="Your schedule" icon="🗓️" className="lg:col-span-6">
          <div className="grid grid-cols-2 gap-x-6 gap-y-4">
            <Item label="Weekly off">{show('attendance', 'weeklyOff')}</Item>
            <Item label="Work shift">{show('attendance', 'shift')}</Item>
          </div>
        </Card>

        <Card title="Passport, visa and IDs" sub="Expiry dates are tracked by HR" icon="🛂" className="lg:col-span-8">
          {documents.length === 0 ? (
            <p className="text-sm text-gray-400">No documents on file.</p>
          ) : (
            <ul className="space-y-3">
              {documents.map((d, i) => {
                const n = daysUntil(d.expiryDate);
                return (
                  <li key={i} className="flex flex-wrap items-center gap-3 rounded-xl border border-gray-200 p-4">
                    <div className="min-w-0 flex-1">
                      <p className="text-sm font-semibold text-gray-900">{d.documentType || 'Document'}</p>
                      <p className="mt-0.5 font-mono text-xs text-gray-500">{d.documentNumber ? `•••• ${String(d.documentNumber).slice(-4)}` : 'No number'}</p>
                    </div>
                    <span className="text-xs text-gray-500">{d.expiryDate ? `Expires ${date(d.expiryDate)}` : 'No expiry date'}</span>
                    <span className={`rounded-full px-3 py-1 text-xs font-medium ${tone(n)}`}>{toneLabel(n)}</span>
                  </li>
                );
              })}
            </ul>
          )}
        </Card>

        <Card title="Bank information" sub="Where your salary is paid" icon="🏦" className="lg:col-span-4">
          <div className="space-y-4">
            <Item label="Bank">{raw('bank', 'bankName')}</Item>
            <Item label="Account number">{raw('bank', 'accountNumber') ? `•••• ${raw('bank', 'accountNumber').slice(-4)}` : ''}</Item>
          </div>
        </Card>

        <Card title="Skills" sub="Skill and proficiency" icon="⭐" className="lg:col-span-6">
          {skills.length === 0 ? (
            <p className="text-sm text-gray-400">No skills on file.</p>
          ) : (
            skills.map((s, i) => {
              const width = proficiencyWidth[s.proficiency ?? ''] ?? 50;
              return (
                <div key={i} className="mb-4 last:mb-0">
                  <div className="mb-1.5 flex justify-between text-sm font-semibold text-gray-900">
                    {s.skill}
                    <span className="text-xs font-medium text-gray-500">{s.proficiency || '—'}</span>
                  </div>
                  <div className="h-1.5 overflow-hidden rounded-full bg-gray-100">
                    <div className="h-full rounded-full bg-gradient-to-r from-indigo-400 to-indigo-600" style={{ width: `${width}%` }} />
                  </div>
                </div>
              );
            })
          )}
        </Card>

        <Card title="Dependents" sub="Family members on your benefits" icon="👨‍👩‍👧" className="lg:col-span-6">
          {dependants.length === 0 ? (
            <p className="text-sm text-gray-400">No dependents on file.</p>
          ) : (
            <ul className="divide-y divide-gray-100">
              {dependants.map((d) => (
                <li key={d.id} className="flex items-center gap-3 py-3">
                  <span className="flex h-9 w-9 items-center justify-center rounded-xl bg-indigo-50 text-xs font-bold text-indigo-700">
                    {d.dependantProfile.name.slice(0, 2).toUpperCase()}
                  </span>
                  <div className="min-w-0 flex-1">
                    <p className="text-sm font-semibold text-gray-900">{[d.dependantProfile.name, d.dependantProfile.lastName].filter(Boolean).join(' ')}</p>
                    <p className="truncate text-xs text-gray-500">{d.dependantProfile.contactNo || d.dependantProfile.email || 'No contact on file'}</p>
                  </div>
                </li>
              ))}
            </ul>
          )}
        </Card>
      </div>

      <p className="text-xs text-gray-400">Read-only. Passport and ID numbers are masked. To change any detail, contact HR.</p>
    </div>
  );
}
