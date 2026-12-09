import React, { useEffect, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';
import { getEmployees, getSites, getParameters, Employee } from '../lib/api';
import Select from '../components/Select';
import Pagination from '../components/Pagination';

/** The server pages employees in these sizes only. */
const SERVER_PAGE_SIZES = [25, 50, 100];

type SortKey = 'name' | 'employeeCode' | 'designation' | 'email' | 'branch' | 'site' | 'shift' | 'department' | 'employmentType' | 'dateOfJoining' | 'status';
type Option = { id: number; label: string };

function fmtDate(d?: string) {
  if (!d) return '—';
  const dt = new Date(d);
  return isNaN(dt.getTime()) ? '—' : dt.toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' });
}

export default function EmployeesPage() {
  const { isAuthenticated } = useAuth();
  const router = useRouter();
  const [employees, setEmployees] = useState<Employee[]>([]);
  const [pagination, setPagination] = useState<any>(null);
  const [searchInput, setSearchInput] = useState('');
  const [search, setSearch] = useState('');
  const [department, setDepartment] = useState('');
  const [siteId, setSiteId] = useState('');
  const [employeeTypeId, setEmployeeTypeId] = useState('');
  const [status, setStatus] = useState<'' | 'true' | 'false'>('');
  const [sortBy, setSortBy] = useState<SortKey>('name');
  const [sortOrder, setSortOrder] = useState<'asc' | 'desc'>('asc');
  const [pageSize, setPageSize] = useState(25);
  const [page, setPage] = useState(1);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [wide, setWide] = useState(false);

  const [departments, setDepartments] = useState<Option[]>([]);
  const [sites, setSites] = useState<Option[]>([]);
  const [employeeTypes, setEmployeeTypes] = useState<Option[]>([]);

  // Links can open the list already searched (?search=…).
  useEffect(() => {
    const q = router.query.search;
    if (typeof q === 'string') {
      setSearchInput(q);
      setSearch(q);
      setPage(1);
    }
  }, [router.query.search]);

  // Debounce typing so we don't query on every keystroke.
  useEffect(() => {
    const t = setTimeout(() => {
      setSearch((prev) => {
        const next = searchInput.trim();
        if (prev !== next) setPage(1);
        return next;
      });
    }, 350);
    return () => clearTimeout(t);
  }, [searchInput]);

  // Filter dropdown options. A failed lookup just leaves that dropdown empty.
  useEffect(() => {
    if (!isAuthenticated) return;
    getParameters('Department')
      .then((r) => setDepartments(r.data.map((d: any) => ({ id: d.id, label: d.text }))))
      .catch(() => {});
    getSites({ pageSize: 100 })
      .then((r) => setSites(r.data.map((s) => ({ id: s.id, label: s.name }))))
      .catch(() => {});
    getParameters('Employee Type')
      .then((r) => setEmployeeTypes(r.data.map((p: any) => ({ id: p.id, label: p.text }))))
      .catch(() => {});
  }, [isAuthenticated]);

  useEffect(() => {
    if (!isAuthenticated) return;
    let cancelled = false;
    (async () => {
      setLoading(true);
      setError('');
      try {
        const params: Record<string, string | number | boolean> = { page, pageSize, sortBy, sortOrder };
        if (search) params.search = search;
        if (department) params.department = department;
        if (siteId) params.siteId = siteId;
        if (employeeTypeId) params.employeeTypeId = employeeTypeId;
        if (status) params.isActive = status;
        const res = await getEmployees(params);
        if (cancelled) return;
        setEmployees(res.data);
        setPagination(res.pagination);
      } catch (err: any) {
        if (!cancelled) setError(err.message || 'Failed to load employees');
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, [isAuthenticated, page, pageSize, search, department, siteId, employeeTypeId, status, sortBy, sortOrder]);

  const hasFilters = !!(search || department || siteId || employeeTypeId || status);

  const clearFilters = () => {
    setSearchInput('');
    setSearch('');
    setDepartment('');
    setSiteId('');
    setEmployeeTypeId('');
    setStatus('');
    setPage(1);
    if (router.query.search) router.replace('/employees', undefined, { shallow: true });
  };

  const onFilter = (setter: (v: any) => void) => (e: { target: { value: string } }) => {
    setter(e.target.value);
    setPage(1);
  };

  const toggleSort = (key: SortKey) => {
    if (sortBy === key) setSortOrder(sortOrder === 'asc' ? 'desc' : 'asc');
    else {
      setSortBy(key);
      setSortOrder('asc');
    }
    setPage(1);
  };

  // A function, not a component, so the button keeps keyboard focus when the page re-renders.
  const sortButton = (k: SortKey, label: string) => (
    <button type="button" onClick={() => toggleSort(k)} className={sortBy === k ? sortOrder : ''}>
      {label}
    </button>
  );
  const ariaSort = (...keys: SortKey[]) => (keys.includes(sortBy) ? (sortOrder === 'asc' ? 'ascending' : 'descending') : 'none');
  const sorted = (...keys: SortKey[]) => (keys.includes(sortBy) ? 'sorted' : '');
  const show = (value?: string | null) => value || <span className="none">—</span>;

  return (
    <div className="el">
      <div className="el-head">
        <div>
          <h2>Employees</h2>
          <p>Manage employee profiles, work details, documents and dependents.</p>
        </div>
        <Link href="/employee-profile/new" className="add">
          + Add Employee
        </Link>
      </div>

      {error && <div className="p-4 bg-red-50 border border-red-200 rounded-lg text-red-700 text-sm">{error}</div>}

      <section className="panel">
        <div className="tools">
          <input type="search" aria-label="Search employees" placeholder="Search by name, code or email..." value={searchInput} onChange={(e) => setSearchInput(e.target.value)} />
          <Select aria-label="Department" value={department} onChange={onFilter(setDepartment)} className="filter">
            <option value="">All departments</option>
            {departments.map((o) => <option key={o.id} value={o.label}>{o.label}</option>)}
          </Select>
          <Select aria-label="Site" value={siteId} onChange={onFilter(setSiteId)} className="filter">
            <option value="">All sites</option>
            {sites.map((o) => <option key={o.id} value={o.id}>{o.label}</option>)}
          </Select>
          <Select aria-label="Employee type" value={employeeTypeId} onChange={onFilter(setEmployeeTypeId)} className="filter">
            <option value="">All types</option>
            {employeeTypes.map((o) => <option key={o.id} value={o.id}>{o.label}</option>)}
          </Select>
          <Select aria-label="Status" value={status} onChange={onFilter(setStatus)} className="filter">
            <option value="">All statuses</option>
            <option value="true">Active</option>
            <option value="false">Inactive</option>
          </Select>
          <button type="button" className="cols" aria-pressed={wide} onClick={() => setWide(!wide)}>
            {wide ? 'Fewer columns' : 'More columns'}
          </button>
          {hasFilters && (
            <button type="button" className="clear" onClick={clearFilters}>
              Clear filters
            </button>
          )}
        </div>

        <div className="scroll">
          <table className={wide ? 'wide' : ''} aria-busy={loading}>
            <thead>
              <tr>
                <th aria-sort={ariaSort('name', 'employeeCode')}>{sortButton('name', 'Name')} <i>·</i> {sortButton('employeeCode', 'Code')}</th>
                <th aria-sort={ariaSort('designation')}>{sortButton('designation', 'Designation')}</th>
                <th aria-sort={ariaSort('email')}>{sortButton('email', 'Email')}</th>
                <th aria-sort={ariaSort('branch', 'site')}>{sortButton('branch', 'Branch')} <i>·</i> {sortButton('site', 'Site')}</th>
                <th aria-sort={ariaSort('shift')}>{sortButton('shift', 'Shift')}</th>
                {wide && <th aria-sort={ariaSort('department')}>{sortButton('department', 'Department')}</th>}
                {wide && <th aria-sort={ariaSort('employmentType')}>{sortButton('employmentType', 'Employee type')}</th>}
                <th aria-sort={ariaSort('dateOfJoining')}>{sortButton('dateOfJoining', 'Joined')}</th>
                <th aria-sort={ariaSort('status')}>{sortButton('status', 'Status')}</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {employees.map((e) => {
                const name = [e.profile?.name, e.profile?.lastName].filter(Boolean).join(' ');
                return (
                  <tr key={e.id}>
                    <td className={sorted('name', 'employeeCode')}>
                      <div className="who">
                        <span className="av" aria-hidden="true">{name.split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase()}</span>
                        <div>
                          <Link href={`/employee-profile/${e.id}`}>{name}</Link>
                          <small className="code">{e.employeeCode}</small>
                        </div>
                      </div>
                    </td>
                    <td data-label="Designation" className={sorted('designation')}>{show(e.designation)}</td>
                    <td data-label="Email" className={sorted('email')}>{show(e.profile?.email || e.workEmail)}</td>
                    <td data-label="Branch · Site" className={sorted('branch', 'site')}>{show(e.branch?.name)}<small>{e.site?.name || 'No site'}</small></td>
                    <td data-label="Shift" className={sorted('shift')}>{show(e.shift?.name)}</td>
                    {wide && <td data-label="Department" className={sorted('department')}>{show(e.department)}</td>}
                    {wide && <td data-label="Employee type" className={sorted('employmentType')}>{show(e.employmentType)}</td>}
                    <td data-label="Joined" className={`nowrap ${sorted('dateOfJoining')}`}>{fmtDate(e.dateOfJoining)}</td>
                    <td data-label="Status" className={sorted('status')}>
                      <span className={`pill ${e.isActive ? '' : 'off'}`}>{e.isActive ? 'Active' : 'Inactive'}</span>
                    </td>
                    <td>
                      <Link href={`/employee-profile/${e.id}`} className="view">Edit</Link>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
        {employees.length === 0 && (
          <div className="empty">{loading ? 'Loading...' : hasFilters ? 'No employees match these filters.' : 'No employees found.'}</div>
        )}

        {pagination && (
          <Pagination page={page} pageSize={pageSize} total={pagination.totalItems} pageSizes={SERVER_PAGE_SIZES} onPageChange={setPage} onPageSizeChange={(n) => { setPageSize(n); setPage(1); }} />
        )}
      </section>
    </div>
  );
}
