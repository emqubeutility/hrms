import { request } from './api';

export interface HighlightRecord {
  id: number;
  kind: 'CAREER' | 'AWARD' | 'KUDOS' | 'GOAL' | 'TRAINING' | 'ASSET';
  title: string;
  detail: string | null;
  tag: string | null;
  date: string | null;
  current: number | null;
  target: number | null;
}
export interface Colleague {
  id: number;
  name: string;
  designation: string | null;
  email: string | null;
}
export interface Highlights {
  records: HighlightRecord[];
  manager: Colleague | null;
  team: Colleague[];
  shift: { name: string; start: string; end: string } | null;
  /** 0 = Sunday … 6 = Saturday. */
  weeklyOffDays: number[];
  leave: { name: string; left: number; granted: number }[];
  /** Dependant id → relation. */
  relations: Record<string, string | null>;
}

export const getHighlights = (employeeId: number) => request<Highlights>(`/employees/${employeeId}/highlights`);
