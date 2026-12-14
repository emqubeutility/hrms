/*
  Floating-label fields. Design: ui-mockups/hrms-fields-modals-v1.html. Used by the employee profile page.

  Floating label adapted from Uiverse.io by alexruix - https://uiverse.io/alexruix/slippery-snail-18
  MIT License, Copyright (c) alexruix (Alex Ruiz)
*/
import React, { useId, useState } from 'react';
import DateInput, { DateInputProps } from './DateInput';
import Select from './Select';
import styles from './Field.module.css';

interface Common {
  label: string;
  /** Small text under the field. */
  hint?: string;
  /** Shown instead of the hint, in red. */
  error?: string;
  required?: boolean;
  disabled?: boolean;
  /** Extra classes for the outer box (width, grid span). */
  className?: string;
}

/** The box, label and message shared by every field. The label rests inside an empty, unfocused field. */
function Frame({ id, label, hint, error, required, disabled, className, filled, children }: Common & { id: string; filled: boolean; children: React.ReactNode }) {
  const [focused, setFocused] = useState(false);
  const state = [styles.field, filled || focused ? styles.up : '', error ? styles.bad : '', disabled ? styles.off : '', className ?? ''];
  return (
    <div className={state.filter(Boolean).join(' ')} onFocus={() => setFocused(true)} onBlur={() => setFocused(false)}>
      <div className={styles.box}>
        <label id={`${id}-label`} htmlFor={id} className={styles.label}>
          {label}
          {required && <span className={styles.required}> *</span>}
        </label>
        {children}
      </div>
      {(error || hint) && <small id={`${id}-note`} className={styles.note}>{error || hint}</small>}
    </div>
  );
}

type InputProps = Omit<React.InputHTMLAttributes<HTMLInputElement>, 'value' | 'onChange' | 'className' | 'prefix'>;

/** Text, email, number, password, phone and time. `prefix` and `suffix` sit inside the box (AED, +971, minutes). */
export function TextField({ label, hint, error, className, value, onChange, prefix, suffix, id, type = 'text', ...input }: Common & InputProps & { value: string; onChange: (value: string) => void; prefix?: React.ReactNode; suffix?: React.ReactNode }) {
  const auto = useId();
  const key = id ?? auto;
  // A prefix, suffix or time control is always visible, so the label cannot rest over it.
  const filled = value !== '' || !!prefix || !!suffix || type === 'time';
  return (
    <Frame id={key} label={label} hint={hint} error={error} required={input.required} disabled={input.disabled} className={className} filled={filled}>
      <div className={styles.control}>
        {prefix && <span className={styles.addon}>{prefix}</span>}
        <input {...input} id={key} type={type} value={value} onChange={(e) => onChange(e.target.value)} aria-invalid={!!error} aria-describedby={error || hint ? `${key}-note` : undefined} />
        {suffix && <span className={styles.addon}>{suffix}</span>}
      </div>
    </Frame>
  );
}

type AreaProps = Omit<React.TextareaHTMLAttributes<HTMLTextAreaElement>, 'value' | 'onChange' | 'className'>;

export function TextAreaField({ label, hint, error, className, value, onChange, id, rows = 3, ...area }: Common & AreaProps & { value: string; onChange: (value: string) => void }) {
  const auto = useId();
  const key = id ?? auto;
  return (
    <Frame id={key} label={label} hint={hint} error={error} required={area.required} disabled={area.disabled} className={className} filled={value !== ''}>
      <textarea {...area} id={key} rows={rows} value={value} onChange={(e) => onChange(e.target.value)} className={styles.control} aria-invalid={!!error} aria-describedby={error || hint ? `${key}-note` : undefined} />
    </Frame>
  );
}

/** Choose one, using components/Select. Pass <option> children. */
export function SelectField({ value, onChange, children, ...common }: Common & { value: string; onChange: (value: string) => void; children: React.ReactNode }) {
  const id = useId();
  return (
    <Frame id={id} {...common} className={`${value === '' ? styles.blank : ''} ${common.className ?? ''}`} filled={value !== ''}>
      <Select id={id} aria-label={common.label} value={value} onChange={(e) => onChange(e.target.value)} disabled={common.disabled} required={common.required} className={styles.control}>
        {children}
      </Select>
    </Frame>
  );
}

/** A date, using components/DateInput (@pglejzer/datepicker-ui). The value is YYYY-MM-DD or ''. */
export function DateField({ label, hint, error, className, value, ...date }: Common & Pick<DateInputProps, 'value' | 'onChange' | 'min' | 'max'>) {
  const id = useId();
  return (
    <Frame id={id} label={label} hint={hint} error={error} required={date.required} disabled={date.disabled} className={className} filled={value !== ''}>
      <DateInput {...date} id={id} value={value} className={styles.control} />
    </Frame>
  );
}
