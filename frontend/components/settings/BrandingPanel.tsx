import React, { useEffect, useRef, useState } from 'react';
import { useAuth } from '../../lib/auth';
import { useBranding } from '../../lib/branding';
import {
  BrandingItem,
  brandingFaviconUrl,
  brandingLogoUrl,
  getBranding,
  getSystemConfigurations,
  updateSystemConfiguration,
  updateBranding,
  uploadBrandingFavicon,
  uploadBrandingLogo,
} from '../../lib/api';
import Select from '../Select';

/** Ready-made colour sets. Choosing one only fills the three colour fields; Save applies it. */
const PALETTES = [
  { name: 'Mauve', primaryColor: '#703d57', secondaryColor: '#402a2c', accentColor: '#d9b8c4' },
  { name: 'Dark teal', primaryColor: '#104547', secondaryColor: '#4b5358', accentColor: '#af929d' },
  { name: 'Coast', primaryColor: '#188fa7', secondaryColor: '#12687a', accentColor: '#e2dbbe' },
  { name: 'Teal', primaryColor: '#0d9488', secondaryColor: '#0f766e', accentColor: '#f59e0b' },
  { name: 'Deep teal', primaryColor: '#0f766e', secondaryColor: '#0891b2', accentColor: '#f59e0b' },
  { name: 'Ocean', primaryColor: '#1d4ed8', secondaryColor: '#0ea5e9', accentColor: '#f97316' },
  { name: 'Emerald', primaryColor: '#047857', secondaryColor: '#10b981', accentColor: '#f59e0b' },
  { name: 'Plum', primaryColor: '#86198f', secondaryColor: '#c026d3', accentColor: '#f59e0b' },
  { name: 'Slate', primaryColor: '#1e293b', secondaryColor: '#475569', accentColor: '#f97316' },
  { name: 'Indigo', primaryColor: '#4f46e5', secondaryColor: '#7c3aed', accentColor: '#f97316' },
];

export default function BrandingPanel() {
  const { isAuthenticated, user } = useAuth();
  const { reload: reloadBranding } = useBranding();
  const [branding, setBranding] = useState<BrandingItem | null>(null);
  const [form, setForm] = useState({ appName: '', primaryColor: '#2563eb', secondaryColor: '#1e40af', accentColor: '#f97316', loginBrandingText: '', footerText: '' });
  // Time format and number format are company-wide display settings kept in the system configuration table.
  const [formats, setFormats] = useState<{ time: { id: number; value: string } | null; number: { id: number; value: string } | null }>({ time: null, number: null });
  const [savedFormats, setSavedFormats] = useState({ time: '', number: '' });
  const [message, setMessage] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const logoInput = useRef<HTMLInputElement>(null);
  const faviconInput = useRef<HTMLInputElement>(null);

  const isSystemAdmin = user?.userTypeId === 3;

  const load = async () => {
    setLoading(true);
    try {
      const [res, cfg] = await Promise.all([getBranding(), getSystemConfigurations()]);
      const time = cfg.data.find((i) => i.name === 'Default Time Format');
      const number = cfg.data.find((i) => i.name === 'Number Format');
      setFormats({ time: time ? { id: time.id, value: time.value ?? '24' } : null, number: number ? { id: number.id, value: number.value ?? '' } : null });
      setSavedFormats({ time: time?.value ?? '24', number: number?.value ?? '' });
      setBranding(res.data);
      setForm({
        appName: res.data.appName,
        primaryColor: res.data.primaryColor || '#2563eb',
        secondaryColor: res.data.secondaryColor || '#1e40af',
        accentColor: res.data.accentColor || '#f97316',
        loginBrandingText: res.data.loginBrandingText || '',
        footerText: res.data.footerText || '',
      });
    } catch (err: any) {
      setError(err.message || 'Failed to load branding');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    if (isAuthenticated && isSystemAdmin) load();
    else if (isAuthenticated) setLoading(false);
  }, [isAuthenticated, isSystemAdmin]);

  const save = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    setMessage('');
    setSaving(true);
    try {
      const res = await updateBranding(form);
      if (formats.time && formats.time.value !== savedFormats.time) await updateSystemConfiguration(formats.time.id, { value: formats.time.value });
      if (formats.number && formats.number.value.trim() !== savedFormats.number) await updateSystemConfiguration(formats.number.id, { value: formats.number.value.trim() });
      setSavedFormats({ time: formats.time?.value ?? '', number: formats.number?.value.trim() ?? '' });
      setBranding(res.data);
      reloadBranding();
    } catch (err: any) {
      setError(err.message || 'Could not update branding');
    } finally {
      setSaving(false);
    }
  };

  const uploadLogo = async (file: File) => {
    setError('');
    setMessage('');
    try {
      const res = await uploadBrandingLogo(file);
      setBranding(res.data);
      reloadBranding();
    } catch (err: any) {
      setError(err.message || 'Could not upload logo');
    }
  };

  const uploadFavicon = async (file: File) => {
    setError('');
    setMessage('');
    try {
      const res = await uploadBrandingFavicon(file);
      setBranding(res.data);
      reloadBranding();
    } catch (err: any) {
      setError(err.message || 'Could not upload favicon');
    }
  };

  if (!isAuthenticated) return null;
  if (!isSystemAdmin) {
    return (
      <div className="rounded-xl border border-gray-200 bg-white p-6 text-sm text-gray-700 shadow-sm">
        Only System Admin can manage application branding.
      </div>
    );
  }
  if (loading) return <p className="text-sm text-gray-500">Loading…</p>;

  const inputClass = 'w-full rounded-lg border border-gray-300 bg-white px-3 py-2 text-sm text-gray-900 shadow-sm focus:border-blue-500 focus:outline-none focus:ring-2 focus:ring-blue-500/30';
  const colorInputClass = 'h-10 w-16 cursor-pointer rounded border border-gray-300';

  return (
    <div className="space-y-6">
      <div>
        <h2 className="text-xl font-semibold text-gray-900">Application branding</h2>
        <p className="mt-1 text-sm text-gray-500">Only System Admin can change this.</p>
      </div>

      {message && <div className="rounded-lg bg-green-50 px-4 py-3 text-sm text-green-800">{message}</div>}
      {error && <div className="rounded-lg border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700">{error}</div>}

      <section className="rounded-xl border border-gray-200 bg-white p-5 shadow-sm">
        <h3 className="mb-4 text-sm font-semibold text-gray-900">Logo &amp; favicon</h3>
        <div className="flex flex-wrap items-center gap-8">
          <div className="flex items-center gap-4">
            {branding?.logoFileId ? (
              // eslint-disable-next-line @next/next/no-img-element
              <img src={brandingLogoUrl()} alt="Logo" className="h-12 w-auto rounded border border-gray-200 bg-gray-50 p-1" />
            ) : (
              <div className="flex h-12 w-24 items-center justify-center rounded border border-dashed border-gray-300 text-xs text-gray-400">No logo</div>
            )}
            <div>
              <input ref={logoInput} type="file" accept=".png,.jpg,.jpeg,.svg" className="hidden" onChange={(e) => e.target.files?.[0] && uploadLogo(e.target.files[0])} />
              <button type="button" onClick={() => logoInput.current?.click()} className="rounded-lg border border-gray-300 bg-white px-3 py-1.5 text-sm font-medium text-gray-700 hover:bg-gray-50">
                Upload logo
              </button>
            </div>
          </div>
          <div className="flex items-center gap-4">
            {branding?.faviconFileId ? (
              // eslint-disable-next-line @next/next/no-img-element
              <img src={brandingFaviconUrl()} alt="Favicon" className="h-8 w-8 rounded border border-gray-200 bg-gray-50 p-1" />
            ) : (
              <div className="flex h-8 w-8 items-center justify-center rounded border border-dashed border-gray-300 text-[10px] text-gray-400">None</div>
            )}
            <div>
              <input ref={faviconInput} type="file" accept=".png,.ico" className="hidden" onChange={(e) => e.target.files?.[0] && uploadFavicon(e.target.files[0])} />
              <button type="button" onClick={() => faviconInput.current?.click()} className="rounded-lg border border-gray-300 bg-white px-3 py-1.5 text-sm font-medium text-gray-700 hover:bg-gray-50">
                Upload favicon
              </button>
            </div>
          </div>
        </div>
      </section>

      <form onSubmit={save} className="space-y-4 rounded-xl border border-gray-200 bg-white p-5 shadow-sm">
        <h3 className="text-sm font-semibold text-gray-900">Appearance</h3>
        <label className="block text-sm font-medium text-gray-700">
          Application name
          <input className={inputClass} value={form.appName} onChange={(e) => setForm((f) => ({ ...f, appName: e.target.value }))} />
        </label>
        <fieldset>
          <legend className="text-sm font-medium text-gray-700">Colour palettes</legend>
          <p className="mt-0.5 text-xs text-gray-500">Pick one to fill the colours below, then Save.</p>
          <div className="mt-2 grid grid-cols-2 gap-2 sm:grid-cols-3 lg:grid-cols-5">
            {PALETTES.map(({ name, ...colors }) => {
              const selected = (Object.keys(colors) as (keyof typeof colors)[]).every((k) => form[k].toLowerCase() === colors[k]);
              return (
                <button
                  key={name}
                  type="button"
                  aria-pressed={selected}
                  onClick={() => setForm((f) => ({ ...f, ...colors }))}
                  className={`rounded-xl border p-2 text-left transition hover:-translate-y-0.5 hover:shadow-md motion-reduce:hover:translate-y-0 ${selected ? 'border-gray-900 ring-1 ring-gray-900' : 'border-gray-200'}`}
                >
                  <span className="flex h-7 overflow-hidden rounded-lg" aria-hidden="true">
                    <span className="flex-[2]" style={{ background: colors.primaryColor }} />
                    <span className="flex-1" style={{ background: colors.secondaryColor }} />
                    <span className="flex-1" style={{ background: colors.accentColor }} />
                  </span>
                  <span className="mt-1.5 block text-xs font-medium text-gray-700">{name}</span>
                </button>
              );
            })}
          </div>
        </fieldset>
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
          <label className="block text-sm font-medium text-gray-700">
            Primary color
            <div className="mt-1 flex items-center gap-2">
              <input type="color" className={colorInputClass} value={form.primaryColor} onChange={(e) => setForm((f) => ({ ...f, primaryColor: e.target.value }))} />
              <span className="text-sm text-gray-500">{form.primaryColor}</span>
            </div>
          </label>
          <label className="block text-sm font-medium text-gray-700">
            Secondary color
            <div className="mt-1 flex items-center gap-2">
              <input type="color" className={colorInputClass} value={form.secondaryColor} onChange={(e) => setForm((f) => ({ ...f, secondaryColor: e.target.value }))} />
              <span className="text-sm text-gray-500">{form.secondaryColor}</span>
            </div>
          </label>
          <label className="block text-sm font-medium text-gray-700">
            Accent color
            <div className="mt-1 flex items-center gap-2">
              <input type="color" className={colorInputClass} value={form.accentColor} onChange={(e) => setForm((f) => ({ ...f, accentColor: e.target.value }))} />
              <span className="text-sm text-gray-500">{form.accentColor}</span>
            </div>
          </label>
        </div>
        <label className="block text-sm font-medium text-gray-700">
          Login page branding text
          <input className={inputClass} value={form.loginBrandingText} onChange={(e) => setForm((f) => ({ ...f, loginBrandingText: e.target.value }))} />
        </label>
        <label className="block text-sm font-medium text-gray-700">
          Footer text
          <input className={inputClass} value={form.footerText} onChange={(e) => setForm((f) => ({ ...f, footerText: e.target.value }))} />
        </label>
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
          {formats.time && (
            <label className="block text-sm font-medium text-gray-700">
              Time format
              <Select className={inputClass} value={formats.time.value} onChange={(e) => setFormats((f) => (f.time ? { ...f, time: { ...f.time, value: e.target.value } } : f))}>
                <option value="12">12-hour (3:30 PM)</option>
                <option value="24">24-hour (15:30)</option>
              </Select>
            </label>
          )}
          {formats.number && (
            <label className="block text-sm font-medium text-gray-700">
              Number format
              <input className={inputClass} value={formats.number.value} placeholder="1,234.56" onChange={(e) => setFormats((f) => (f.number ? { ...f, number: { ...f.number, value: e.target.value } } : f))} />
            </label>
          )}
        </div>
        <div className="flex justify-end">
          <button type="submit" disabled={saving} className="rounded-lg bg-blue-600 px-4 py-2 text-sm font-medium text-white hover:bg-blue-700 disabled:opacity-50">
            {saving ? 'Saving…' : 'Save'}
          </button>
        </div>
      </form>
    </div>
  );
}
