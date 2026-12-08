import React, { useEffect, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';
import { brandLogoSrc, useBranding } from '../lib/branding';
import BranchSwitcher from './BranchSwitcher';
import { NotificationItem, getNotifications } from '../lib/dashboard-api';
import { getMyMenu, MenuNode } from '../lib/api';
import { UserType } from '../lib/user-types';

/* ------------------------------------------------------------------ icons (outline, 24px grid) */

type IconProps = { className?: string };
const Svg = ({ className, children }: IconProps & { children: React.ReactNode }) => (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className={className} aria-hidden="true">
    {children}
  </svg>
);
const HomeIcon = (p: IconProps) => <Svg {...p}><path d="M3 10.5 12 3l9 7.5V20a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z" /></Svg>;
const IdIcon = (p: IconProps) => <Svg {...p}><rect x="3" y="4" width="18" height="16" rx="2" /><circle cx="9" cy="10.5" r="2.25" /><path d="M5.5 17c.6-2 2.2-3 3.5-3s2.9 1 3.5 3M14.5 9h4M14.5 12.5h4" /></Svg>;
const UsersIcon = (p: IconProps) => <Svg {...p}><circle cx="9" cy="8" r="4" /><path d="M2 21v-1a7 7 0 0 1 14 0v1" /><path d="M16 4.1a4 4 0 0 1 0 7.8M18 14.2A7 7 0 0 1 22 21" /></Svg>;
const ClockIcon = (p: IconProps) => <Svg {...p}><circle cx="12" cy="12" r="9" /><path d="M12 7v5l3 2" /></Svg>;
const CalendarIcon = (p: IconProps) => <Svg {...p}><rect x="3" y="5" width="18" height="16" rx="2" /><path d="M3 10h18M8 3v4M16 3v4" /></Svg>;
const WalletIcon = (p: IconProps) => <Svg {...p}><rect x="2.5" y="6" width="19" height="14" rx="2.5" /><path d="M2.5 10h19M16 15h2" /><path d="M5 6V5a2 2 0 0 1 2-2h9" /></Svg>;
const BarsIcon = (p: IconProps) => <Svg {...p}><path d="M5 20V11M12 20V4M19 20v-6" /></Svg>;
const GearIcon = (p: IconProps) => (
  <Svg {...p}>
    <circle cx="12" cy="12" r="3" />
    <path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z" />
  </Svg>
);
const SlidersIcon = (p: IconProps) => <Svg {...p}><path d="M4 6h9M17 6h3M4 12h3M11 12h9M4 18h11M19 18h1" /><circle cx="15" cy="6" r="2" /><circle cx="9" cy="12" r="2" /><circle cx="17" cy="18" r="2" /></Svg>;
const ChevronRight = (p: IconProps) => <Svg {...p}><path d="M9 6l6 6-6 6" /></Svg>;
const ChevronDown = (p: IconProps) => <Svg {...p}><path d="M6 9l6 6 6-6" /></Svg>;
const BellIcon = (p: IconProps) => <Svg {...p}><path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9" /><path d="M13.7 21a2 2 0 0 1-3.4 0" /></Svg>;
const GlobeIcon = (p: IconProps) => <Svg {...p}><circle cx="12" cy="12" r="9" /><path d="M3 12h18M12 3c2.5 2.6 3.8 5.6 3.8 9s-1.3 6.4-3.8 9c-2.5-2.6-3.8-5.6-3.8-9S9.5 5.6 12 3z" /></Svg>;
const MenuIcon = (p: IconProps) => <Svg {...p}><path d="M3 6h18M3 12h18M3 18h18" /></Svg>;

const BrandLogo = ({ className }: IconProps) => {
  const { branding } = useBranding();
  if (branding.hasLogo) {
    // eslint-disable-next-line @next/next/no-img-element
    return <img src={brandLogoSrc(branding)} alt={branding.appName} title={branding.appName} className={`rounded-md object-contain ${className ?? ''}`} />;
  }
  return (
  <div className={`flex items-center justify-center rounded-md ${className ?? ''}`} title={branding.appName}>
  <svg xmlns="http://www.w3.org/2000/svg" version="1.1" width="100%" height="100%" x="0" y="0" viewBox="0 0 509.421 509.421" xmlSpace="preserve"><g><path d="M409.421 251.348V123.073c-35.366 0-64.139 28.772-64.139 64.138s28.773 64.137 64.139 64.137"  fill="#9bc9ff" data-original="#9bc9ff"></path><path d="M473.56 187.211c0-35.366-28.772-64.138-64.139-64.138v128.275c35.367 0 64.139-28.772 64.139-64.137"  fill="#57a4ff" data-original="#57a4ff"></path><path d="M509.421 366.348c0-55.14-44.859-100-100-100-28.619 0-55.206 12.071-73.879 32.602 26.098 21.11 43.814 52.191 47.288 87.398h126.591zM173.879 298.95c-18.673-20.53-45.26-32.602-73.879-32.602-55.14 0-100 44.86-100 100v20h126.59c3.475-35.207 21.191-66.288 47.289-87.398M100 251.348V123.073c-35.366 0-64.138 28.772-64.138 64.138S64.634 251.348 100 251.348"  fill="#9bc9ff" data-original="#9bc9ff"></path><path d="M164.138 187.211c0-35.366-28.772-64.138-64.138-64.138v128.275c35.366 0 64.138-28.772 64.138-64.137"  fill="#57a4ff" data-original="#57a4ff"></path><path d="M335.542 298.95c-22.114-17.888-50.242-28.619-80.832-28.619v148.76h128.75v-20c0-4.3-.216-8.55-.63-12.742-3.474-35.208-21.19-66.289-47.288-87.399M334.71 170.331c0-44.11-35.89-80-80-80v160c44.11 0 80-35.88 80-80"  fill="#003f8a" data-original="#003f8a"></path><path d="M173.879 298.95c-26.098 21.11-43.814 52.191-47.289 87.398-.414 4.193-.63 8.443-.63 12.742v20h128.75V270.33c-30.589.001-58.717 10.732-80.831 28.62M254.71 250.331v-160c-44.11 0-80 35.89-80 80 0 44.12 35.89 80 80 80"  fill="#005ece" data-original="#005ece"></path></g></svg></div>
  );
};

/* ------------------------------------------------------------------ navigation model */

interface NavChild {
  href: string;
  label: string;
}

interface NavEntry {
  key: string;
  label: string;
  icon: (p: IconProps) => React.JSX.Element;
  href?: string;
  children?: NavChild[];
  /** Module not built yet: shown (as in the mockup) but not clickable. */
  soon?: boolean;
  /** Show the expand chevron, as in the mockup. */
  chevron?: boolean;
}

const ROLE_LABEL: Record<number, string> = {
  [UserType.Executive]: 'Executive',
  [UserType.Manager]: 'Manager',
  [UserType.SystemAdmin]: 'System Admin',
  [UserType.HRAdmin]: 'HR Admin',
  [UserType.PRO]: 'PRO',
};

/** Pages that work without signing in. Every other page sends a signed-out visitor to /login. */
const PUBLIC_PATHS = ['/login', '/reset-password'];

/** DefaultIcon covers any menu item a System Admin adds without picking one of these classes. */
const DefaultIcon = (p: IconProps) => <Svg {...p}><circle cx="12" cy="12" r="2" /><circle cx="5" cy="12" r="1.5" /><circle cx="19" cy="12" r="1.5" /></Svg>;
const ICON_BY_CLASS: Record<string, (p: IconProps) => React.JSX.Element> = {
  'fa fa-home': HomeIcon,
  'fa fa-users': UsersIcon,
  'fa fa-clock-o': ClockIcon,
  'fa fa-calendar': CalendarIcon,
  'fa fa-cogs': GearIcon,
  'fa fa-sliders': SlidersIcon,
  'fa fa-id-card': IdIcon,
};

/**
 * The sidebar's main sections, built from what Menus & Rights (GET /rbac/my-menu) actually grants
 * this user — a group heading becomes an expandable entry, a leaf with a pageUrl becomes a link.
 * getMyMenu already drops any branch with nothing visible in it, so every node here has something to show.
 */
function buildEntries(nodes: MenuNode[]): NavEntry[] {
  return nodes.map((n) => {
    const icon = (n.iconClass && ICON_BY_CLASS[n.iconClass]) || DefaultIcon;
    if (n.pageUrl) return { key: `m${n.id}`, label: n.name, icon, href: n.pageUrl };
    const children: NavChild[] = n.children.filter((c) => c.pageUrl).map((c) => ({ href: c.pageUrl as string, label: c.name }));
    return { key: `m${n.id}`, label: n.name, icon, children };
  });
}

function initialsOf(name?: string | null) {
  if (!name) return '?';
  const parts = name.replace(/[._-]+/g, ' ').trim().split(/\s+/);
  return ((parts[0]?.[0] ?? '') + (parts[1]?.[0] ?? '')).toUpperCase() || name[0].toUpperCase();
}

/* ------------------------------------------------------------------ layout */

export default function Layout({ children }: { children: React.ReactNode }) {
  const router = useRouter();
  const { isAuthenticated, isLoading, logout, user } = useAuth();
  const { branding } = useBranding();
  const [mobileOpen, setMobileOpen] = useState(false);
  const [collapsed, setCollapsed] = useState(false);
  // The top bar turns compact once the page is scrolled. Two thresholds stop it flickering as its height changes.
  const [scrolled, setScrolled] = useState(false);
  useEffect(() => {
    const onScroll = () => setScrolled((was) => window.scrollY > (was ? 4 : 32));
    onScroll();
    window.addEventListener('scroll', onScroll, { passive: true });
    return () => window.removeEventListener('scroll', onScroll);
  }, []);
  const [menu, setMenu] = useState<MenuNode[]>([]);
  const [open, setOpen] = useState<Record<string, boolean>>({});
  const [profileOpen, setProfileOpen] = useState(false);
  const [bellOpen, setBellOpen] = useState(false);
  const [notes, setNotes] = useState<NotificationItem[]>([]);
  const [seenAt, setSeenAt] = useState(0);
  useEffect(() => {
    try { setSeenAt(Number(localStorage.getItem('hrms.notesSeen') || 0)); } catch { /* storage unavailable */ }
  }, []);
  useEffect(() => {
    if (!isAuthenticated) return;
    const load = () => getNotifications().then((r) => setNotes(r.data)).catch(() => {});
    load();
    const t = setInterval(load, 120_000);
    return () => clearInterval(t);
  }, [isAuthenticated]);
  const unread = notes.filter((n) => new Date(n.at).getTime() > seenAt).length;
  const openBell = () => {
    setBellOpen((v) => !v);
    const now = Date.now();
    setSeenAt(now);
    try { localStorage.setItem('hrms.notesSeen', String(now)); } catch { /* storage unavailable */ }
  };

  const mustChangePassword = !!user?.mustChangePassword;

  useEffect(() => {
    if (!isAuthenticated || mustChangePassword) return;
    getMyMenu()
      .then((res) => setMenu(res.data))
      .catch(() => setMenu([]));
  }, [isAuthenticated, mustChangePassword]);

  useEffect(() => {
    if (!isLoading && isAuthenticated && mustChangePassword && router.pathname !== '/change-password') {
      router.replace('/change-password');
    }
  }, [isLoading, isAuthenticated, mustChangePassword, router]);

  // Remember the collapsed rail per browser (convenience only).
  useEffect(() => {
    try {
      setCollapsed(localStorage.getItem('hrms.sidebarCollapsed') === '1');
    } catch {
      /* storage unavailable */
    }
  }, []);
  const toggleCollapsed = () => {
    setCollapsed((v) => {
      try {
        localStorage.setItem('hrms.sidebarCollapsed', v ? '0' : '1');
      } catch {
        /* storage unavailable */
      }
      return !v;
    });
  };


  // Close menus on navigation.
  useEffect(() => {
    const close = () => {
      setMobileOpen(false);
      setProfileOpen(false);
      setBellOpen(false);
    };
    router.events.on('routeChangeStart', close);
    return () => router.events.off('routeChangeStart', close);
  }, [router.events]);

  const publicPage = PUBLIC_PATHS.includes(router.pathname);
  useEffect(() => {
    if (!isLoading && !isAuthenticated && !publicPage) router.replace('/login');
  }, [isLoading, isAuthenticated, publicPage, router]);

  if (isLoading || (!isAuthenticated && !publicPage)) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gray-50">
        <div className="h-12 w-12 animate-spin rounded-full border-b-2 border-blue-600" />
      </div>
    );
  }

  if (!isAuthenticated) return <>{children}</>;

  const userType = user?.userTypeId as UserType | undefined;
  const roleLabel = (userType && ROLE_LABEL[userType]) || 'User';
  const displayName = user?.fullName || user?.username || 'User';

  // Everything here is exactly what Menus & Rights grants this user; no role is hardcoded here.
  const rbacEntries = buildEntries(menu);
  const entries: NavEntry[] = [
    ...rbacEntries,
    { key: 'payroll', label: 'Payroll', icon: WalletIcon, soon: true },
    { key: 'reports-soon', label: 'Reports', icon: BarsIcon, soon: true, chevron: true },
  ];

  // "My profile" is /my-profile, which redirects to the viewer's own employee page; highlight it there too.
  const pathMatches = (href: string) =>
    href === '/'
      ? router.pathname === '/'
      : href === '/my-profile'
        ? router.pathname === href || (user?.employeeId != null && router.asPath.startsWith(`/employee-profile/${user.employeeId}`))
        : router.pathname === href || router.pathname.startsWith(`${href}/`) || router.asPath.startsWith(`${href}/`);
  const isEmployeeProfile = router.pathname.startsWith('/employee-profile');
  const entryActive = (e: NavEntry) =>
    (e.href && pathMatches(e.href)) || (e.children ?? []).some((c) => pathMatches(c.href)) || (isEmployeeProfile && (e.children ?? []).some((c) => c.href === '/employees'));
  const isOpen = (e: NavEntry) => open[e.key] ?? entryActive(e);

  const doLogout = () => logout().then(() => router.push('/login'));


  // Badges come from the approval notices, which the server only sends to the people who decide.
  const waitingFor = (href: string) => {
    const id = href === '/leave/team' ? 'wait-leave' : href === '/attendance/corrections' ? 'wait-corr' : '';
    return Number.parseInt(notes.find((n) => n.id === id)?.title ?? '', 10) || 0;
  };

  /* ---------------- sidebar row (link, group or disabled "soon" item) ---------------- */
  const hide = collapsed ? 'lg:hidden' : '';
  const itemCls = (active: boolean) => `ph-item ${active ? 'on' : ''} ${collapsed ? 'lg:justify-center lg:!px-0' : ''}`;

  const renderEntry = (e: NavEntry) => {
    const Icon = e.icon;
    const active = !!entryActive(e);
    const inner = (
      <>
        <span className="ph-ic"><Icon className="h-[19px] w-[19px]" /></span>
        <span className={`${hide} min-w-0 flex-1 truncate`}>{e.label}</span>
      </>
    );

    if (e.soon) {
      return (
        <div key={e.key} className={itemCls(false)} title={`${e.label} — coming in a later phase`} aria-disabled="true">
          {inner}
        </div>
      );
    }

    if (e.href) {
      return (
        <Link key={e.key} href={e.href} className={itemCls(active)} title={collapsed ? e.label : undefined} aria-current={active ? 'page' : undefined}>
          {inner}
        </Link>
      );
    }

    const expanded = isOpen(e) && !collapsed;
    const waiting = (e.children ?? []).reduce((n, c) => n + waitingFor(c.href), 0);
    return (
      <div key={e.key}>
        <button
          type="button"
          onClick={() => {
            if (collapsed) {
              toggleCollapsed();
              setOpen((o) => ({ ...o, [e.key]: true }));
            } else {
              setOpen({ ...Object.fromEntries(entries.map((x) => [x.key, false])), [e.key]: !isOpen(e) });
            }
          }}
          className={`${itemCls(false)} ${active ? 'here' : ''} ${expanded ? 'open' : ''}`}
          title={collapsed ? e.label : undefined}
          aria-expanded={expanded}
        >
          {inner}
          {!expanded && waiting > 0 && <span className={`ph-count ${hide}`}>{waiting}</span>}
          <ChevronRight className={`${hide} ph-chev h-4 w-4 shrink-0`} />
        </button>
        {/* Always in the page so opening and closing can animate; hidden from keyboard and readers when closed. */}
        <div className={`ph-sub ${expanded ? 'open' : ''}`}>
          <div>
            <ul>
              {(e.children ?? []).map((c, i) => {
                const childActive = pathMatches(c.href) || (c.href === '/employees' && isEmployeeProfile);
                return (
                  <li key={c.href} style={{ transitionDelay: expanded ? `${60 + i * 40}ms` : '0ms' }}>
                    <Link href={c.href} className={`ph-subitem ${childActive ? 'on' : ''}`} aria-current={childActive ? 'page' : undefined}>
                      <span className="truncate">{c.label}</span>
                      {waitingFor(c.href) > 0 && <span className="ph-count">{waitingFor(c.href)}</span>}
                    </Link>
                  </li>
                );
              })}
            </ul>
          </div>
        </div>
      </div>
    );
  };

  const onHome = router.pathname === '/';

  return (
    <div className="ph flex min-h-screen">
      {mobileOpen && <div className="fixed inset-0 z-40 bg-gray-900/50 lg:hidden" onClick={() => setMobileOpen(false)} />}

      {/* ============ SIDEBAR ============ */}
      <aside
        className={`fixed inset-y-0 left-0 z-50 flex w-[258px] shrink-0 flex-col border-r bg-white px-3.5 py-[18px] shadow-xl transition-all duration-300 lg:sticky lg:top-0 lg:h-screen lg:translate-x-0 lg:shadow-none ${
          mobileOpen ? 'translate-x-0' : '-translate-x-full'
        } ${collapsed ? 'lg:w-[84px]' : ''}`}
        style={{ borderColor: 'var(--line)' }}
        aria-label="Main navigation"
      >
        <div className={`ph-brand flex items-center gap-3 px-2 pb-3 ${collapsed ? 'lg:justify-center lg:px-0' : ''}`}>
          {branding.hasLogo ? <BrandLogo className="h-10 w-10 shrink-0" /> : <span className="ph-logo">{branding.appName.charAt(0).toUpperCase()}</span>}
          <p className={`${hide} truncate text-[19px] font-extrabold`} style={{ color: 'var(--text)' }}>{branding.appName}</p>
        </div>

        <nav className="ph-nav min-h-0 flex-1 space-y-1 overflow-y-auto overflow-x-hidden">
          <p className={`ph-group ${hide}`}>Main</p>
          {entries.filter((e) => !e.soon).map(renderEntry)}
          <p className={`ph-group ${hide}`}>Coming soon</p>
          {entries.filter((e) => e.soon).map(renderEntry)}
        </nav>

        {/* Signed-in user and logout */}
        <div className={`ph-user ${collapsed ? 'lg:flex-col lg:!p-1.5' : ''}`}>
          <Link href="/account" className="flex min-w-0 flex-1 items-center gap-2.5" title={`My account: ${displayName}`}>
            <span className="ph-avatar !h-9 !w-9 !rounded-[11px]">{initialsOf(displayName)}</span>
            <span className={`${hide} min-w-0 leading-tight`}>
              <span className="block truncate text-[13px] font-semibold" style={{ color: 'var(--text)' }}>{displayName}</span>
              <span className="block truncate text-[11px]" style={{ color: 'var(--muted)' }}>{roleLabel}</span>
            </span>
          </Link>
          <button type="button" onClick={doLogout} className="ph-logout" aria-label="Logout" title="Logout">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="h-[18px] w-[18px]" aria-hidden="true">
              <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4M16 17l5-5-5-5M21 12H9" />
            </svg>
          </button>
        </div>
      </aside>

      {/* ============ MAIN ============ */}
      <div className="flex min-w-0 flex-1 flex-col">
        <main className="flex-1 px-4 pb-10 sm:px-6 lg:px-7">
          {/* Top bar */}
          <header className={`ph-top ${scrolled ? 'small' : ''} -mx-4 mb-2 flex flex-wrap items-center gap-3 px-4 sm:-mx-6 sm:flex-nowrap sm:px-6 lg:-mx-7 lg:gap-3.5 lg:px-7`}>
            <button
              type="button"
              onClick={() => (window.matchMedia('(min-width: 1024px)').matches ? toggleCollapsed() : setMobileOpen(true))}
              className="ph-btn"
              aria-label="Toggle sidebar"
            >
              <MenuIcon className="h-5 w-5" />
            </button>

            {onHome && (
              <div className="min-w-0">
                <h1 className="text-[21px] font-bold leading-tight">Dashboard</h1>
                <p className="hidden truncate text-sm md:block" style={{ color: 'var(--muted)' }}>
                  Welcome back, {displayName.split(' ')[0]} · {new Date().toLocaleDateString('en-GB', { weekday: 'long', day: 'numeric', month: 'long' })}
                </p>
              </div>
            )}

            <div className="ml-auto flex shrink-0 items-center gap-2 text-sm font-medium text-gray-700 sm:gap-3">
              {/* Branch */}
              <BranchSwitcher />

              {/* Notifications */}
              <div className="relative">
                <button
                  type="button"
                  onClick={() => { openBell(); setProfileOpen(false); }}
                  className="ph-btn"
                  aria-label="Notifications"
                  aria-expanded={bellOpen}
                >
                  <BellIcon className="h-[18px] w-[18px]" />
                  {unread > 0 && <span className="absolute -right-1 -top-1 flex h-4 min-w-[16px] items-center justify-center rounded-full bg-red-600 px-1 text-[10px] font-semibold text-white">{unread > 9 ? '9+' : unread}</span>}
                </button>
                {bellOpen && (
                  <div className="fixed inset-x-4 top-20 z-40 rounded-xl sm:absolute sm:inset-x-auto sm:right-0 sm:top-auto sm:mt-2 sm:w-80 border border-gray-200 bg-white text-sm shadow-lg">
                    <p className="border-b border-gray-100 px-4 py-3 font-semibold text-gray-900">Notifications</p>
                    {notes.length === 0 ? (
                      <p className="px-4 py-4 text-gray-500">You are all caught up.</p>
                    ) : (
                      <ul className="max-h-96 divide-y divide-gray-100 overflow-y-auto">
                        {notes.map((n) => (
                          <li key={n.id}>
                            <Link href={n.href} onClick={() => setBellOpen(false)} className="block px-4 py-3 hover:bg-gray-50">
                              <p className="font-medium text-gray-900">{n.title}</p>
                              <p className="mt-0.5 text-xs text-gray-500">{n.detail}</p>
                            </Link>
                          </li>
                        ))}
                      </ul>
                    )}
                  </div>
                )}
              </div>

              {/* Language */}
              <div className="hidden items-center gap-1.5 sm:flex" title="Language">
                <GlobeIcon className="h-[18px] w-[18px] text-gray-500" />
                EN
                <ChevronDown className="h-3.5 w-3.5 text-gray-500" />
              </div>

              {/* Profile */}
              <div className="relative">
                <button
                  type="button"
                  onClick={() => { setProfileOpen((v) => !v); setBellOpen(false); }}
                  className="flex items-center gap-2.5 rounded-lg text-left"
                  aria-expanded={profileOpen}
                  aria-label="Account menu"
                >
                  <span className="ph-avatar" title={`${displayName} · ${roleLabel}`}>{initialsOf(displayName)}</span>
                </button>
                {profileOpen && (
                  <div className="absolute right-0 z-40 mt-2 w-52 overflow-hidden rounded-xl border border-gray-200 bg-white py-1 text-sm shadow-lg">
                    <p className="border-b border-gray-100 px-4 py-2"><b className="block truncate text-gray-900">{displayName}</b><span className="text-xs text-gray-500">{roleLabel}</span></p>
                    <Link href="/account" className="block px-4 py-2 text-gray-700 hover:bg-gray-50">My account</Link>
                    <Link href="/change-password"className="block px-4 py-2 text-gray-700 hover:bg-gray-50">Change password</Link>
                    <button type="button" onClick={doLogout} className="block w-full px-4 py-2 text-left text-red-600 hover:bg-red-50">Logout</button>
                  </div>
                )}
              </div>
            </div>
          </header>

          {children}
        </main>
        {branding.footerText && (
          <footer className="px-4 pb-6 text-center text-xs text-gray-400 sm:px-6 lg:px-7">{branding.footerText}</footer>
        )}
      </div>
    </div>
  );
}
