import React from 'react';
import Link from 'next/link';

/* Building blocks shared by the home page widgets. */

const PATHS = {
  users: 'M16 21v-1a5 5 0 0 0-5-5H7a5 5 0 0 0-5 5v1M9 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8M22 21v-1a5 5 0 0 0-4-4.9M16 3.1a4 4 0 0 1 0 7.8',
  userPlus: 'M16 21v-1a5 5 0 0 0-5-5H7a5 5 0 0 0-5 5v1M9 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8M19 8v6M16 11h6',
  clock: 'M12 21a9 9 0 1 0 0-18 9 9 0 0 0 0 18M12 7v5l3 2',
  calendar: 'M5 5h14a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7a2 2 0 0 1 2-2M3 10h18M8 3v4M16 3v4',
  inbox: 'M22 12h-6l-2 3h-4l-2-3H2M5.5 5.1 2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.5-6.9A2 2 0 0 0 16.7 4H7.3a2 2 0 0 0-1.8 1.1',
  check: 'M5 12.5l4.5 4.5L19 7.5',
  x: 'M6 6l12 12M18 6 6 18',
  chart: 'M4 20V10M10 20V4M16 20v-7M22 20H2',
  doc: 'M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8zM14 2v6h6M8 13h8M8 17h5',
  alert: 'M12 9v4M12 17h.01M10.3 3.9 1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0',
  gift: 'M20 12v9H4v-9M2 7h20v5H2zM12 22V7M12 7H7.5a2.5 2.5 0 1 1 0-5C11 2 12 7 12 7M12 7h4.5a2.5 2.5 0 1 0 0-5C13 2 12 7 12 7',
  gear: 'M4 6h9M17 6h3M4 12h3M11 12h9M4 18h11M19 18h1M15 8a2 2 0 1 0 0-4 2 2 0 0 0 0 4M9 14a2 2 0 1 0 0-4 2 2 0 0 0 0 4M17 20a2 2 0 1 0 0-4 2 2 0 0 0 0 4',
  wallet: 'M5 6h14a3 3 0 0 1 3 3v8a3 3 0 0 1-3 3H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2M16 13h2M3 9h15',
  search: 'M11 19a8 8 0 1 0 0-16 8 8 0 0 0 0 16M21 21l-4.3-4.3',
} as const;

export type IconName = keyof typeof PATHS;

export const Icon = ({ name, className = 'h-[18px] w-[18px]' }: { name: IconName; className?: string }) => (
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" className={className} aria-hidden="true">
    <path d={PATHS[name]} />
  </svg>
);

export function Card({ title, hint, action, children, className = '' }: { title: string; hint?: string; action?: React.ReactNode; children: React.ReactNode; className?: string }) {
  return (
    <section className={`ph-card ${className}`}>
      <div className="ph-head">
        <div className="min-w-0">
          <h2>{title}</h2>
          {hint && <p className="mt-0.5 text-xs text-gray-500">{hint}</p>}
        </div>
        {action}
      </div>
      {children}
    </section>
  );
}

export const Pill = ({ children }: { children: React.ReactNode }) => <span className="ph-pill">{children}</span>;

export const CardLink = ({ href, children = 'View all' }: { href: string; children?: React.ReactNode }) => (
  <Link href={href} className="text-xs font-medium text-blue-600 hover:text-blue-800">
    {children}
  </Link>
);

export const Skeleton = ({ rows = 3 }: { rows?: number }) => (
  <div className="animate-pulse space-y-3" role="status" aria-label="Loading">
    {Array.from({ length: rows }, (_, i) => (
      <div key={i} className="h-8 rounded-lg bg-gray-100" />
    ))}
  </div>
);

export const Empty = ({ children }: { children: React.ReactNode }) => <p className="flex flex-1 items-center justify-center rounded-xl bg-gray-50 px-4 py-6 text-center text-sm text-gray-500">{children}</p>;

export const Failed = ({ onRetry }: { onRetry: () => void }) => (
  <div role="alert" className="flex flex-1 flex-col items-center justify-center gap-2 rounded-xl bg-red-50 px-4 py-6 text-center text-sm text-red-700">
    This could not be loaded.
    <button type="button" onClick={onRetry} className="rounded-lg border border-red-200 bg-white px-3 py-1 text-xs font-medium hover:bg-red-50">
      Try again
    </button>
  </div>
);

export const Avatar = ({ name }: { name: string }) => (
  <span aria-hidden="true" className="ph-avatar !h-9 !w-9 !rounded-full">
    {name
      .split(/\s+/)
      .slice(0, 2)
      .map((w) => w[0])
      .join('')
      .toUpperCase()}
  </span>
);

/** A calendar date (YYYY-MM-DD) as "8 Dec". Read as UTC so it never slips a day. */
export const shortDate = (iso: string) => new Date(`${iso.slice(0, 10)}T00:00:00Z`).toLocaleDateString('en-GB', { day: 'numeric', month: 'short', timeZone: 'UTC' });

export const ago = (iso: string) => {
  const mins = Math.max(1, Math.round((Date.now() - new Date(iso).getTime()) / 60000));
  if (mins < 60) return `${mins} min ago`;
  if (mins < 1440) return `${Math.round(mins / 60)} h ago`;
  return `${Math.round(mins / 1440)} d ago`;
};
