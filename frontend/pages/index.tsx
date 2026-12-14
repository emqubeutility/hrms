import React, { useCallback, useEffect, useState } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';
import { request } from '../lib/api';
import { UserType } from '../lib/user-types';
import { DashboardSummary, Insights, NotificationItem, TrendPoint, getAttendanceTrend, getDashboard, getInsights, getNotifications } from '../lib/dashboard-api';
import { fmtDays } from '../lib/leave-api';
import AttendanceChart, { ChartRange } from '../components/dashboard/AttendanceChart';
import LeaveRequests from '../components/dashboard/LeaveRequests';
import ProDashboard from '../components/dashboard/ProDashboard';
import { Activity, Celebrations, Departments, Exceptions, ExpiringDocuments, Kpi, LeaveBalance, NotBuilt, Onboarding, OutToday, QuickAction, QuickActions, TodayAttendance } from '../components/dashboard/widgets';
import { Card, Failed, Skeleton, shortDate } from '../components/dashboard/ui';

/*
 * Home page. HR sees the organisation (within the chosen branches), a manager sees their team,
 * everyone else sees their own figures. The API decides what each person gets; a part it does not
 * send is not drawn. Payroll and hiring are not built: their cards say so instead of showing figures.
 */

type Health = 'checking' | 'ok' | 'down';
const clock = (iso: string | null | undefined) => (iso ? new Date(iso).toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' }) : '—');

export default function DashboardPage() {
  const router = useRouter();
  const { isAuthenticated, isLoading, logout, user } = useAuth();
  const [dash, setDash] = useState<DashboardSummary | null>(null);
  const [dashFailed, setDashFailed] = useState(false);
  const [insights, setInsights] = useState<Insights | null>(null);
  const [insightsFailed, setInsightsFailed] = useState(false);
  const [range, setRange] = useState<ChartRange>('week');
  const [halfTrend, setHalfTrend] = useState<TrendPoint[] | null>(null);
  const [trend, setTrend] = useState<TrendPoint[] | null>(null);
  const [trendFailed, setTrendFailed] = useState(false);
  const [notes, setNotes] = useState<NotificationItem[]>([]);
  const [health, setHealth] = useState<Health>('checking');
  const [now, setNow] = useState<Date | null>(null);
  const isPro = user?.userTypeId === UserType.PRO;

  const loadSummary = useCallback(() => {
    setDashFailed(false);
    getDashboard()
      .then((r) => setDash(r.data))
      .catch((err) => {
        setDashFailed(true);
        if (/unauthori[sz]ed|session expired|401/i.test(err.message ?? '')) logout();
      });
  }, [logout]);
  const loadInsights = useCallback(() => {
    setInsightsFailed(false);
    getInsights().then((r) => setInsights(r.data)).catch(() => setInsightsFailed(true));
  }, []);
  const loadTrend = useCallback(() => {
    setTrendFailed(false);
    getAttendanceTrend(range === 'week' ? 7 : 180)
      .then((r) => (range === 'week' ? setTrend : setHalfTrend)(r.data.points))
      .catch(() => setTrendFailed(true));
  }, [range]);

  useEffect(() => {
    setNow(new Date());
    if (isLoading) return;
    if (!isAuthenticated) {
      router.replace('/login');
      return;
    }
    loadSummary();
    if (!isPro) loadInsights();
    getNotifications().then((r) => setNotes(r.data)).catch(() => {});
    request('/health/ready').then(() => setHealth('ok')).catch(() => setHealth('down'));
  }, [isAuthenticated, isLoading, isPro, router, loadSummary, loadInsights]);

  useEffect(() => {
    if (!isLoading && isAuthenticated && !isPro) loadTrend();
  }, [isAuthenticated, isLoading, isPro, loadTrend]);

  if (isLoading || !isAuthenticated) return <Skeleton rows={6} />;

  const team = dash?.team ?? null;
  const mine = dash?.mine ?? null;
  const charts = dash?.charts ?? null;
  const isHr = dash?.role === 'HR';
  const chartPoints = range === 'week' ? trend : halfTrend;

  const yesterday = trend && trend.length > 1 ? trend[trend.length - 2] : null;
  const hadYesterday = !!yesterday && yesterday.present + yesterday.absent + yesterday.onLeave > 0;
  const versus = (today: number, before: number) => (today === before ? 'same as yesterday' : `${Math.abs(today - before)} ${today > before ? 'more' : 'fewer'} than yesterday`);
  const months = charts?.headcount ?? [];
  const joined = months.length > 1 ? months[months.length - 1].count - months[months.length - 2].count : null;
  const expected = team ? team.total - team.offToday : 0;
  const rate = team && expected > 0 ? Math.min(100, Math.round((team.present / expected) * 100)) : null;
  const waiting = team ? team.leaveWaiting + team.correctionsWaiting + team.attendanceToApprove : 0;
  const balance = mine ? mine.balances.reduce((s, b) => s + b.balance, 0) : 0;

  const actions: QuickAction[] = [
    ...(isHr ? [{ label: 'Add employee', href: '/employee-profile/new', icon: 'userPlus' as const }] : []),
    ...(mine ? [{ label: 'Attendance', href: '/attendance/mark', icon: 'clock' as const }] : []),
    ...(mine ? [{ label: 'Apply leave', href: '/leave/my', icon: 'calendar' as const }] : []),
    ...(team && !isHr ? [{ label: 'Approve leave', href: '/leave/team', icon: 'check' as const }] : []),
    ...(isHr ? [{ label: 'Payroll', icon: 'wallet' as const }] : []),
  ];

  const upcoming = (insights?.holidays ?? []).slice(0, 3).map((h) => ({ date: h.date, title: h.name, detail: 'Holiday' }));

  return (
    <div className="mx-auto max-w-[1440px] space-y-[18px]">
      {dashFailed ? (
        <Card title="Dashboard">
          <Failed onRetry={loadSummary} />
        </Card>
      ) : !dash ? (
        <>
          <div className="ph-stats">
            {[0, 1, 2, 3].map((i) => <div key={i} className="h-[170px] animate-pulse rounded-[20px] border border-gray-200 bg-white" />)}
          </div>
          <Card title="Loading"><Skeleton rows={4} /></Card>
        </>
      ) : dash.pro ? (
        <ProDashboard data={dash.pro} today={dash.today} />
      ) : (
        <>
          <div className="ph-stats">
            {team ? (
              <>
                <Kpi label="Total Employees" value={team.total.toLocaleString('en-US')} detail={joined === null ? 'Active employees' : joined > 0 ? `▲ ${joined} joined this month` : 'No new joiners this month'} icon="users" href="/employees" spark={months.map((m) => m.count)} />
                <Kpi label="Present Today" value={team.present} detail={[expected <= 0 ? 'Everyone is off today' : rate === null ? '' : `${rate}% attendance`, team.late ? `${team.late} late` : '', hadYesterday ? versus(team.present, yesterday!.present) : ''].filter(Boolean).join(' · ')} icon="clock" href="/attendance/team" spark={(trend ?? []).map((p) => p.present)} />
                <Kpi label="On Leave" value={team.onLeave} detail={hadYesterday ? versus(team.onLeave, yesterday!.onLeave) : 'Approved leave today'} icon="calendar" href="/leave/team" spark={(trend ?? []).map((p) => p.onLeave)} />
                <Kpi label="Pending Approvals" value={waiting} detail={waiting ? `${team.leaveWaiting} leave · ${team.correctionsWaiting} corrections · ${team.attendanceToApprove} attendance` : 'You are all caught up'} icon="doc" href="/leave/team" spark={team.pendingTrend ?? []} />
              </>
            ) : (
              <>
                <Kpi label="Leave Balance" value={mine ? `${fmtDays(balance)} days` : '—'} detail={mine?.balances.length ? mine.balances.map((b) => `${b.name} ${fmtDays(b.balance)}`).join(' · ') : 'No leave balance yet'} icon="calendar" href={mine ? '/leave/my' : undefined} />
                <Kpi label="My Day" value={mine?.attendance?.statusName ?? 'Not marked'} detail={mine?.attendance ? `In ${clock(mine.attendance.firstInAt)} · Out ${clock(mine.attendance.lastOutAt)}${mine.attendance.lateMinutes ? ` · ${mine.attendance.lateMinutes} min late` : ''}` : 'Attendance for today'} icon="clock" href={mine ? '/attendance/mark' : undefined} spark={(trend ?? []).map((p) => p.present)} />
                <Kpi label="Next Leave" value={mine?.nextLeave ? shortDate(mine.nextLeave.from) : 'None'} detail={mine?.nextLeave ? `${mine.nextLeave.type} · ${fmtDays(mine.nextLeave.days)} days` : 'No approved leave ahead'} icon="gift" />
                <Kpi label="Pending Requests" value={mine?.pendingLeave ?? 0} detail="Leave waiting for a decision" icon="doc" href={mine ? '/leave/my' : undefined} />
              </>
            )}
          </div>

          <div className={charts ? 'ph-row' : 'grid'}>
            <Card
              title={team ? 'Attendance overview' : 'My attendance'}
              action={
                <div className="ph-tabs" role="group" aria-label="Chart period">
                  {(['week', 'half'] as const).map((k) => (
                    <button key={k} type="button" aria-pressed={range === k} onClick={() => setRange(k)}>{k === 'week' ? 'Week' : 'Half year'}</button>
                  ))}
                </div>
              }
            >
              {trendFailed ? <Failed onRetry={loadTrend} /> : chartPoints === null ? <Skeleton rows={5} /> : <AttendanceChart points={chartPoints} range={range} />}
            </Card>
            {charts && <Departments departments={charts.departments} />}
          </div>

          {insights?.attendanceToday && <TodayAttendance rows={insights.attendanceToday} />}

          <div className="ph-row">
            {team || mine ? <LeaveRequests team={!!team} isHr={isHr} myEmployeeId={user?.employeeId ?? null} onDecided={() => { loadSummary(); loadInsights(); }} /> : <div />}
            <QuickActions actions={actions} upcoming={upcoming} />
          </div>

          {insightsFailed ? (
            <Card title="More information">
              <Failed onRetry={loadInsights} />
            </Card>
          ) : !insights ? (
            <Card title="Loading"><Skeleton /></Card>
          ) : (
            <div className="ph-three">
              {insights.exceptions && team && <Exceptions data={insights.exceptions} team={team} />}
              {insights.outToday && <OutToday data={insights.outToday} />}
              {insights.celebrations && <Celebrations items={insights.celebrations} />}
              {isHr && <NotBuilt title="Payroll">The payroll module is not built yet.</NotBuilt>}
              {insights.onboarding && <Onboarding data={insights.onboarding} />}
              <Activity changes={insights.activity} notes={notes} />
              {insights.leaveBalance ? (
                <LeaveBalance title="Leave balance (team average)" rows={insights.leaveBalance} />
              ) : (
                mine && <LeaveBalance title="My leave balance" rows={mine.balances.map((b) => ({ name: b.name, left: b.balance, granted: null }))} />
              )}
              {insights.expiringDocuments && <ExpiringDocuments rows={insights.expiringDocuments} expired={dash.hr?.documentsExpired ?? 0} />}
              {isHr && <NotBuilt title="Open positions">The hiring module is not built yet.</NotBuilt>}
            </div>
          )}
        </>
      )}

      <p className="flex items-center justify-end gap-1.5 text-xs text-gray-400" role="status">
        <i className={`h-1.5 w-1.5 rounded-full ${health === 'ok' ? 'bg-green-500' : health === 'down' ? 'bg-red-500' : 'bg-gray-300'}`} />
        {health === 'ok' ? 'All systems operational' : health === 'down' ? 'Service issue: the database is not responding' : 'Checking system status…'}
      </p>
    </div>
  );
}
