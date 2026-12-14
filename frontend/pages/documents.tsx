import React, { useCallback, useEffect, useState } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';
import { getDocuments, createDocument, updateDocument, attachDocumentFile, getDocumentTypes, getEmployee, getEmployees, downloadDocumentFile, Document, DocumentTypeItem, Employee } from '../lib/api';
import Select from '../components/Select';
import Pagination from '../components/Pagination';
import Modal from '../components/Modal';
import { DateField, SelectField, TextAreaField, TextField } from '../components/Field';

type Tab = 'all' | 'expiring' | 'expired';
type SortKey = 'createdAt' | 'employee' | 'documentTitle' | 'type' | 'issueDate' | 'expiryDate' | 'status' | 'files';
/** HR Admin (4), System Admin (3) and PRO (5) follow expiry across employees. */
const EXPIRY_ROLES = [3, 4, 5];
const WINDOWS = [30, 60, 90];

function ExpiryStatus({ d }: { d: Document }) {
  if (!d.isActive) return <span className="pill off">Inactive</span>;
  if (!d.expiryDate) return <span className="none">—</span>;
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  const end = new Date(d.expiryDate);
  end.setHours(0, 0, 0, 0);
  const days = Math.round((end.getTime() - today.getTime()) / 86400000);
  if (days < 0) return <span className="pill bad">Expired {-days} day{days === -1 ? '' : 's'} ago</span>;
  if (days <= 90) return <span className="pill warn">Expires in {days} day{days === 1 ? '' : 's'}</span>;
  return <span className="pill">Valid</span>;
}

export default function DocumentsPage() {
  const { isAuthenticated, user } = useAuth();
  // System Admin (3) and HR Admin (4) can edit documents; the API enforces the same.
  // HR and System Admin edit documents, and so does PRO. Nobody on the page deletes (the API does not allow it for PRO).
  const canEdit = user?.userTypeId === 3 || user?.userTypeId === 4 || user?.userTypeId === 5;
  const [editing, setEditing] = useState<Document | null>(null);
  const [editError, setEditError] = useState('');
  const [editForm, setEditForm] = useState<any>({ documentTypeId: '', documentTitle: '', issueDate: '', expiryDate: '', identityNo: '', remarks: '', isSelf: true, isActive: true });
  const [documents, setDocuments] = useState<Document[]>([]);
  const [pagination, setPagination] = useState<any>(null);
  const [page, setPage] = useState(1);
  const [pageSize, setPageSize] = useState(25);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [showCreate, setShowCreate] = useState(false);
  const [documentTypes, setDocumentTypes] = useState<DocumentTypeItem[]>([]);
  const [employeeSearch, setEmployeeSearch] = useState('');
  const [employees, setEmployees] = useState<Employee[]>([]);
  const [employeeCountry, setEmployeeCountry] = useState('');
  const [selectedFile, setSelectedFile] = useState<File | null>(null);

  const [form, setForm] = useState<any>({
    profileId: '',
    documentTypeId: '',
    issueDate: '',
    expiryDate: '',
    identityNo: '',
    documentTitle: '',
    remarks: '',
    isSelf: true,
  });

  const router = useRouter();
  const canTrack = !!user && EXPIRY_ROLES.includes(user.userTypeId);
  const [days, setDays] = useState(30);
  const [filterEmployee, setFilterEmployee] = useState('');
  const [filterType, setFilterType] = useState('');
  const [allTypes, setAllTypes] = useState<DocumentTypeItem[]>([]);
  const [counts, setCounts] = useState<{ expiring?: number; expired?: number }>({});
  const tab: Tab = canTrack && (router.query.tab === 'expiring' || router.query.tab === 'expired') ? router.query.tab : 'all';
  const [searchInput, setSearchInput] = useState('');
  const [search, setSearch] = useState('');
  // Nothing chosen: newest first, or soonest expiry on the two expiry tabs.
  const [sort, setSort] = useState<{ by: SortKey; order: 'asc' | 'desc' } | null>(null);
  const activeSort = sort ?? (tab === 'all' ? { by: 'createdAt' as SortKey, order: 'desc' as const } : { by: 'expiryDate' as SortKey, order: 'asc' as const });
  useEffect(() => {
    const t = setTimeout(() => {
      const next = searchInput.trim();
      if (next !== search) {
        setSearch(next);
        setPage(1);
      }
    }, 350);
    return () => clearTimeout(t);
  }, [searchInput, search]);
  const toggleSort = (by: SortKey) => {
    setSort({ by, order: activeSort.by === by && activeSort.order === 'asc' ? 'desc' : 'asc' });
    setPage(1);
  };
  // Functions, not components, so a header button keeps keyboard focus when the page re-renders.
  const sortHead = (by: SortKey, label: string) => (
    <th aria-sort={activeSort.by === by ? (activeSort.order === 'asc' ? 'ascending' : 'descending') : 'none'}>
      <button type="button" onClick={() => toggleSort(by)} className={activeSort.by === by ? activeSort.order : ''}>{label}</button>
    </th>
  );
  const sorted = (by: SortKey) => (activeSort.by === by ? 'sorted' : '');
  const hasFilters = !!(search || filterEmployee || filterType);
  const clearFilters = () => {
    setSearchInput('');
    setSearch('');
    setFilterEmployee('');
    setFilterType('');
    setPage(1);
  };
  const openTab = (t: Tab) => {
    setSort(null);
    setPage(1);
    router.replace({ pathname: '/documents', query: t === 'all' ? {} : { tab: t } }, undefined, { shallow: true });
  };

  // Links from the dashboard: ?days=90 picks the window, ?add=1 opens the new document form.
  useEffect(() => {
    if (!router.isReady) return;
    const d = Number(router.query.days);
    if (WINDOWS.includes(d)) setDays(d);
    if (router.query.add === '1') setShowCreate(true);
  }, [router.isReady, router.query.days, router.query.add]);

  /** What a tab and the two filters ask the API for. */
  const params = useCallback(
    (t: Tab) => ({
      ...(filterEmployee ? { profileId: filterEmployee } : {}),
      ...(filterType ? { documentTypeId: filterType } : {}),
      ...(search ? { search } : {}),
      ...(t === 'expiring' ? { expiringWithinDays: days, isActive: true } : {}),
      ...(t === 'expired' ? { expiry: 'expired', isActive: true } : {}),
    }),
    [filterEmployee, filterType, search, days],
  );

  useEffect(() => {
    if (!isAuthenticated || !router.isReady) return;
    loadDocuments();
  }, [isAuthenticated, router.isReady, page, pageSize, tab, params, sort]);

  // The numbers on the expiry tabs.
  const loadCounts = useCallback(async () => {
    if (!canTrack) return;
    try {
      const [soon, gone] = await Promise.all([getDocuments({ ...params('expiring'), page: 1 }), getDocuments({ ...params('expired'), page: 1 })]);
      setCounts({ expiring: (soon.pagination as any)?.totalItems, expired: (gone.pagination as any)?.totalItems });
    } catch {
      setCounts({});
    }
  }, [canTrack, params]);
  useEffect(() => {
    if (isAuthenticated) loadCounts();
  }, [isAuthenticated, loadCounts]);

  useEffect(() => {
    if (!isAuthenticated) return;
    getDocumentTypes({ pageSize: 100 }).then((r) => setAllTypes(r.data.filter((x) => x.isActive))).catch(() => setAllTypes([]));
  }, [isAuthenticated]);

  // Document type choices: all of them until an employee is chosen, then just that employee's country (plus "ALL").
  useEffect(() => {
    if (!isAuthenticated) return;
    getDocumentTypes({ pageSize: 100, ...(employeeCountry ? { countryCode: employeeCountry } : {}) }).then((r) => {
      const list = r.data.filter((x) => x.isActive);
      setDocumentTypes(list);
      // Changing employee can narrow the list; drop a choice that no longer applies.
      setForm((f: any) => (f.documentTypeId && !list.some((dt) => String(dt.id) === String(f.documentTypeId)) ? { ...f, documentTypeId: '' } : f));
    });
  }, [isAuthenticated, employeeCountry]);

  // Employee choices for the Add Document form; typing narrows the list.
  useEffect(() => {
    if (!isAuthenticated || !showCreate) return;
    const timer = setTimeout(() => {
      getEmployees({ pageSize: 25, isActive: true, ...(employeeSearch.trim() ? { search: employeeSearch.trim() } : {}) })
        .then((r) => setEmployees(r.data))
        .catch(() => setEmployees([]));
    }, 300);
    return () => clearTimeout(timer);
  }, [isAuthenticated, showCreate, employeeSearch]);

  // Once an employee is picked, look up their country so the document type list narrows to it.
  useEffect(() => {
    if (!form.profileId) { setEmployeeCountry(''); return; }
    const emp = employees.find((e) => String(e.profileId) === String(form.profileId));
    if (!emp) return;
    getEmployee(emp.id).then((r) => setEmployeeCountry(r.data.country ?? 'IN')).catch(() => setEmployeeCountry(''));
  }, [form.profileId, employees]);

  const selectedType = documentTypes.find((dt) => String(dt.id) === String(form.documentTypeId));
  const needsDates = !!selectedType?.hasExpiry;

  const loadDocuments = async () => {
    setLoading(true);
    setError('');
    try {
      const res = await getDocuments({ ...params(tab), sortBy: activeSort.by, sortOrder: activeSort.order, page, pageSize });
      setDocuments(res.data);
      setPagination(res.pagination);
    } catch (err: any) {
      setError(err.message || 'Failed to load documents');
    } finally {
      setLoading(false);
    }
  };

  const handleCreate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!form.profileId) {
      setError('Choose an employee');
      return;
    }
    if (needsDates) {
      if (!form.issueDate || !form.expiryDate) {
        setError(`${selectedType!.name} requires both an issue date and an expiry date`);
        return;
      }
      if (form.expiryDate < form.issueDate) {
        setError('Expiry date cannot be before the issue date');
        return;
      }
    }
    setError('');
    try {
      const payload = {
        profileId: parseInt(form.profileId, 10),
        documentTypeId: parseInt(form.documentTypeId, 10),
        ...(needsDates ? { issueDate: form.issueDate, expiryDate: form.expiryDate } : {}),
        identityNo: form.identityNo || undefined,
        documentTitle: form.documentTitle || undefined,
        remarks: form.remarks || undefined,
        isSelf: form.isSelf,
        ...(renewing ? { renewsId: Number(renewing.id) } : {}),
      };
      const created = await createDocument(payload);

      if (selectedFile && created.data.id) {
        await attachDocumentFile(created.data.id, selectedFile);
      }

      closeCreate();
      setEmployeeSearch('');
      setSelectedFile(null);
      setForm({ profileId: '', documentTypeId: '', issueDate: '', expiryDate: '', identityNo: '', documentTitle: '', remarks: '', isSelf: true });
      loadDocuments();
      loadCounts();
    } catch (err: any) {
      setError(err.message || 'Failed to create document');
    }
  };

  // The file is fetched with the sign-in token, then shown from memory (JPG, PNG and PDF only are accepted).
  const [viewing, setViewing] = useState<{ url: string; name: string; mimeType: string; title: string } | null>(null);
  const openFile = async (d: Document, file: NonNullable<Document['files']>[number]['file']) => {
    setError('');
    try {
      const url = await downloadDocumentFile(d.id, file.id);
      const employee = [d.profile?.name, d.profile?.lastName].filter(Boolean).join(' ');
      setViewing({ url, name: file.originalName, mimeType: file.mimeType, title: `${d.documentTitle || d.documentType?.name} · ${employee}` });
    } catch (err: any) {
      setError(err.message || 'Could not open the file');
    }
  };
  useEffect(() => () => { if (viewing) URL.revokeObjectURL(viewing.url); }, [viewing]);

  /** The document being renewed, while the form is open for it. */
  const [renewing, setRenewing] = useState<Document | null>(null);
  /** Expired, or running out within 90 days. */
  const canRenew = (d: Document) => canEdit && d.isActive && !!d.expiryDate && new Date(d.expiryDate).getTime() - Date.now() <= 90 * 86400000;
  const openRenew = (d: Document) => {
    setError('');
    setForm({ profileId: String(d.profileId), documentTypeId: String(d.documentTypeId), issueDate: '', expiryDate: '', identityNo: '', documentTitle: d.documentTitle ?? '', remarks: '', isSelf: d.isSelf });
    setSelectedFile(null);
    setRenewing(d);
    setShowCreate(true);
  };
  const closeCreate = () => {
    setShowCreate(false);
    setRenewing(null);
  };

  const openEdit = (d: Document) => {
    setEditError('');
    setEditForm({
      documentTypeId: String(d.documentTypeId),
      documentTitle: d.documentTitle ?? '',
      issueDate: d.issueDate ? d.issueDate.slice(0, 10) : '',
      expiryDate: d.expiryDate ? d.expiryDate.slice(0, 10) : '',
      identityNo: '', // stored encrypted; leave blank to keep the current number
      remarks: d.remarks ?? '',
      isSelf: d.isSelf,
      isActive: d.isActive,
    });
    setEditing(d);
  };

  const editType = documentTypes.find((dt) => String(dt.id) === String(editForm.documentTypeId));
  const editNeedsDates = !!editType?.hasExpiry;

  const handleUpdate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editing) return;
    if (editNeedsDates) {
      if (!editForm.issueDate || !editForm.expiryDate) {
        setEditError(`${editType!.name} requires both an issue date and an expiry date`);
        return;
      }
      if (editForm.expiryDate < editForm.issueDate) {
        setEditError('Expiry date cannot be before the issue date');
        return;
      }
    }
    setEditError('');
    try {
      await updateDocument(editing.id, {
        documentTypeId: parseInt(editForm.documentTypeId, 10),
        documentTitle: editForm.documentTitle || undefined,
        remarks: editForm.remarks || undefined,
        isSelf: editForm.isSelf,
        isActive: editForm.isActive,
        // A blank identity number keeps the stored one.
        ...(editForm.identityNo ? { identityNo: editForm.identityNo } : {}),
        ...(editNeedsDates ? { issueDate: editForm.issueDate, expiryDate: editForm.expiryDate } : {}),
      });
      setEditing(null);
      loadDocuments();
      loadCounts();
    } catch (err: any) {
      setEditError(err.message || 'Failed to update document');
    }
  };

  const formatDate = (date?: string) => {
    if (!date) return '—';
    return new Date(date).toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' });
  };

  return (
    <div className="el">
      <div className="el-head">
        <div>
          <h2>Documents</h2>
          <p>Manage employee documents and expiry tracking.</p>
        </div>
        <button
          type="button"
          className="add"
          onClick={() => {
            setForm({ profileId: '', documentTypeId: '', issueDate: '', expiryDate: '', identityNo: '', documentTitle: '', remarks: '', isSelf: true });
            setSelectedFile(null);
            setRenewing(null);
            setShowCreate(true);
          }}
        >
          + Add Document
        </button>
      </div>

      {error && <div className="p-4 bg-red-50 border border-red-200 rounded-lg text-red-700 text-sm">{error}</div>}

      <section className="panel">
        {canTrack && (
          <div role="tablist" className="tabs">
            {([['all', 'All', undefined], ['expiring', 'Expiring soon', counts.expiring], ['expired', 'Expired', counts.expired]] as [Tab, string, number | undefined][]).map(([key, label, count]) => (
              <button key={key} type="button" role="tab" aria-selected={tab === key} onClick={() => openTab(key)}>
                {label}{count !== undefined && <em>{count}</em>}
              </button>
            ))}
          </div>
        )}
        <div className="tools">
          <input type="search" aria-label="Search documents" placeholder="Search by title or remarks..." value={searchInput} onChange={(e) => setSearchInput(e.target.value)} />
          {canTrack && tab === 'expiring' && (
            <Select aria-label="Days ahead" className="filter" value={String(days)} onChange={(e) => { setDays(Number(e.target.value)); setPage(1); }}>
              {WINDOWS.map((w) => <option key={w} value={w}>Within {w} days</option>)}
            </Select>
          )}
          {canTrack && (
            <Select
              aria-label="Filter by employee"
              className="filter"
              value={filterEmployee}
              onChange={(e) => { setFilterEmployee(e.target.value); setPage(1); }}
              loadOptions={async (q) => [
                { value: '', label: 'All employees' },
                ...(await getEmployees({ pageSize: 25, ...(q.trim() ? { search: q.trim() } : {}) })).data.map((emp) => ({ value: String(emp.profileId), label: [emp.profile?.name, emp.profile?.lastName].filter(Boolean).join(' '), hint: emp.employeeCode })),
              ]}
              placeholder="All employees"
            />
          )}
          <Select aria-label="Filter by document type" className="filter" value={filterType} onChange={(e) => { setFilterType(e.target.value); setPage(1); }}>
            <option value="">All document types</option>
            {allTypes.map((dt) => <option key={dt.id} value={dt.id}>{dt.name}</option>)}
          </Select>
          {hasFilters && <button type="button" className="clear" onClick={clearFilters}>Clear filters</button>}
        </div>

        <div className="scroll">
          <table aria-busy={loading}>
            <thead>
              <tr>
                {sortHead('employee', 'Employee')}
                {sortHead('documentTitle', 'Title')}
                {sortHead('type', 'Type')}
                {sortHead('issueDate', 'Issued')}
                {sortHead('expiryDate', 'Expires')}
                {sortHead('status', 'Status')}
                {sortHead('files', 'Files')}
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {documents.map((d) => {
                const name = [d.profile?.name, d.profile?.lastName].filter(Boolean).join(' ');
                return (
                  <tr key={d.id}>
                    <td className={sorted('employee')}>
                      <div className="who">
                        <span className="av" aria-hidden="true">{name.split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase()}</span>
                        <b>{name || '—'}</b>
                      </div>
                    </td>
                    <td data-label="Title" className={sorted('documentTitle')}>{d.documentTitle || d.documentType?.name}</td>
                    <td data-label="Type" className={sorted('type')}>{d.documentType?.name}</td>
                    <td data-label="Issued" className={`nowrap ${sorted('issueDate')}`}>{formatDate(d.issueDate)}</td>
                    <td data-label="Expires" className={`nowrap ${sorted('expiryDate')}`}>{formatDate(d.expiryDate)}</td>
                    <td data-label="Status" className={`nowrap ${sorted('status')}`}><ExpiryStatus d={d} /></td>
                    <td data-label="Files" className={sorted('files')}>{d.files?.length || <span className="none">0</span>}</td>
                    <td>
                      <div className="flex gap-1.5">
                        {d.files?.map(({ file }, i) => (
                          <button key={file.id} type="button" className="view" title={file.originalName} onClick={() => openFile(d, file)}>
                            View{d.files!.length > 1 ? ` ${i + 1}` : ''}
                          </button>
                        ))}
                        {canRenew(d) && <button type="button" className="view" onClick={() => openRenew(d)}>Renew</button>}
                        {canEdit && <button type="button" className="view" onClick={() => openEdit(d)}>Edit</button>}
                      </div>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
        {documents.length === 0 && (
          <div className="empty">{loading ? 'Loading...' : hasFilters ? 'No documents match these filters.' : tab === 'expiring' ? `No documents expiring within ${days} days.` : tab === 'expired' ? 'No expired documents.' : 'No documents found.'}</div>
        )}

        {pagination && (
          <Pagination page={page} pageSize={pageSize} total={pagination.totalItems} pageSizes={[25, 50, 100]} onPageChange={setPage} onPageSizeChange={(n) => { setPageSize(n); setPage(1); }} />
        )}
      </section>

      {viewing && (
        <Modal
          title={viewing.title}
          subtitle={viewing.name}
          size="lg"
          onClose={() => setViewing(null)}
          footer={<a href={viewing.url} download={viewing.name} className="px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg transition">Download</a>}
        >
          {viewing.mimeType.startsWith('image/') ? (
            <img src={viewing.url} alt={viewing.name} className="mx-auto max-h-[65vh] max-w-full" />
          ) : (
            <iframe src={viewing.url} title={viewing.name} className="h-[65vh] w-full rounded-lg border border-gray-200" />
          )}
        </Modal>
      )}

      {showCreate && (
        <Modal
          themed
          title={renewing ? 'Renew document' : 'Add document'}
          subtitle={renewing ? [renewing.profile?.name, renewing.profile?.lastName].filter(Boolean).join(' ') + ' · ' + renewing.documentType?.name + ' · expiry ' + formatDate(renewing.expiryDate) + '. The old one is kept as history.' : 'Attach a document to an employee.'}
          size="md"
          onClose={closeCreate}
          footer={
            <>
              <button type="button" className="btn" onClick={closeCreate}>Cancel</button>
              <button type="submit" form="document-create" className="btn pri">{renewing ? 'Save renewal' : 'Add document'}</button>
            </>
          }
        >
          <form id="document-create" onSubmit={handleCreate} className="fields">
            {!renewing && (<>
            <SelectField label="Employee" required value={String(form.profileId)} onChange={(v) => setForm({ ...form, profileId: v })}>
              <option value="">Select employee…</option>
              {employees.map((emp) => (
                <option key={emp.id} value={emp.profileId}>
                  {[emp.profile?.name, emp.profile?.lastName].filter(Boolean).join(' ')} ({emp.employeeCode})
                </option>
              ))}
            </SelectField>
            <SelectField label="Document type" required value={String(form.documentTypeId)} onChange={(v) => setForm({ ...form, documentTypeId: v })}>
              <option value="">Select type…</option>
              {documentTypes.map((dt) => <option key={dt.id} value={dt.id}>{dt.name}{dt.hasExpiry ? ' (expires)' : ''}</option>)}
            </SelectField>
            </>)}
            <TextField className="full" label="Document title" value={form.documentTitle} onChange={(v) => setForm({ ...form, documentTitle: v })} />
            {needsDates && (
              <>
                <DateField label="Issue date" required value={form.issueDate} max={form.expiryDate || undefined} onChange={(v) => setForm({ ...form, issueDate: v })} />
                <DateField label="Expiry date" required value={form.expiryDate} min={form.issueDate || undefined} onChange={(v) => setForm({ ...form, expiryDate: v })} />
              </>
            )}
            <TextField className="full" label="Identity no" value={form.identityNo} onChange={(v) => setForm({ ...form, identityNo: v })} />
            <TextAreaField className="full" label="Remarks" rows={3} value={form.remarks} onChange={(v) => setForm({ ...form, remarks: v })} />
            <label className="drop full">
              <input type="file" aria-label="Attachment" onChange={(e) => setSelectedFile(e.target.files?.[0] || null)} />
              {selectedFile ? <span><b>{selectedFile.name}</b> · choose another</span> : <span><b>Choose a file</b> or drop it here</span>}
            </label>
            <label className="switch full">
              <input type="checkbox" checked={form.isSelf} onChange={(e) => setForm({ ...form, isSelf: e.target.checked })} />
              Self-service document
            </label>
            {error && <div role="alert" className="fail full">{error}</div>}
          </form>
        </Modal>
      )}

      {editing && (
        <Modal
          themed
          title="Edit document"
          subtitle={[editing.profile?.name, editing.profile?.lastName].filter(Boolean).join(' ')}
          size="md"
          onClose={() => setEditing(null)}
          footer={
            <>
              <button type="button" className="btn" onClick={() => setEditing(null)}>Cancel</button>
              <button type="submit" form="document-edit" className="btn pri">Save changes</button>
            </>
          }
        >
          <form id="document-edit" onSubmit={handleUpdate} className="fields">
            <SelectField className="full" label="Document type" required value={String(editForm.documentTypeId)} onChange={(v) => setEditForm({ ...editForm, documentTypeId: v })}>
              <option value="">Select type…</option>
              {documentTypes.map((dt) => <option key={dt.id} value={dt.id}>{dt.name}{dt.hasExpiry ? ' (expires)' : ''}</option>)}
              {!documentTypes.some((dt) => String(dt.id) === String(editForm.documentTypeId)) && (
                <option value={editing.documentTypeId}>{editing.documentType?.name}</option>
              )}
            </SelectField>
            <TextField className="full" label="Document title" value={editForm.documentTitle} onChange={(v) => setEditForm({ ...editForm, documentTitle: v })} />
            {editNeedsDates && (
              <>
                <DateField label="Issue date" required value={editForm.issueDate} max={editForm.expiryDate || undefined} onChange={(v) => setEditForm({ ...editForm, issueDate: v })} />
                <DateField label="Expiry date" required value={editForm.expiryDate} min={editForm.issueDate || undefined} onChange={(v) => setEditForm({ ...editForm, expiryDate: v })} />
              </>
            )}
            <TextField className="full" label="Identity no" hint="Leave blank to keep the current number." value={editForm.identityNo} onChange={(v) => setEditForm({ ...editForm, identityNo: v })} />
            <TextAreaField className="full" label="Remarks" rows={3} value={editForm.remarks} onChange={(v) => setEditForm({ ...editForm, remarks: v })} />
            <label className="switch">
              <input type="checkbox" checked={editForm.isSelf} onChange={(e) => setEditForm({ ...editForm, isSelf: e.target.checked })} />
              Self-service document
            </label>
            <label className="switch">
              <input type="checkbox" checked={editForm.isActive} onChange={(e) => setEditForm({ ...editForm, isActive: e.target.checked })} />
              Active
            </label>
            {editError && <div role="alert" className="fail full">{editError}</div>}
          </form>
        </Modal>
      )}
    </div>
  );
}
