import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { useAuth } from '../../lib/auth';
import { AttendanceRow, Regularization, cancelCorrection, getMyAttendance, getMyCorrections, minutesText, requestCorrection } from '../../lib/attendance-marking-api';
import Modal from '../../components/Modal';
import { DateField, TextAreaField, TextField } from '../../components/Field';

const monthStart = (y: number, m: number) => `${y}-${String(m + 1).padStart(2, '0')}-01`;
const dayKey = (d: Date) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
const niceDay = (key: string, opts: Intl.DateTimeFormatOptions) => new Date(`${key}T00:00:00Z`).toLocaleDateString('en-GB', { ...opts, timeZone: 'UTC' });
const monthEnd = (y: number, m: number) => new Date(Date.UTC(y, m + 1, 0)).toISOString().slice(0, 10);

/** The signed-in employee's own attendance, by month. */
export default function MyAttendancePage() {
  const { isAuthenticated } = useAuth();
  const [month, setMonth] = useState(() => { const d = new Date(); return { y: d.getFullYear(), m: d.getMonth() }; });
  const [rows, setRows] = useState<AttendanceRow[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [picked, setPicked] = useState(() => dayKey(new Date()));
  const [filter, setFilter] = useState('');
  const [fixes, setFixes] = useState<Regularization[]>([]);
  const [req, setReq] = useState<{ date: string; inTime: string; outTime: string; reason: string } | null>(null);
  const [sending, setSending] = useState(false);

  const load = useCallback(async () => {
    setLoading(true);
    setError('');
    try {
      setRows((await getMyAttendance(monthStart(month.y, month.m), monthEnd(month.y, month.m))).data);
    } catch (e: any) {
      setError(e.message || 'Could not load your attendance');
    } finally {
      setLoading(false);
    }
  }, [month]);

  const loadFixes = useCallback(() => getMyCorrections().then((r) => setFixes(r.data)).catch(() => {}), []);

  useEffect(() => {
    if (isAuthenticated) {
      load();
      loadFixes();
    }
  }, [isAuthenticated, load, loadFixes]);

  const send = async () => {
    if (!req) return;
    if (!req.reason.trim()) return setError('Tell your manager why the day needs correcting');
    if (!req.inTime && !req.outTime) return setError('Give the IN time, the OUT time, or both');
    setSending(true);
    setError('');
    try {
      await requestCorrection({ date: req.date, inTime: req.inTime || undefined, outTime: req.outTime || undefined, reason: req.reason.trim() });
      setReq(null);
      loadFixes();
    } catch (e: any) {
      setError(e.message || 'Could not send the request');
    } finally {
      setSending(false);
    }
  };

  const label = new Date(Date.UTC(month.y, month.m, 1)).toLocaleDateString(undefined, { month: 'long', year: 'numeric', timeZone: 'UTC' });
  const today = dayKey(new Date());
  /** Shows another month and picks today in it, or its first day. */
  const goTo = (y: number, m: number) => {
    const n = new Date(Date.UTC(y, m, 1));
    const next = { y: n.getUTCFullYear(), m: n.getUTCMonth() };
    setMonth(next);
    setPicked(today.startsWith(monthStart(next.y, next.m).slice(0, 7)) ? today : monthStart(next.y, next.m));
    setFilter('');
  };
  const openRequest = (date: string, r?: AttendanceRow) => {
    setError('');
    setReq({ date, inTime: r?.inLocal ?? '', outTime: r?.outLocal ?? '', reason: '' });
  };

  const summary = useMemo(() => {
    const count: Record<string, { code: string; name: string; color: string; n: number }> = {};
    rows.forEach((r) => { (count[r.statusCode] ??= { code: r.statusCode, name: r.statusName, color: r.statusColor, n: 0 }).n++; });
    return Object.values(count);
  }, [rows]);

  const byDate = new Map(rows.map((r) => [r.date, r]));
  const days = Array.from({ length: Number(monthEnd(month.y, month.m).slice(8)) }, (_, i) => `${monthStart(month.y, month.m).slice(0, 8)}${String(i + 1).padStart(2, '0')}`);
  // The week starts on Monday.
  const blanks = (new Date(Date.UTC(month.y, month.m, 1)).getUTCDay() + 6) % 7;
  const sel = byDate.get(picked);
  const workedHours = Math.round(rows.reduce((n, r) => n + (r.workedMinutes ?? 0), 0) / 60);

  return (
    <div className="ac">
      <div className="head">
        <div>
          <h2>My attendance</h2>
          <p>Pick a day to see its times. &quot;Pending&quot; means your manager has not approved it yet.</p>
        </div>
        <div className="month">
          <button type="button" className="nav" onClick={() => goTo(month.y, month.m - 1)} aria-label="Previous month">‹</button>
          <b>{label}</b>
          <button type="button" className="nav" onClick={() => goTo(month.y, month.m + 1)} aria-label="Next month">›</button>
          <button type="button" className="btn" onClick={() => { const d = new Date(); goTo(d.getFullYear(), d.getMonth()); }}>Today</button>
        </div>
      </div>

      {error && !req && <p role="alert" className="alert">{error}</p>}

      <div className="stats">
        {summary.map((s) => (
          <button key={s.code} type="button" className="stat" aria-pressed={filter === s.code} style={{ '--c': s.color } as React.CSSProperties} onClick={() => setFilter(filter === s.code ? '' : s.code)}>
            <small><span className="dot" />{s.name}</small>
            <b>{s.n}</b>
          </button>
        ))}
        <div className="stat">
          <small>Hours worked</small>
          <b>{workedHours}h</b>
        </div>
      </div>

      <div className="layout">
        <section className="card cal" aria-busy={loading}>
          <div className="week">
            {['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((d) => <span key={d}>{d}</span>)}
          </div>
          <div className="days">
            {Array.from({ length: blanks }, (_, i) => <span key={`b${i}`} />)}
            {days.map((key) => {
              const r = byDate.get(key);
              const cls = ['day', r ? 'has' : '', key === today ? 'today' : '', key > today ? 'future' : '', filter && r?.statusCode !== filter ? 'dim' : ''].join(' ');
              return (
                <button key={key} type="button" className={cls} style={r ? ({ '--c': r.statusColor } as React.CSSProperties) : undefined} aria-pressed={key === picked} aria-label={`${niceDay(key, { weekday: 'long', day: 'numeric', month: 'long' })}${r ? `, ${r.statusName}` : ''}`} onClick={() => setPicked(key)}>
                  <span className="n">{Number(key.slice(8))}</span>
                  {r && <span className="s">{r.statusName}</span>}
                  {r && (r.inLocal || r.outLocal) && <span className="t">{r.inLocal ?? '—'} – {r.outLocal ?? '…'}</span>}
                  <span className="flags">
                    {!!r?.lateMinutes && <i>+{r.lateMinutes}m</i>}
                    {r && !r.approved && <i className="p" title="Waiting for approval">P</i>}
                  </span>
                </button>
              );
            })}
          </div>
          <div className="legend">
            {loading && <span>Loading…</span>}
            {!loading && rows.length === 0 && <span>No attendance this month.</span>}
            <span><b>P</b> waiting for approval</span>
            <span><b>+12m</b> minutes late</span>
          </div>
        </section>

        <div className="side">
          <section className="card detail" aria-live="polite">
            <div className="banner">
              <small>Selected day</small>
              <h3>{niceDay(picked, { weekday: 'long', day: 'numeric', month: 'long' })}</h3>
              <span className="chip" style={{ '--c': sel?.statusColor ?? '#ffffff88' } as React.CSSProperties}>
                <span className="dot" />
                {sel ? `${sel.statusName}${sel.approved ? '' : ' · Pending'}` : 'No record'}
              </span>
            </div>
            <div className="body">
              {sel ? (
                <>
                  <dl>
                    <div><dt>In</dt><dd>{sel.inLocal ?? '—'}</dd></div>
                    <div><dt>Out</dt><dd>{sel.outLocal ?? '—'}</dd></div>
                    <div><dt>Worked</dt><dd>{minutesText(sel.workedMinutes)}</dd></div>
                    <div><dt>Late</dt><dd>{sel.lateMinutes ? `${sel.lateMinutes} min` : '—'}</dd></div>
                  </dl>
                  {sel.remarks && <p>{sel.remarks}</p>}
                </>
              ) : (
                <p>{picked > today ? 'This day is still ahead.' : 'Nothing recorded on this day.'}</p>
              )}
              {picked <= today && <button type="button" className="btn pri" onClick={() => openRequest(picked, sel)}>Request correction</button>}
            </div>
          </section>

          <section className="card fixes">
            <header>
              <h3>My correction requests</h3>
              <button type="button" className="link" onClick={() => openRequest(today)}>+ New</button>
            </header>
            {fixes.length === 0 ? (
              <p>No requests yet. Forgot to punch? Ask your manager to correct the day.</p>
            ) : (
              <ul>
                {fixes.map((f) => (
                  <li key={f.id}>
                    <div>
                      <b>{niceDay(f.date, { weekday: 'short', day: '2-digit', month: 'short' })}</b>
                      <small>{[f.requestedIn && `In ${f.requestedIn}`, f.requestedOut && `Out ${f.requestedOut}`, f.reason].filter(Boolean).join(' · ')}</small>
                      {f.decisionNote && <small>{f.decisionNote}</small>}
                    </div>
                    <div className="end">
                      <span className={`pill ${f.status.toLowerCase()}`}>{f.status.charAt(0) + f.status.slice(1).toLowerCase()}</span>
                      {f.status === 'PENDING' && <button type="button" className="cancel" onClick={() => cancelCorrection(f.id).then(loadFixes).catch((e) => setError(e.message))}>Cancel</button>}
                    </div>
                  </li>
                ))}
              </ul>
            )}
          </section>
        </div>
      </div>

      {req && (
        <Modal
          themed
          title="Request a correction"
          subtitle="Times are in your local time. Your manager approves or rejects the request."
          busy={sending}
          onClose={() => setReq(null)}
          footer={
            <>
              <button type="button" className="btn" onClick={() => setReq(null)}>Cancel</button>
              <button type="button" className="btn pri" onClick={send} disabled={sending}>{sending ? 'Sending…' : 'Send request'}</button>
            </>
          }
        >
          <div className="fields">
            <DateField className="full" label="Day" max={today} value={req.date} onChange={(v) => setReq({ ...req, date: v })} />
            <TextField label="IN time" type="time" value={req.inTime} onChange={(v) => setReq({ ...req, inTime: v })} />
            <TextField label="OUT time" type="time" value={req.outTime} onChange={(v) => setReq({ ...req, outTime: v })} />
            <TextAreaField className="full" label="Reason" rows={3} maxLength={300} value={req.reason} onChange={(v) => setReq({ ...req, reason: v })} placeholder="For example: forgot to press OUT" />
            {error && <p role="alert" className="fail full">{error}</p>}
          </div>
        </Modal>
      )}
    </div>
  );
}
