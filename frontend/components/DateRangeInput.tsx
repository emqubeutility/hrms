import { useEffect, useRef } from 'react';
import DatepickerUI from '@pglejzer/datepicker-ui';

/**
 * An always-open calendar for picking a first and last day (@pglejzer/datepicker-ui range mode).
 * Dates are YYYY-MM-DD. After the first click both ends are that day, so one day off needs only one click.
 * It starts from `from` and `to` when mounted; later changes come from the calendar itself.
 */
export default function DateRangeInput({ from, to, onChange }: { from: string; to: string; onChange: (from: string, to: string) => void }) {
  const input = useRef<HTMLInputElement>(null);
  const box = useRef<HTMLDivElement>(null);
  const onChangeRef = useRef(onChange);
  const first = useRef({ start: from, end: to });

  useEffect(() => {
    onChangeRef.current = onChange;
  }, [onChange]);

  useEffect(() => {
    if (!input.current || !box.current) return;
    const day = (d: unknown) => (d as { value?: string } | null)?.value ?? '';
    const picker = new DatepickerUI(input.current, {
      calendar: { mode: 'range', locale: 'en-GB', defaultValue: first.current },
      ui: { layout: 'docked', colorScheme: 'light', inline: { enabled: true, container: box.current, headline: false } },
      callbacks: {
        onRangeStart: ({ value }) => { if (day(value)) onChangeRef.current(day(value), day(value)); },
        onRangeEnd: ({ start, end }) => { if (day(start) && day(end)) onChangeRef.current(day(start), day(end)); },
      },
    });
    picker.create();
    return () => picker.destroy();
  }, []);

  return (
    <>
      <input ref={input} hidden readOnly aria-hidden="true" />
      <div ref={box} className="range-cal" />
    </>
  );
}
