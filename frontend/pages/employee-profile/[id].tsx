import React, { useEffect, useRef, useState } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../../lib/auth';
import { useToast } from '../../lib/toast';
import EmployeePhoto from '../../components/EmployeePhoto';
import EmployeeDocuments from '../../components/EmployeeDocuments';
import EmployeeDependants from '../../components/EmployeeDependants';
import { DateField, SelectField, TextAreaField, TextField } from '../../components/Field';
import {
  EmployeeProfileResponse,
  FieldErrorItem,
  ProfileFieldDef,
  ProfileGroupDef,
  ProfileSectionDef,
  createEmployee,
  getBlankProfile,
  getEmployeeProfile,
  saveEmployeeProfileSection,
  createEmployeeLogin,
  sendEmployeeLoginDetails,
  uploadEmployeePhoto,
  validateNewProfile,
} from '../../lib/api';
import Select from '../../components/Select';

type Values = Record<string, any>;

const ADDRESS_KEY: Record<string, string> = { present: 'presentAddress', permanent: 'permanentAddress' };

function cloneJson<T>(v: T): T {
  return JSON.parse(JSON.stringify(v ?? {}));
}

function Pill({ tone, children }: { tone: 'ok' | 'warn' | 'bad' | 'neutral' | 'info'; children: React.ReactNode }) {
  return <span className={`ep-tag ${tone}`}>{children}</span>;
}

/** Multi-select: chosen values as removable chips, plus a dropdown of the remaining options. */
function MultiSelect({
  id, options, value, onChange, disabled, error, label,
}: {
  id: string;
  options: string[];
  value: string[];
  onChange: (v: string[]) => void;
  disabled: boolean;
  error: boolean;
  label: string;
}) {
  const remaining = options.filter((o) => !value.includes(o));
  return (
    <div className={`ep-chips${error ? ' bad' : ''}${disabled ? ' off' : ''}`}>
      <span className="lb">{label}</span>
      {value.map((v) => (
        <span key={v} className="chip">
          {v}
          {!disabled && (
            <button type="button" onClick={() => onChange(value.filter((x) => x !== v))} aria-label={`Remove ${v}`}>×</button>
          )}
        </span>
      ))}
      {!disabled && (
        <Select
          id={id}
          value=""
          onChange={(e) => e.target.value && onChange([...value, e.target.value])}
          disabled={remaining.length === 0}
          aria-label={`Add to ${label}`}
          className="add flex"
        >
          <option value="">{options.length === 0 ? 'No options yet (add in Masters)' : remaining.length ? (value.length ? 'Add another…' : 'Select…') : 'All selected'}</option>
          {remaining.map((o) => <option key={o} value={o}>{o}</option>)}
        </Select>
      )}
      {disabled && value.length === 0 && <span>—</span>}
    </div>
  );
}

/** Older records stored "English, Hindi" as text; turn it into a list of known options. */
function normalizeMultiselects(r: EmployeeProfileResponse, values: Record<string, Values>) {
  for (const s of r.sections) {
    for (const f of s.groups.flatMap((g) => g.fields ?? [])) {
      if (f.type !== 'multiselect') continue;
      const v = values[s.key]?.[f.key];
      if (typeof v === 'string') {
        const byLower = new Map((f.options ?? []).map((o) => [o.toLowerCase(), o]));
        values[s.key][f.key] = v.split(',').map((x) => byLower.get(x.trim().toLowerCase())).filter((x): x is string => !!x);
      }
    }
  }
  return values;
}

/** Keys a section may send: its fields, repeatable lists, addresses and salary keys. Older stored keys are dropped. */
function allowedKeys(section: ProfileSectionDef): Set<string> {
  const keys = new Set<string>();
  for (const g of section.groups) {
    for (const f of g.fields ?? []) keys.add(f.key);
    if (g.rows) keys.add(g.rows.key);
    if (g.addressLevels) keys.add(ADDRESS_KEY[g.addressLevels]);
    if (g.salaryComponents) { keys.add('salaryTemplateId'); keys.add('componentAmounts'); }
  }
  return keys;
}

function pickKeys(section: ProfileSectionDef, v: Values | undefined): Values {
  const keys = allowedKeys(section);
  return Object.fromEntries(Object.entries(v ?? {}).filter(([k]) => keys.has(k)));
}

function hasContent(v: Values): boolean {
  return Object.values(v).some((x) => (Array.isArray(x) ? x.length > 0 : x && typeof x === 'object' ? Object.values(x).some((y) => y !== '' && y !== null && y !== undefined) : x !== '' && x !== null && x !== undefined));
}

/** Admin-defined field type (planning/system_application_module.md §E) -> Control's internal type. */
const CUSTOM_FIELD_TYPE_MAP: Record<string, string> = {
  Text: 'text',
  Textarea: 'textarea',
  Number: 'number',
  Decimal: 'decimal',
  Date: 'date',
  Dropdown: 'select',
  'Multi-select': 'multiselect',
  Radio: 'radio',
  Checkbox: 'checkbox',
  Email: 'email',
  Phone: 'tel',
  URL: 'url',
  'Yes/No': 'yn',
};

/** One field with its label and error message. */
function Control({
  def, value, onChange, disabled, error, id,
}: {
  def: { type: string; options?: string[]; items?: { value: string; label: string }[]; mono?: boolean; label: string; placeholder?: string; required?: boolean; hint?: string; wide?: boolean };
  value: any;
  onChange: (v: any) => void;
  disabled: boolean;
  error?: string;
  id: string;
}) {
  const { label, required, hint, type } = def;
  const span = def.wide ? 'col-span-full' : '';
  const common = { label, required, hint, error, disabled, className: span };
  const note = error ? <small className="note bad">{error}</small> : hint ? <small className="note">{hint}</small> : null;
  const title = (
    <>
      {label}
      {required && <b> *</b>}
    </>
  );

  if (type === 'multiselect') {
    return (
      <div className="col-span-full min-w-0">
        <MultiSelect id={id} options={def.options ?? []} value={Array.isArray(value) ? value : []} onChange={onChange} disabled={disabled} error={!!error} label={required ? `${label} *` : label} />
        {note}
      </div>
    );
  }
  if (type === 'select') {
    return (
      <SelectField {...common} value={String(value ?? '')} onChange={onChange}>
        <option value="">{(def.items ?? def.options ?? []).length ? 'Select' : 'No options yet'}</option>
        {def.items
          ? def.items.map((o) => <option key={o.value} value={o.value}>{o.label}</option>)
          : (def.options ?? []).map((o) => <option key={o} value={o}>{o}</option>)}
      </SelectField>
    );
  }
  if (type === 'date') return <DateField {...common} value={value ?? ''} onChange={onChange} />;
  if (type === 'textarea') return <TextAreaField {...common} className="col-span-full" value={value ?? ''} onChange={onChange} placeholder={def.placeholder} />;
  if (type === 'yn' || type === 'radio') {
    const choices = type === 'yn' ? ['Yes', 'No'] : def.options ?? [];
    return (
      <div className={`min-w-0 ${span}`}>
        <div className={`ep-choice${error ? ' bad' : ''}`} role="group" aria-label={label}>
          <span>{title}</span>
          <span className="seg">
            {choices.map((o) => (
              // Clicking the chosen answer again clears it.
              <button key={o} type="button" disabled={disabled} aria-pressed={value === o} onClick={() => onChange(value === o ? '' : o)}>{o}</button>
            ))}
          </span>
        </div>
        {note}
      </div>
    );
  }
  if (type === 'checkbox') {
    return (
      <div className={`min-w-0 ${span}`}>
        <label className="ep-choice">
          <span>{title}</span>
          <input id={id} type="checkbox" disabled={disabled} checked={!!value} onChange={(e) => onChange(e.target.checked)} />
        </label>
        {note}
      </div>
    );
  }
  const isNumeric = type === 'number' || type === 'decimal';
  return (
    <TextField
      {...common}
      id={id}
      type={isNumeric ? 'number' : type === 'email' ? 'email' : type === 'tel' ? 'tel' : type === 'url' ? 'url' : 'text'}
      value={String(value ?? '')}
      placeholder={def.placeholder}
      min={isNumeric ? 0 : undefined}
      step={type === 'decimal' ? 'any' : undefined}
      style={def.mono ? { fontFamily: 'ui-monospace, monospace' } : undefined}
      onChange={(v) => onChange(isNumeric ? (v === '' ? '' : Number(v)) : v)}
    />
  );
}

/** A collapsible card for one group of fields. */
function Card({ n, title, tag, open, onToggle, children }: { n: number; title: string; tag?: React.ReactNode; open: boolean; onToggle: () => void; children: React.ReactNode }) {
  return (
    <div className={`ep-acc${open ? ' open' : ''}`}>
      <h4>
        <button type="button" aria-expanded={open} onClick={onToggle}>
          <span className="num">{n}</span>
          <span className="ttl">{title}</span>
          {tag}
          <span className="chev" />
        </button>
      </h4>
      <div className="panel">
        <div>
          <div className="body">{children}</div>
        </div>
      </div>
    </div>
  );
}

const isFilled = (v: any) => (Array.isArray(v) ? v.some(Boolean) : v !== undefined && v !== null && v !== '' && v !== false);
const niceDate = (v: string) => {
  const d = new Date(v);
  return !v || isNaN(d.getTime()) ? '' : d.toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' });
};

/** Pairs of schema groups shown in one card. */
const MERGED: { titles: [string, string]; title: string; subheading?: string }[] = [
  { titles: ['Name', 'Personal details'], title: 'Name and personal details' },
  { titles: ['Contact', 'Emergency contact'], title: 'Contact', subheading: 'Emergency contact' },
];

export default function EmployeeProfilePage() {
  const router = useRouter();
  const { isAuthenticated } = useAuth();
  const isNew = router.query.id === 'new';
  const empId = isNew ? 0 : Number(router.query.id);

  const [data, setData] = useState<EmployeeProfileResponse | null>(null);
  const [values, setValues] = useState<Record<string, Values>>({});
  const [saved, setSaved] = useState<Record<string, Values>>({});
  const [custom, setCustom] = useState<Values>({});
  const [savedCustom, setSavedCustom] = useState<Values>({});
  const [section, setSection] = useState('personal');
  const [errors, setErrors] = useState<FieldErrorItem[]>([]);
  const [notice, setNotice] = useState('');
  // Login (System Access): the result of the last create or send, and the temporary password shown once.
  const [loginNote, setLoginNote] = useState<{ tone: 'ok' | 'info' | 'warn'; text: string; password?: string | null } | null>(null);
  const [loginBusy, setLoginBusy] = useState(false);
  const toast = useToast();
  // Cards the person opened or closed; the others follow the default (first two open).
  const [openCards, setOpenCards] = useState<Record<string, boolean>>({});
  const [loadError, setLoadError] = useState('');
  const [saving, setSaving] = useState(false);
  const [savedAt, setSavedAt] = useState<Record<string, string>>({});
  // Add Employee mode
  const [newCountry, setNewCountry] = useState('IN');
  const [pendingPhoto, setPendingPhoto] = useState<File | null>(null);
  const [sectionErrors, setSectionErrors] = useState<Record<string, FieldErrorItem[]>>({});
  const [creating, setCreating] = useState(false);

  // New employee: a blank nine-section form for the chosen country.
  useEffect(() => {
    if (!isAuthenticated || !isNew) return;
    getBlankProfile(newCountry)
      .then((res) => {
        const b = res.data;
        setData({
          employee: { id: 0, employeeCode: '', name: '', isActive: true, hasPhoto: false, country: b.country, currency: b.currency, addressLevels: b.addressLevels },
          canEdit: true,
          sections: b.sections,
          values: {},
          customFields: b.customFields,
          custom: {},
          salaryTemplates: b.salaryTemplates,
        });
        setValues((prev) => {
          const next = { ...prev };
          next.organization = { ...(prev.organization ?? {}), legalEntityCountry: b.country };
          return next;
        });
      })
      .catch((err) => setLoadError(err.message || 'Failed to load the employee form'));
  }, [isAuthenticated, isNew, newCountry]);

  // Changing "Country of employment" reloads the form for that country (address, bank, statutory fields).
  const chosenCountry = values.organization?.legalEntityCountry;
  useEffect(() => {
    if (isNew && chosenCountry && chosenCountry !== newCountry) setNewCountry(chosenCountry);
  }, [isNew, chosenCountry, newCountry]);

  useEffect(() => {
    if (!isAuthenticated || !empId) return;
    getEmployeeProfile(empId)
      .then((res) => {
        const r = res.data;
        setData(r);
        const v = normalizeMultiselects(r, cloneJson(r.values));
        setValues(v);
        setSaved(cloneJson(v));
        setCustom(cloneJson(r.custom));
        setSavedCustom(cloneJson(r.custom));
      })
      .catch((err) => setLoadError(err.message || 'Failed to load profile'));
  }, [isAuthenticated, empId]);

  // Dependents live outside the schema-driven sections (own endpoints, saved inline), so add it here.
  const sections: ProfileSectionDef[] = [
    ...(data?.sections ?? []),
    ...(data && !isNew
      ? [{ key: 'dependents', title: 'Dependents', group: 'Records', hrOnly: false, description: 'Spouse, children and other family members.', groups: [] } as ProfileSectionDef]
      : []),
  ];
  const current = sections.find((s) => s.key === section) ?? sections[0];
  const canEdit = !!data?.canEdit;
  // Country options come from the Organization schema; currency follows the country (same mapping as the server).
  const headerCountryOptions = (sections
    .find((s) => s.key === 'organization')?.groups.flatMap((g) => g.fields ?? [])
    .find((f) => f.key === 'legalEntityCountry')?.options ?? []) as string[];


  // New employee: the chosen branch sets the country (so the layout and currency follow it).
  // When only one branch is available to this user, it is selected automatically.
  const branchOptions = (sections.flatMap((s) => s.groups.flatMap((g) => g.fields ?? [])).find((f) => f.key === 'branch')?.optionItems ?? []) as { value: string; label: string; country?: string }[];
  const pickedBranch = String(values.organization?.branch ?? '');
  useEffect(() => {
    if (!isNew) return;
    if (!pickedBranch && branchOptions.length === 1) {
      setField('organization', 'branch', branchOptions[0].value);
      return;
    }
    const country = branchOptions.find((o) => o.value === pickedBranch)?.country;
    if (country && headerCountryOptions.includes(country) && country !== chosenCountry) {
      setField('organization', 'legalEntityCountry', country);
    }
  }, [isNew, pickedBranch, branchOptions.length, chosenCountry]);

  // New employee: the payroll site defaults to the chosen branch. If the user has picked a different payroll site, it is kept.
  const defaultPayrollSite = useRef('');
  useEffect(() => {
    if (!isNew || !pickedBranch) return;
    const payroll = String(values.organization?.payrollSite ?? '');
    if (!payroll || payroll === defaultPayrollSite.current) setField('organization', 'payrollSite', pickedBranch);
    defaultPayrollSite.current = pickedBranch;
  }, [isNew, pickedBranch]);

  const sectionCustom = (key: string) => (data?.customFields ?? []).filter((c) => c.tabKey === key);
  const isDirty = (key: string) => {
    const v = JSON.stringify(values[key] ?? {}) !== JSON.stringify(saved[key] ?? {});
    const c = sectionCustom(key).some((f) => JSON.stringify(custom[f.code]) !== JSON.stringify(savedCustom[f.code]));
    return v || c;
  };
  const dirtyCount = sections.filter((s) => isDirty(s.key)).length;

  const setField = (key: string, field: string, value: any) => {
    setValues((prev) => ({ ...prev, [key]: { ...(prev[key] ?? {}), [field]: value } }));
    // Editing a field clears that field's "create employee" error so the red marker goes away.
    setSectionErrors((prev) => {
      const list = prev[key]?.filter((e) => e.field !== field && !e.field.startsWith(`${field}[`));
      if (!prev[key] || list?.length === prev[key].length) return prev;
      const next = { ...prev };
      if (list && list.length) next[key] = list;
      else delete next[key];
      return next;
    });
  };

  const fieldError = (name: string) =>
    errors.find((e) => e.field === name)?.message ?? (current ? sectionErrors[current.key]?.find((e) => e.field === name)?.message : undefined);

  const save = async () => {
    if (!current || !data) return;
    setSaving(true);
    setErrors([]);
    setNotice('');
    const customForSection = Object.fromEntries(sectionCustom(current.key).map((f) => [f.code, custom[f.code] ?? '']));
    try {
      const res = await saveEmployeeProfileSection(data.employee.id, current.key, pickKeys(current, values[current.key]), customForSection);
      const newValues = { ...values, [current.key]: res.data.values };
      setValues(newValues);
      setSaved((prev) => ({ ...prev, [current.key]: cloneJson(res.data.values) }));
      setSavedCustom((prev) => ({ ...prev, ...cloneJson(customForSection) }));
      setSavedAt((prev) => ({ ...prev, [current.key]: new Date().toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' }) }));
      toast.success(`${current.title} saved`);
      if (data.employee.country && current.key === 'organization') {
        getEmployeeProfile(data.employee.id).then((r) => setData(r.data));
      }
      // Login enabled on System Access: create the login now, with a temporary password.
      if (current.key === 'access' && res.data.values.loginEnabled === 'Yes') {
        await createLogin(data.employee.id, true);
      }
    } catch (err: any) {
      setErrors((err.errors as FieldErrorItem[]) ?? []);
      setNotice(err.message || 'Could not save this section');
      toast.error(err.message || 'Could not save this section');
    } finally {
      setSaving(false);
    }
  };

  /** Creates the login for an employee (System Access). Shows the temporary password once. */
  const createLogin = async (employeeId: number, automatic = false) => {
    setLoginBusy(true);
    try {
      const r = await createEmployeeLogin(employeeId);
      const d = r.data;
      if (d.created) toast.success(`Login created for ${d.username}. Copy the temporary password now.`);
      else toast.info(`This employee already has a login (${d.username}).`);
      setLoginNote(
        d.created
          ? { tone: 'ok', text: `Login created. Username: ${d.username}. Share the temporary password below, or email it. The employee must choose a new password at first sign-in.`, password: d.temporaryPassword }
          : { tone: 'info', text: `This employee already has a login (username ${d.username}).` },
      );
    } catch (e: any) {
      // Automatic creation after a save: say why it did not happen; the Create login button is still there.
      setLoginNote({ tone: 'warn', text: automatic ? `Saved, but the login was not created: ${e.message}` : e.message || 'Could not create the login' });
      toast.error(automatic ? `Saved, but the login was not created: ${e.message}` : e.message || 'Could not create the login');
    } finally {
      setLoginBusy(false);
    }
  };

  const sendLogin = async () => {
    if (!data) return;
    setLoginBusy(true);
    try {
      const r = await sendEmployeeLoginDetails(data.employee.id);
      setLoginNote({ tone: 'ok', text: `Login details emailed to ${r.data.sentTo}. The temporary password was changed, so an earlier one no longer works.` });
      toast.success(`Login details emailed to ${r.data.sentTo}`);
    } catch (e: any) {
      setLoginNote({ tone: 'warn', text: e.message || 'Could not send the login details' });
      toast.error(e.message || 'Could not send the login details');
    } finally {
      setLoginBusy(false);
    }
  };

  /** Add Employee: check every section, create the employee, then save each filled section. */
  const createAll = async () => {
    if (!data) return;
    setErrors([]);
    setNotice('');
    const personal = values.personal ?? {};
    const employment = values.employment ?? {};
    if (!String(employment.employmentType ?? '').trim()) {
      setNotice('Choose an employment type in the Employment section: the employee code is generated from it.');
      setSection('employment');
      return;
    }
    const payload: Record<string, { data: Values; custom: Values }> = {};
    for (const s of data.sections) {
      payload[s.key] = {
        data: pickKeys(s, values[s.key]),
        custom: Object.fromEntries(
          sectionCustom(s.key)
            .filter((c) => custom[c.code] !== undefined && custom[c.code] !== '')
            .map((c) => [c.code, custom[c.code]]),
        ),
      };
    }
    setCreating(true);
    try {
      const check = await validateNewProfile(data.employee.country, payload);
      if (!check.data.valid) {
        setSectionErrors(check.data.errors);
        const first = data.sections.find((s) => check.data.errors[s.key]?.length);
        if (first) setSection(first.key);
        const n = Object.keys(check.data.errors).length;
        setNotice(`Please fix the highlighted fields in ${n} section${n > 1 ? 's' : ''} (marked red) before creating the employee.`);
        return;
      }
      setSectionErrors({});
      const created = await createEmployee({
        firstName: personal.firstName,
        middleName: personal.middleName || undefined,
        lastName: personal.lastName || undefined,
        email: personal.personalEmail || undefined,
        employmentType: String(employment.employmentType),
        dateOfJoining: employment.dateOfJoining || undefined,
        designation: values.organization?.designation || undefined,
        workEmail: personal.officialEmail || undefined,
        // The branch chosen in Organization: a branch with a code prefix numbers its own employees.
        branchId: Number(values.organization?.branch) || undefined,
      } as any);
      const id = created.data.id;
      const failed: string[] = [];
      for (const s of data.sections) {
        const body = payload[s.key];
        if (!hasContent(body.data) && !hasContent(body.custom)) continue;
        try {
          await saveEmployeeProfileSection(id, s.key, body.data, body.custom);
        } catch {
          failed.push(s.title);
        }
      }
      let photoFailed = false;
      if (pendingPhoto) {
        try {
          await uploadEmployeePhoto(id, pendingPhoto);
        } catch {
          photoFailed = true;
        }
      }
      const q = new URLSearchParams();
      if (photoFailed) q.set('photoError', '1');
      if (failed.length) q.set('unsaved', failed.join(', '));
      const qs = q.toString();
      router.replace(`/employee-profile/${id}${qs ? `?${qs}` : ''}`);
    } catch (err: any) {
      setErrors((err.errors as FieldErrorItem[]) ?? []);
      setNotice(err.message || 'Could not create the employee');
    } finally {
      setCreating(false);
    }
  };

  /** Leaves the profile and goes back to the employee list. Unsaved changes in any section are discarded, after a warning. */
  const cancel = () => {
    if (dirtyCount > 0 && !window.confirm('Discard the unsaved changes and go back to the employee list?')) return;
    router.push('/employees');
  };

  const renderField = (sec: string, f: ProfileFieldDef, value: any, onChange: (v: any) => void, keyName: string, idx?: number) => (
    <Control
      key={keyName}
      id={`${sec}-${keyName}-${idx ?? ''}`}
      def={{ type: f.type, options: f.options, items: f.optionItems, mono: f.mono, label: f.label, required: f.required, hint: f.hint, wide: f.wide }}
      value={value}
      onChange={onChange}
      disabled={!canEdit}
      error={fieldError(keyName)}
    />
  );

  /** One address: country-specific levels; the permanent one has a "same as present" checkbox. */
  const renderAddress = (sec: string, g: ProfileGroupDef) => {
    const v = values[sec] ?? {};
    const key = ADDRESS_KEY[g.addressLevels as string];
    const levels = data?.employee.addressLevels ?? [];
    const list: string[] = Array.isArray(v[key]) ? v[key] : [];
    const sameKey = g.sameAsKey;
    const same = !!sameKey && v[sameKey] === 'Yes';
    return (
      <div key={key} className="space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h5>{g.title}</h5>
          {sameKey && (
            <label className="ep-same">
              <input type="checkbox" checked={same} disabled={!canEdit} onChange={(e) => setField(sec, sameKey, e.target.checked ? 'Yes' : 'No')} />
              Same as present address
            </label>
          )}
        </div>
        {same ? (
          <p className="ep-empty">Uses the present address.</p>
        ) : (
          <div className="ep-grid">
            {levels.map((label, i) => (
              <Control
                key={i}
                id={`${sec}-${key}-${i}`}
                def={{ type: 'text', label }}
                value={list[i] ?? ''}
                onChange={(val) => {
                  const next = [...list];
                  next[i] = val;
                  setField(sec, key, next);
                }}
                disabled={!canEdit}
              />
            ))}
          </div>
        )}
      </div>
    );
  };

  /** The fields of a group that are shown now. */
  const shownFields = (sec: string, g: ProfileGroupDef) => {
    const v = values[sec] ?? {};
    return (g.fields ?? [])
      // Country of employment follows the branch; it is not edited on the Organization section.
      .filter((f) => !(sec === 'organization' && f.key === 'legalEntityCountry'))
      .filter((f) => !f.showWhen || String(v[f.showWhen.key] ?? '') === f.showWhen.equals);
  };

  const renderFields = (sec: string, g: ProfileGroupDef) =>
    shownFields(sec, g).map((f) => renderField(sec, f, values[sec]?.[f.key], (val) => setField(sec, f.key, val), f.key));

  const renderRows = (sec: string, g: ProfileGroupDef) => {
    const v = values[sec] ?? {};
    const def = g.rows!;
    const rows: Values[] = Array.isArray(v[def.key]) ? v[def.key] : [];
    const updateRows = (next: Values[]) => setField(sec, def.key, next);
    return (
      <div className="space-y-3">
        {rows.length === 0 && <p className="ep-empty">No records yet.</p>}
        {rows.map((row, i) => (
          <div key={i} className="ep-row">
            <div className="flex items-center justify-between">
              <h5>{def.label} {i + 1}</h5>
              {canEdit && (
                <button type="button" className="ep-remove" onClick={() => updateRows(rows.filter((_, j) => j !== i))}>Remove</button>
              )}
            </div>
            <div className="ep-grid">
              {def.fields.map((f) => {
                const name = `${def.key}[${i}].${f.key}`;
                return (
                  <Control
                    key={f.key}
                    id={`${sec}-${def.key}-${i}-${f.key}`}
                    def={{ type: f.type, options: f.options, mono: f.mono, label: f.label, required: f.required }}
                    value={row[f.key]}
                    onChange={(val) => updateRows(rows.map((r, j) => (j === i ? { ...r, [f.key]: val } : r)))}
                    disabled={!canEdit}
                    error={fieldError(name)}
                  />
                );
              })}
            </div>
          </div>
        ))}
        {canEdit && rows.length < def.max && (
          <button type="button" className="ep-add" onClick={() => updateRows([...rows, Object.fromEntries(def.fields.map((f) => [f.key, '']))])}>
            + {def.addLabel}
          </button>
        )}
      </div>
    );
  };

  const hasError = (name: string) => !!fieldError(name);
  const fieldTag = (sec: string, fields: ProfileFieldDef[]) => {
    const v = values[sec] ?? {};
    const n = fields.filter((f) => isFilled(v[f.key])).length;
    if (fields.some((f) => hasError(f.key))) return <Pill tone="bad">Check</Pill>;
    if (n === fields.length) return <Pill tone="ok">Complete</Pill>;
    return n ? <Pill tone="warn">{fields.length - n} empty</Pill> : <Pill tone="neutral">Not started</Pill>;
  };

  /** The section's groups as cards, with the related pairs and the two addresses joined. */
  const buildCards = (sec: ProfileSectionDef) => {
    const v = values[sec.key] ?? {};
    const groups = sec.groups.filter((g) => !g.showWhen || v[g.showWhen.key] === g.showWhen.equals);
    const used = new Set<ProfileGroupDef>();
    const cards: { title: string; tag: React.ReactNode; bad: boolean; body: React.ReactNode }[] = [];
    for (const g of groups) {
      if (used.has(g)) continue;
      if (g.addressLevels) {
        const all = groups.filter((x) => x.addressLevels);
        all.forEach((x) => used.add(x));
        cards.push({ title: 'Address', tag: <Pill tone="neutral">{data?.employee.country} address format</Pill>, bad: false, body: all.map((x) => renderAddress(sec.key, x)) });
        continue;
      }
      if (g.rows) {
        const key = g.rows.key;
        const count = Array.isArray(v[key]) ? v[key].length : 0;
        const bad = errors.some((e) => e.field === key || e.field.startsWith(`${key}[`)) || !!sectionErrors[sec.key]?.some((e) => e.field === key || e.field.startsWith(`${key}[`));
        cards.push({ title: g.title, tag: bad ? <Pill tone="bad">Check</Pill> : <Pill tone="neutral">{count ? `${count} added` : 'None yet'}</Pill>, bad, body: renderRows(sec.key, g) });
        continue;
      }
      const rule = MERGED.find((m) => m.titles[0] === g.title);
      const other = rule && groups.find((x) => x.title === rule.titles[1]);
      if (other) used.add(other);
      const first = shownFields(sec.key, g);
      const second = other ? shownFields(sec.key, other) : [];
      const fields = [...first, ...second];
      if (!fields.length) continue;
      cards.push({
        title: other && rule ? rule.title : g.title,
        tag: fieldTag(sec.key, fields),
        bad: fields.some((f) => hasError(f.key)),
        body: (
          <div className="ep-grid">
            {renderFields(sec.key, g)}
            {other && rule?.subheading && second.length > 0 && <h5 className="col-span-full">{rule.subheading}</h5>}
            {other && renderFields(sec.key, other)}
          </div>
        ),
      });
    }
    const extra = sectionCustom(sec.key);
    if (extra.length > 0) {
      const bad = extra.some((f) => hasError(f.code));
      const n = extra.filter((f) => isFilled(custom[f.code])).length;
      cards.push({
        title: 'Other details',
        tag: bad ? <Pill tone="bad">Check</Pill> : <Pill tone={n === extra.length ? 'ok' : 'neutral'}>{n} of {extra.length} filled</Pill>,
        bad,
        body: (
          <div className="ep-grid">
            {extra.map((f) => (
              <Control
                key={f.code}
                id={`custom-${f.code}`}
                def={{ type: CUSTOM_FIELD_TYPE_MAP[f.fieldType] ?? 'text', options: f.options, label: f.label, placeholder: f.placeholder ?? undefined, required: f.isRequired, hint: f.helpText ?? undefined }}
                value={custom[f.code]}
                onChange={(val) => setCustom((prev) => ({ ...prev, [f.code]: val }))}
                disabled={!canEdit}
                error={fieldError(f.code)}
              />
            ))}
          </div>
        ),
      });
    }
    return cards;
  };

  /** How much of a section is filled in, or null where there is nothing to count. */
  const percent = (sec: ProfileSectionDef): number | null => {
    if (sec.key === 'documents' || sec.key === 'dependents') return null;
    const v = values[sec.key] ?? {};
    const marks: boolean[] = [];
    for (const g of sec.groups) {
      if (g.showWhen && v[g.showWhen.key] !== g.showWhen.equals) continue;
      if (g.rows) marks.push(Array.isArray(v[g.rows.key]) && v[g.rows.key].length > 0);
      else if (g.addressLevels === 'present') marks.push(isFilled(v.presentAddress));
      else marks.push(...shownFields(sec.key, g).map((f) => isFilled(v[f.key])));
    }
    marks.push(...sectionCustom(sec.key).map((f) => isFilled(custom[f.code])));
    return marks.length ? Math.round((marks.filter(Boolean).length / marks.length) * 100) : null;
  };

  if (loadError) return <div className="rounded-lg border border-red-200 bg-red-50 p-4 text-sm text-red-700">{loadError}</div>;
  if (!data || !current) return <div className="text-sm text-gray-500">Loading employee profile…</div>;

  const orgv = values.organization ?? {};
  const emp = data.employee;
  const personalV = values.personal ?? {};
  const typedName = [personalV.firstName, personalV.middleName, personalV.lastName].filter(Boolean).join(' ');
  const displayName = isNew ? typedName || 'New employee' : emp.name;
  const initials = isNew && !typedName ? '+' : displayName.split(' ').map((p: string) => p[0]).slice(0, 2).join('').toUpperCase();
  const managerField = sections.flatMap((s) => s.groups.flatMap((g) => g.fields ?? [])).find((f) => f.key === 'reportingManager');
  const managerLabel =
    managerField?.optionItems?.find((o) => o.value === String(values.employment?.reportingManager ?? ''))?.label ?? (values.employment?.reportingManager || '');
  const branchField = sections.flatMap((s) => s.groups.flatMap((g) => g.fields ?? [])).find((f) => f.key === 'branch');
  const branchLabel = branchField?.optionItems?.find((o) => o.value === String(orgv.branch ?? ''))?.label ?? '';
  const groupsByName = sections.reduce<Record<string, ProfileSectionDef[]>>((acc, s) => {
    (acc[s.group] = acc[s.group] || []).push(s);
    return acc;
  }, {});
  const counted = sections.map(percent).filter((n): n is number => n !== null);
  const overall = counted.length ? Math.round(counted.reduce((a, b) => a + b, 0) / counted.length) : 0;
  const cards = current.key === 'documents' || current.key === 'dependents' ? [] : buildCards(current);
  const cardKey = (title: string) => `${current.key}:${title}`;
  const isOpen = (c: { title: string; bad: boolean }, i: number) => openCards[cardKey(c.title)] ?? (c.bad || i < 2);
  const allOpen = cards.every(isOpen);
  const toggleAll = () => setOpenCards((prev) => ({ ...prev, ...Object.fromEntries(cards.map((c) => [cardKey(c.title), !allOpen])) }));

  return (
    <div className="ep">
      {router.query.photoError && (
        <div role="alert" className="ep-alert warn">The employee was created, but the photo could not be uploaded. Use “Upload photo” to try again.</div>
      )}
      {router.query.unsaved && (
        <div role="alert" className="ep-alert warn">The employee was created, but these sections could not be saved: {String(router.query.unsaved)}. Open them and save again.</div>
      )}

      <section className="ep-hero">
        <EmployeePhoto
          key={isNew ? 'new' : emp.id}
          employeeId={isNew ? undefined : emp.id}
          initials={initials}
          canEdit={canEdit}
          hasPhoto={emp.hasPhoto}
          onStage={setPendingPhoto}
          size={88}
          ring={isNew ? undefined : overall}
        />
        <div className="min-w-0">
          <h2>{displayName}</h2>
          <p>{[orgv.designation, orgv.department, branchLabel].filter(Boolean).join(' · ') || '—'}</p>
          <div className="pills">
            <span>{isNew ? 'New employee' : emp.isActive ? '● Active' : '● Inactive'}</span>
            <span>{isNew ? 'Code generated on save from the employment type' : emp.employeeCode}</span>
            {!isNew && <span>Profile {overall}% complete</span>}
            {!isNew && dirtyCount > 0 && <span>{dirtyCount} unsaved section{dirtyCount > 1 ? 's' : ''}</span>}
          </div>
        </div>
      </section>

      <div className="ep-facts">
        <div><small>Branch</small><b>{branchLabel || '—'}</b></div>
        <div><small>Employment type</small><b>{values.employment?.employmentType || '—'}</b></div>
        <div><small>Joining date</small><b>{niceDate(values.employment?.dateOfJoining) || '—'}</b></div>
        <div><small>Reporting manager</small><b>{managerLabel || 'Not set'}</b></div>
      </div>

      <div className="ep-layout">
        <nav aria-label="Profile sections" className="ep-nav">
          {Object.entries(groupsByName).map(([group, items]) => (
            <React.Fragment key={group}>
              <p>{group}</p>
              {items.map((s) => {
                const pct = isNew ? null : percent(s);
                return (
                  <button
                    key={s.key}
                    type="button"
                    aria-current={s.key === current.key ? 'true' : undefined}
                    onClick={() => { setSection(s.key); setErrors([]); setNotice(''); }}
                  >
                    <span>{s.title}</span>
                    <em>
                      {sectionErrors[s.key]?.length ? (
                        <i className="dot bad" title="Has errors" />
                      ) : !isNew && isDirty(s.key) ? (
                        <i className="dot warn" title="Unsaved changes" />
                      ) : null}
                      {pct !== null && `${pct}%`}
                    </em>
                    {pct !== null && <span className="bar"><span style={{ width: `${pct}%` }} /></span>}
                  </button>
                );
              })}
            </React.Fragment>
          ))}
        </nav>

        <section className="ep-stack">
          <div className="ep-head">
            <div className="min-w-0">
              <h3>{current.title}</h3>
              <p>{current.description}</p>
            </div>
            <div className="ml-auto flex items-center gap-2">
              {current.hrOnly && <Pill tone="info">HR only</Pill>}
              {!isNew && !isDirty(current.key) && savedAt[current.key] && <Pill tone="ok">Saved {savedAt[current.key]}</Pill>}
              {cards.length > 1 && <button type="button" className="ep-link" onClick={toggleAll}>{allOpen ? 'Collapse all' : 'Expand all'}</button>}
            </div>
          </div>

          {!canEdit && <div className="ep-alert info">Read-only for your role. Contact HR to change this information.</div>}
          {notice && (
            <div className={`ep-alert ${errors.length || Object.keys(sectionErrors).length ? 'bad' : 'ok'}`}>
              {notice}
              {errors.length > 0 && (
                <ul className="mt-2 list-disc pl-5">
                  {errors.map((e, i) => <li key={i}>{e.message}</li>)}
                </ul>
              )}
            </div>
          )}

          {current.key === 'documents' && (
            isNew ? (
              <p className="ep-alert info">Save the employee first, then add documents and upload files from this section.</p>
            ) : (
              <div className="ep-panel"><EmployeeDocuments employeeId={empId} canEdit={canEdit} /></div>
            )
          )}
          {current.key === 'dependents' && !isNew && <div className="ep-panel"><EmployeeDependants employeeId={empId} canEdit={canEdit} /></div>}
            {current.key === 'access' && !isNew && (
              <div className="ep-panel">
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div className="min-w-0 flex-1">
                    <p className="text-sm font-semibold text-gray-900">Login</p>
                    <p className="mt-0.5 text-xs text-gray-500">Saving with Login enabled creates the login with a temporary password. You can also email the login details to the employee.</p>
                  </div>
                  {canEdit && (
                    <div className="flex shrink-0 flex-wrap gap-2">
                      <button type="button" onClick={() => createLogin(data.employee.id)} disabled={loginBusy} className="rounded-lg border border-gray-300 bg-white px-3 py-1.5 text-sm font-medium text-gray-700 hover:bg-gray-50 disabled:opacity-50">Create login</button>
                      <button type="button" onClick={sendLogin} disabled={loginBusy} className="rounded-lg ep-solid px-3 py-1.5 text-sm font-medium text-white shadow-sm disabled:opacity-50">Send login details by email</button>
                    </div>
                  )}
                </div>
                {loginNote && (
                  <div className={`mt-3 rounded-lg border px-3.5 py-2.5 text-sm ${loginNote.tone === 'ok' ? 'border-green-200 bg-green-50 text-green-800' : loginNote.tone === 'warn' ? 'border-red-200 bg-red-50 text-red-700' : 'border-blue-200 bg-blue-50 text-blue-800'}`}>
                    <p>{loginNote.text}</p>
                    {loginNote.password && (
                      <p className="mt-2 flex flex-wrap items-center gap-3">
                        <span>Temporary password:</span>
                        <code className="rounded bg-white px-2 py-1 font-mono text-[13px] text-gray-900">{loginNote.password}</code>
                        <button type="button" onClick={() => navigator.clipboard?.writeText(loginNote.password!).catch(() => undefined)} className="text-xs font-medium text-blue-700 hover:text-blue-900">Copy</button>
                      </p>
                    )}
                  </div>
                )}
              </div>
            )}
          {cards.map((c, i) => (
            <Card key={cardKey(c.title)} n={i + 1} title={c.title} tag={c.tag} open={isOpen(c, i)} onToggle={() => setOpenCards((prev) => ({ ...prev, [cardKey(c.title)]: !isOpen(c, i) }))}>
              {c.body}
            </Card>
          ))}

          {isNew && (
            <div className="ep-save new">
              <span>Fill in the sections you need, then create the employee. Sections with required fields are checked together.</span>
              <div className="ml-auto flex gap-2">
                <button type="button" className="ep-btn" onClick={() => router.push('/employees')}>Cancel</button>
                <button type="button" className="ep-btn pri" onClick={createAll} disabled={creating}>{creating ? 'Creating…' : 'Create employee'}</button>
              </div>
            </div>
          )}
          {canEdit && !isNew && current.key !== 'documents' && current.key !== 'dependents' && (
            <div className={`ep-save${isDirty(current.key) ? ' dirty' : ''}`}>
              <span>{isDirty(current.key) ? 'You have changes in this section. Save to keep them.' : 'No unsaved changes'}</span>
              <div className="ml-auto flex gap-2">
                <button type="button" className="ep-btn" onClick={cancel}>Cancel</button>
                <button type="button" className="ep-btn pri" onClick={save} disabled={!isDirty(current.key) || saving}>{saving ? 'Saving…' : `Save ${current.title.toLowerCase()}`}</button>
              </div>
            </div>
          )}
        </section>
      </div>
    </div>
  );
}
