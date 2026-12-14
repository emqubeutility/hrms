import React, { useCallback, useEffect, useState } from 'react';
import { useAuth } from '../../lib/auth';
import { TodayState, markAttendance, getToday, minutesText } from '../../lib/attendance-marking-api';
import StatusBadge from '../../components/StatusBadge';

const MOOD_ICON: Record<string, string> = { Happy: '😊', OK: '😐', Sad: '😞', None: '—' };

const timeIn = (iso: string, tz: string) => new Date(iso).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', timeZone: tz });

/** Employee self-service: press IN or OUT for today. One IN and one OUT, that is it for the day. */
export default function MarkAttendancePage() {
  const { isAuthenticated } = useAuth();
  const [state, setState] = useState<TodayState | null>(null);
  const [coords, setCoords] = useState('');
  const [geoNote, setGeoNote] = useState('');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');
  const [clock, setClock] = useState(new Date());

  const load = useCallback(async () => {
    try {
      setState((await getToday()).data);
      setError('');
    } catch (e: any) {
      setError(e.message || 'Could not load today');
    }
  }, []);

  useEffect(() => {
    if (isAuthenticated) load();
  }, [isAuthenticated, load]);

  useEffect(() => {
    const t = setInterval(() => setClock(new Date()), 1000);
    return () => clearInterval(t);
  }, []);

  const gps = state?.settings.gpsRequirement ?? 'OFF';

  /** Asks the browser for the current position. Resolves to "lat,lng", or '' when not available. */
  const locate = (): Promise<string> =>
    new Promise((resolve) => {
      if (gps === 'OFF') return resolve('');
      if (!navigator.geolocation) {
        setGeoNote('This browser cannot share your location.');
        return resolve('');
      }
      navigator.geolocation.getCurrentPosition(
        (p) => {
          const c = `${p.coords.latitude.toFixed(6)},${p.coords.longitude.toFixed(6)}`;
          setCoords(c);
          setGeoNote('');
          resolve(c);
        },
        (err) => {
          setGeoNote(err.code === err.PERMISSION_DENIED ? 'Location is blocked for this site. Allow it in the browser to mark attendance.' : 'Could not get your location.');
          resolve('');
        },
        { enableHighAccuracy: true, timeout: 10_000 },
      );
    });

  /** Pass a mood to mark IN with it right away (clicking an emoji marks immediately, no extra step). */
  const press = async (mood?: string) => {
    if (!state) return;
    setBusy(true);
    setError('');
    setNotice('');
    try {
      const c = await locate();
      if (gps === 'REQUIRED' && !c) throw new Error('Your location is required to mark attendance. Allow location access and try again.');
      const wasIn = state.next === 'IN';
      const res = await markAttendance({ coordinates: c || undefined, mood: wasIn && mood ? mood : undefined });
      setState(res.data);
    } catch (e: any) {
      setError(e.message || 'Could not mark attendance');
    } finally {
      setBusy(false);
    }
  };

  const tz = state?.timeZone ?? 'UTC';
  const localClock = clock.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', second: '2-digit', timeZone: tz });
  const localDate = clock.toLocaleDateString(undefined, { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric', timeZone: tz });
  const rec = state?.record;
  const isIn = state?.next === 'IN';

  const moodRow = isIn && !!state?.settings.moodEnabled && state.settings.moods.length > 0 && !rec?.firstInAt;
  const off = busy || !state?.canMark;
  const done = !!rec?.firstInAt && !!rec?.lastOutAt;
  const facts: [string, string, boolean?][] = [
    ['In', rec?.firstInAt ? timeIn(rec.firstInAt, tz) : '—'],
    ['Out', rec?.lastOutAt ? timeIn(rec.lastOutAt, tz) : '—'],
    ['Worked', rec && rec.workedMinutes !== null ? minutesText(rec.workedMinutes) : '—'],
    ['Late', rec && rec.lateMinutes > 0 ? `${rec.lateMinutes} min` : '—', !!rec && rec.lateMinutes > 0],
  ];

  return (
    <div className="am">
      <div>
        <h2>Mark attendance</h2>
        <p>Press IN when you start and OUT when you finish. Times use your location&apos;s timezone.</p>
      </div>

      {error && <p role="alert" className="note bad">{error}</p>}
      {notice && <p className="note ok">{notice}</p>}
      {geoNote && <p role="alert" className="note warn">{geoNote}</p>}

      {!state ? (
        !error && <p>Loading…</p>
      ) : (
        <div className="cols">
          <section className="punch">
            <div className="time">
              <span>{localDate}</span>
              <strong>{localClock}</strong>
              <small>{tz}</small>
            </div>
            <div className="act">
              <button type="button" className={`go ${isIn ? 'in' : 'out'}`} onClick={() => press()} disabled={off}>
                <span>{busy ? 'Please wait…' : done ? 'Done' : isIn ? 'Mark IN' : 'Mark OUT'}</span>
              </button>
              {!state.canMark && state.blockedReason && <p className="note warn">{state.blockedReason}</p>}
              {moodRow && (
                <div className="moods">
                  <p>How are you feeling today? Tap one to mark IN.</p>
                  <div>
                    {state.settings.moods.map((m) => (
                      <button key={m} type="button" onClick={() => press(m)} disabled={off}>
                        <span aria-hidden="true">{MOOD_ICON[m] ?? ''}</span>
                        {m}
                      </button>
                    ))}
                  </div>
                </div>
              )}
              {gps !== 'OFF' && (
                <p className="geo">{coords ? `Location captured (${coords})` : `Your browser will ask to share your location${gps === 'REQUIRED' ? ' (required)' : ''}.`}</p>
              )}
            </div>
          </section>

          <section className="today">
            <header>
              <h3>Today</h3>
              {rec ? <StatusBadge name={rec.statusName} color={rec.statusColor} approved={rec.approved} /> : <span className="chip">Not marked yet</span>}
            </header>
            <dl>
              {facts.map(([label, value, late]) => (
                <div key={label} className={late ? 'late' : ''}>
                  <dt>{label}</dt>
                  <dd>{value}</dd>
                </div>
              ))}
            </dl>
            <h4>Punches</h4>
            {state.punches.length === 0 ? (
              <p className="none">Nothing recorded yet.</p>
            ) : (
              <ul>
                {state.punches.map((p, i) => (
                  <li key={i} className={p.type === 'IN' ? 'in' : 'out'}>
                    <b>{p.type}</b>
                    <span>{timeIn(p.at, tz)}</span>
                  </li>
                ))}
              </ul>
            )}
          </section>
        </div>
      )}
    </div>
  );
}
