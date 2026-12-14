import React, { useEffect, useState } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../lib/auth';
import { DevLoginOption, forgotPassword, getDevLogins } from '../lib/api';
import { brandLogoSrc, useBranding } from '../lib/branding';
import Modal from '../components/Modal';

const EyeIcon = ({ className }: { className?: string }) => (
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className={className} aria-hidden="true">
    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
    <circle cx="12" cy="12" r="3" />
  </svg>
);

const EyeOffIcon = ({ className }: { className?: string }) => (
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className={className} aria-hidden="true">
    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24" />
    <line x1="1" y1="1" x2="23" y2="23" />
  </svg>
);

const inputClass = 'lg-input';

export default function LoginPage() {
  const { branding } = useBranding();
  const router = useRouter();
  const { login, loginAsDev, isAuthenticated } = useAuth();
  // Development only: users marked "Dev login". Empty (and nothing is shown) when the server does not allow it.
  const [devUsers, setDevUsers] = useState<DevLoginOption[]>([]);
  const [devBusy, setDevBusy] = useState('');
  const [devError, setDevError] = useState('');
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  // Dev convenience only: default the password field unmasked in development so you can
  // see what you typed without clicking the eye icon every time. Never on in production.
  const [showPassword, setShowPassword] = useState(false);
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  const [showForgot, setShowForgot] = useState(false);
  const [resetEmail, setResetEmail] = useState('');
  const [resetLoading, setResetLoading] = useState(false);
  const [resetMessage, setResetMessage] = useState('');
  const [resetOk, setResetOk] = useState(false);

  useEffect(() => {
    if (isAuthenticated) return;
    let cancelled = false;
    const loadDevUsers = () => {
      getDevLogins()
        .then((res) => {
          if (!cancelled) setDevUsers(res.data ?? []);
        })
        .catch(() => {
          if (!cancelled) setDevUsers([]);
        });
    };
    loadDevUsers();
    // Refresh when the user comes back to this tab, so a user ticked as "Dev login"
    // on the Users page shows up here without reloading.
    window.addEventListener('focus', loadDevUsers);
    return () => {
      cancelled = true;
      window.removeEventListener('focus', loadDevUsers);
    };
  }, [isAuthenticated]);

  if (isAuthenticated) {
    router.replace('/');
    return null;
  }

  const signInAs = async (name: string) => {
    setDevBusy(name);
    setDevError('');
    try {
      const mustChangePassword = await loginAsDev(name);
      router.replace(mustChangePassword ? '/change-password' : '/');
    } catch (err: any) {
      setDevError(err.message || 'Could not sign in');
      setDevBusy('');
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');
    setLoading(true);
    try {
      const mustChangePassword = await login(username, password);
      router.replace(mustChangePassword ? '/change-password' : '/');
    } catch (err: any) {
      setError(err.message || 'Login failed');
    } finally {
      setLoading(false);
    }
  };

  const handleForgot = async (e: React.FormEvent) => {
    e.preventDefault();
    setResetMessage('');
    setResetLoading(true);
    try {
      await forgotPassword(resetEmail);
      setResetOk(true);
      setResetMessage('If that email exists, a reset link has been sent.');
      setResetEmail('');
    } catch (err: any) {
      setResetOk(false);
      setResetMessage(err.message || 'Unable to send reset link');
    } finally {
      setResetLoading(false);
    }
  };

  return (
    <div className="ph lg">
      <aside className="lg-brand">
        {branding.hasLogo ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img src={brandLogoSrc(branding)} alt={branding.appName} className="lg-logo img" />
        ) : (
          <div className="lg-logo">{branding.appName.charAt(0).toUpperCase()}</div>
        )}
        <h2>{branding.loginBrandingText || 'Your people, leave and attendance in one place.'}</h2>
        <p>Authorised users only. Activity is logged.</p>
      </aside>

      <div className="lg-side">
        <div className="lg-box">
          <div>
            <h1>Sign in</h1>
            <p className="lg-mute">Use your {branding.appName} username.</p>
          </div>
          {error && (
            <div role="alert" className="rounded-lg border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700">
              {error}
            </div>
          )}

          <form onSubmit={handleSubmit}>
            <div className="lg-field">
              <input id="username" type="text" autoComplete="username" value={username} onChange={(e) => setUsername(e.target.value)} required className={inputClass} placeholder=" " />
              <label htmlFor="username">Username</label>
            </div>
            <div className="lg-field">
              <input id="password" type={showPassword ? 'text' : 'password'} autoComplete="current-password" value={password} onChange={(e) => setPassword(e.target.value)} required className={`${inputClass} pr-11`} placeholder=" " />
              <label htmlFor="password">Password</label>
              <button type="button" onClick={() => setShowPassword((v) => !v)} className="lg-eye" aria-label={showPassword ? 'Hide password' : 'Show password'}>
                {showPassword ? <EyeOffIcon className="h-5 w-5" /> : <EyeIcon className="h-5 w-5" />}
              </button>
            </div>
            <button type="button" className="lg-link" onClick={() => { setShowForgot(true); setResetMessage(''); setResetOk(false); }}>
              Forgot password?
            </button>
            <button type="submit" disabled={loading} className="lg-submit">{loading ? 'Signing in…' : 'Sign in'}</button>
          </form>

          {devUsers.length > 0 && (
            <details className="lg-dev">
              <summary>Development sign-in (no password)</summary>
              {devError && <p role="alert" className="mt-2 text-xs text-red-700">{devError}</p>}
              <div>
                {devUsers.map((d) => (
                  <button key={d.username} type="button" onClick={() => signInAs(d.username)} disabled={!!devBusy}>
                    <b>{devBusy === d.username ? 'Signing in…' : d.role}</b>
                    <small>{d.name || d.username} ({d.username})</small>
                  </button>
                ))}
              </div>
            </details>
          )}
        </div>
      </div>

      {showForgot && (
        <Modal title="Reset your password" size="sm" busy={resetLoading} onClose={() => setShowForgot(false)}>
        <p className="text-sm text-gray-500">Enter your email and we will send a reset link if the account exists.</p>

        {resetMessage && (
          <div
            className={`mt-4 rounded-lg border px-3 py-2.5 text-sm ${resetOk ? 'border-green-200 bg-green-50 text-green-700' : 'border-red-200 bg-red-50 text-red-700'}`}
          >
            {resetMessage}
          </div>
        )}

        <form onSubmit={handleForgot} className="mt-4 space-y-4">
          <div>
            <label htmlFor="reset-email" className="mb-1.5 block text-sm font-medium text-gray-700">
              Email
            </label>
            <input
              id="reset-email"
              type="email"
              required
              value={resetEmail}
              onChange={(e) => setResetEmail(e.target.value)}
              placeholder="you@company.com"
              className={inputClass}
            />
          </div>
          <div className="flex justify-end gap-2">
            <button
              type="button"
              onClick={() => setShowForgot(false)}
              className="rounded-lg border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 shadow-sm hover:bg-gray-50"
            >
              Cancel
            </button>
            <button
              type="submit"
              disabled={resetLoading}
              className="rounded-lg bg-blue-600 px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-blue-700 disabled:opacity-60"
            >
              {resetLoading ? 'Sending…' : 'Send reset link'}
            </button>
          </div>
        </form>
        </Modal>
      )}
    </div>
  );
}
