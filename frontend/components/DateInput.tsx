import { useEffect, useRef } from 'react';
import DatepickerUI, { type DatepickerOptions } from '@pglejzer/datepicker-ui';

/** Dates are passed around as YYYY-MM-DD, the same string a native date input used. '' means no date. */
export interface DateInputProps {
  value: string;
  onChange: (value: string) => void;
  /** YYYY-MM-DD. Dates before this cannot be picked. */
  min?: string;
  /** YYYY-MM-DD. Dates after this cannot be picked. */
  max?: string;
  className?: string;
  disabled?: boolean;
  required?: boolean;
  id?: string;
  title?: string;
  placeholder?: string;
  'aria-label'?: string;
}

function limits(min?: string, max?: string) {
  return { minDate: min || undefined, maxDate: max || undefined };
}

/**
 * A date field built on @pglejzer/datepicker-ui. Use it wherever a form takes a date.
 * The value is a YYYY-MM-DD string, or '' when empty, so existing form state does not change shape.
 */
export default function DateInput({ value, onChange, min, max, className, disabled, required, id, title, placeholder, 'aria-label': ariaLabel }: DateInputProps) {
  const inputRef = useRef<HTMLInputElement>(null);
  const pickerRef = useRef<DatepickerUI | null>(null);
  const onChangeRef = useRef(onChange);

  useEffect(() => {
    onChangeRef.current = onChange;
  }, [onChange]);

  // One picker per input, created after mount (the library needs the DOM and does nothing on the server).
  useEffect(() => {
    const el = inputRef.current;
    if (!el) return;
    const options: DatepickerOptions = {
      calendar: { locale: 'en-GB', ...limits(min, max) },
      behavior: { closeOnSelect: true },
      callbacks: {
        // Fires when a day is picked (closeOnSelect) or the value is cleared. An empty value means no date.
        onConfirm: ({ value: picked }) => onChangeRef.current((picked as { value?: string } | null)?.value ?? ''),
      },
    };
    const picker = new DatepickerUI(el, options);
    picker.create();
    pickerRef.current = picker;
    return () => {
      picker.destroy();
      pickerRef.current = null;
    };
    // Created once per mounted input; limits and value are kept in step by the effects below.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // Show the value the parent holds (set, changed or reset from outside).
  useEffect(() => {
    const picker = pickerRef.current;
    if (!picker) return;
    const current = (picker.getValue() as { value?: string } | null)?.value ?? '';
    if (current === (value || '')) return;
    if (value) picker.setValue(value);
    else picker.setValue(null);
  }, [value]);

  // Keep the picker's allowed range in step with min and max.
  useEffect(() => {
    pickerRef.current?.setOptions({ calendar: limits(min, max) });
  }, [min, max]);

  return (
    <input
      ref={inputRef}
      id={id}
      type="text"
      autoComplete="off"
      placeholder={placeholder ?? 'dd/mm/yyyy'}
      className={className}
      disabled={disabled}
      required={required}
      title={title}
      aria-label={ariaLabel}
    />
  );
}
