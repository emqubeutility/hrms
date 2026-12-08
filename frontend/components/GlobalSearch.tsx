import React, { useEffect, useRef, useState } from 'react';
import { useRouter } from 'next/router';
import { Employee, getEmployees } from '../lib/api';
import { Avatar, Icon } from './dashboard/ui';

/** Find an employee from any page. The server only returns the people the viewer may see. */
export default function GlobalSearch() {
  const router = useRouter();
  const [term, setTerm] = useState('');
  const [results, setResults] = useState<Employee[] | null>(null);
  const [failed, setFailed] = useState(false);
  const [active, setActive] = useState(0);
  const box = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const q = term.trim();
    setResults(null);
    setFailed(false);
    setActive(0);
    if (q.length < 2) return;
    let stale = false;
    const t = setTimeout(() => {
      getEmployees({ search: q, pageSize: 25 })
        .then((r) => !stale && setResults(r.data.slice(0, 6)))
        .catch(() => !stale && setFailed(true));
    }, 300);
    return () => {
      stale = true;
      clearTimeout(t);
    };
  }, [term]);

  const open = (e: Employee) => {
    setTerm('');
    router.push(`/employee-profile/${e.id}`);
  };

  const onKey = (e: React.KeyboardEvent) => {
    if (e.key === 'Escape') setTerm('');
    if (!results?.length) return;
    if (e.key === 'ArrowDown') { e.preventDefault(); setActive((a) => (a + 1) % results.length); }
    if (e.key === 'ArrowUp') { e.preventDefault(); setActive((a) => (a - 1 + results.length) % results.length); }
    if (e.key === 'Enter') open(results[active]);
  };

  return (
    <div ref={box} className="relative order-last w-full min-w-0 sm:order-none sm:ml-auto sm:w-[270px] sm:transition-[width] sm:focus-within:w-[340px]" onBlur={(e) => !box.current?.contains(e.relatedTarget as Node) && setTerm('')}>
      <label className="flex h-[42px] items-center gap-2 rounded-[13px] border border-gray-200 bg-white px-3 text-gray-400 shadow-sm focus-within:border-blue-400 focus-within:ring-2 focus-within:ring-blue-100">
        <Icon name="search" className="h-4 w-4 shrink-0" />
        <input value={term} onChange={(e) => setTerm(e.target.value)} onKeyDown={onKey} placeholder="Search employees" aria-label="Search employees" role="combobox" aria-expanded={term.trim().length >= 2} aria-controls="global-search-results" className="w-full min-w-0 bg-transparent text-sm text-gray-900 outline-none" />
      </label>
      {term.trim().length >= 2 && (
        <ul id="global-search-results" role="listbox" className="absolute left-0 right-0 z-40 mt-2 min-w-[240px] overflow-hidden rounded-xl border border-gray-200 bg-white py-1 text-sm shadow-lg">
          {failed ? (
            <li className="px-3 py-2 text-red-600">Search is not available right now.</li>
          ) : results === null ? (
            <li className="px-3 py-2 text-gray-500">Searching…</li>
          ) : results.length === 0 ? (
            <li className="px-3 py-2 text-gray-500">No employee found.</li>
          ) : (
            results.map((e, i) => {
              const name = [e.profile.name, (e.profile as { lastName?: string }).lastName].filter(Boolean).join(' ');
              return (
                <li key={e.id} role="option" aria-selected={i === active}>
                  <button type="button" onClick={() => open(e)} onMouseEnter={() => setActive(i)} className={`flex w-full items-center gap-2.5 px-3 py-2 text-left ${i === active ? 'bg-gray-100' : ''}`}>
                    <Avatar name={name} />
                    <span className="min-w-0">
                      <span className="block truncate font-medium text-gray-900">{name}</span>
                      <span className="block truncate text-xs text-gray-500">{[e.employeeCode, e.designation].filter(Boolean).join(' · ')}</span>
                    </span>
                  </button>
                </li>
              );
            })
          )}
        </ul>
      )}
    </div>
  );
}
