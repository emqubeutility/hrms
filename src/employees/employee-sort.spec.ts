import { SortRow, sortEmployeeIds } from './employee-sort';

const row = (id: number, over: Partial<SortRow>): SortRow => ({
  id, name: '', employeeCode: '', designation: '', email: '', branch: '', site: '', shift: '', department: '', employmentType: '', dateOfJoining: '', status: '', ...over,
});

describe('sortEmployeeIds', () => {
  const rows = [row(1, { name: 'Binu', site: 'Warehouse 2', employeeCode: 'EA-10' }), row(2, { name: 'Abdul', employeeCode: 'EA-9' }), row(3, { name: 'Ekta', site: 'main site', employeeCode: 'EA-100' })];

  it('ignores case and keeps empty values last in both directions', () => {
    expect(sortEmployeeIds(rows, 'site', 'asc')).toEqual([3, 1, 2]);
    expect(sortEmployeeIds(rows, 'site', 'desc')).toEqual([1, 3, 2]);
  });

  it('reads numbers inside codes as numbers', () => {
    expect(sortEmployeeIds(rows, 'employeeCode', 'asc')).toEqual([2, 1, 3]);
  });

  it('breaks ties by name', () => {
    expect(sortEmployeeIds(rows, 'status', 'desc')).toEqual([2, 1, 3]);
  });
});
