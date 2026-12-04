import React, { useEffect, useState } from 'react';
import { useAuth } from '../lib/auth';
import { getExpiringDocuments, getExpiredDocuments, ExpiryDocument } from '../lib/api';

/** HR Admin (4), System Admin (3) and PRO (5) can see document expiry; the API enforces the same. */
const ALLOWED_TYPES = [3, 4, 5];
const WINDOWS = [30, 60, 90];

function daysFromToday(iso: string) {
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  const d = new Date(iso);
  d.setHours(0, 0, 0, 0);
  return Math.round((d.getTime() - today.getTime()) / 86400000);
}

function formatDate(iso: string) {
  const d = new Date(iso);
  return Number.isNaN(d.getTime()) ? '—' : d.toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' });
}

function StatusPill({ expiry }: { expiry: string }) {
  const days = daysFromToday(expiry);
  if (days < 0) {
    return <span className="rounded-full border border-red-200 bg-red-50 px-2 py-0.5 text-xs font-medium text-red-700">Expired {-days} day{-days === 1 ? '' : 's'} ago</span>;
  }
  return <span className="rounded-full border border-amber-200 bg-amber-50 px-2 py-0.5 text-xs font-medium text-amber-700">Expires in {days} day{days === 1 ? '' : 's'}</span>;
}

export default function DocumentExpiryPage() {
  const { isAuthenticated, user } = useAuth();
  const allowed = !!user && ALLOWED_TYPES.includes(user.userTypeId);
  const [view, setView] = useState<'expiring' | 'expired'>('expiring');
  const [days, setDays] = useState(30);
  const [rows, setRows] = useState<ExpiryDocument[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  useEffect(() => {
    if (!isAuthenticated || !allowed) return;
    setLoading(true);
    setError('');
    const request = view === 'expiring' ? getExpiringDocuments(days) : getExpiredDocuments();
    request
      .then((res) => setRows(res.data))
      .catch((err: any) => setError(err.message || 'Failed to load documents'))
      .finally(() => setLoading(false));
  }, [isAuthenticated, allowed, view, days]);

  if (!allowed) {
    return <div className="p-6 text-sm text-gray-600">Document expiry is available to HR, System Admin and PRO accounts.</div>;
  }

  const tabClass = (active: boolean) =>
    `rounded-lg px-4 py-2 text-sm font-medium ${active ? 'bg-blue-600 text-white' : 'bg-white text-gray-700 hover:bg-gray-100 border border-gray-200'}`;

  return (
    <div className="space-y-6 p-6">
      <div>
        <h1 className="text-xl font-semibold text-gray-900">Document expiry</h1>
        <p className="text-sm text-gray-500">Passports, visas, Emirates IDs and other documents across your branches.</p>
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <button type="button" className={tabClass(view === 'expiring')} onClick={() => setView('expiring')}>Expiring soon</button>
        <button type="button" className={tabClass(view === 'expired')} onClick={() => setView('expired')}>Expired</button>
        {view === 'expiring' && (
          <label className="ml-auto flex items-center gap-2 text-sm text-gray-600">
            Within
            <select
              aria-label="Days ahead"
              value={days}
              onChange={(e) => setDays(Number(e.target.value))}
              className="rounded-md border border-gray-300 px-2 py-1 text-sm text-gray-900"
            >
              {WINDOWS.map((w) => <option key={w} value={w}>{w} days</option>)}
            </select>
          </label>
        )}
      </div>

      {error && <div className="rounded-lg border border-red-200 bg-red-50 p-3 text-sm text-red-700">{error}</div>}

      <div className="overflow-x-auto rounded-xl border border-gray-200 bg-white shadow-sm">
        <table className="min-w-full divide-y divide-gray-200 text-sm">
          <thead className="bg-gray-50 text-left text-xs font-semibold uppercase tracking-wider text-gray-500">
            <tr>
              <th className="px-4 py-3">Employee</th>
              <th className="px-4 py-3">Document type</th>
              <th className="px-4 py-3">Title</th>
              <th className="px-4 py-3">Expiry date</th>
              <th className="px-4 py-3">Status</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-gray-100">
            {loading && (
              <tr><td colSpan={5} className="px-4 py-8 text-center text-gray-400">Loading…</td></tr>
            )}
            {!loading && rows.length === 0 && (
              <tr><td colSpan={5} className="px-4 py-8 text-center text-gray-400">
                {view === 'expiring' ? `No documents expiring within ${days} days.` : 'No expired documents.'}
              </td></tr>
            )}
            {!loading && rows.map((d) => (
              <tr key={String(d.id)} className="hover:bg-gray-50">
                <td className="px-4 py-3 font-medium text-gray-900">{[d.profile.name, d.profile.lastName].filter(Boolean).join(' ')}</td>
                <td className="px-4 py-3 text-gray-600">{d.documentType.name}</td>
                <td className="px-4 py-3 text-gray-600">{d.documentTitle}</td>
                <td className="px-4 py-3 text-gray-600">{formatDate(d.expiryDate)}</td>
                <td className="px-4 py-3"><StatusPill expiry={d.expiryDate} /></td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
