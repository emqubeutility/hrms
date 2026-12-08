/** Columns the employee list can be sorted by. */
export const EMPLOYEE_SORT_KEYS = ['name', 'employeeCode', 'designation', 'email', 'branch', 'site', 'shift', 'department', 'employmentType', 'dateOfJoining', 'status'] as const;
export type EmployeeSortKey = (typeof EMPLOYEE_SORT_KEYS)[number];

export type SortRow = { id: number } & Record<EmployeeSortKey, string>;

const collator = new Intl.Collator('en', { numeric: true, sensitivity: 'base' });

/**
 * Ids in display order. Empty values go last in both directions; ties are broken by name, then id,
 * so paging is stable.
 */
export function sortEmployeeIds(rows: SortRow[], key: EmployeeSortKey, order: 'asc' | 'desc'): number[] {
  const dir = order === 'desc' ? -1 : 1;
  return [...rows]
    .sort(
      (a, b) =>
        Number(!a[key]) - Number(!b[key]) ||
        collator.compare(a[key], b[key]) * dir ||
        collator.compare(a.name, b.name) ||
        a.id - b.id,
    )
    .map((r) => r.id);
}
