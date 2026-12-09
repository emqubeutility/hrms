# Attendance and Leave: Test Plan (India and Dubai)

**Scope:** the attendance and leave pages and rules, tested as System Admin, HR Admin, Manager and Employee, for India (IN) and Dubai / UAE (AE).

**Basis:** written from the code in `src/attendance/`, `src/leave/` and `frontend/pages/attendance/`, `frontend/pages/leave/`. Each expected result says where it comes from. Every expected result must still be confirmed in the running app. Results that depend on a code reading that has not been run yet are marked **(confirm)**.

**Setup:** not repeated here. Use `planning/INDIA_DUBAI_TEST_GUIDE.md` for the database, API, demo accounts and India gaps (section 7). Section 2 below lists only the settings this test run depends on.

---

## 0. How to run this plan

1. Complete the setup in the guide (sections 1 to 4), then section 7 for India. **India has no leave types, leave policy or holidays until section 7 is done. Every India leave case (LV, DC, AP, CA, CO for IN) is BLOCKED until then.**
2. Do the setup in section 2 of this plan before the scenarios.
3. Record each case as **PASS**, **FAIL** (attach the screen or API response) or **BLOCKED** (say why).
4. Dates. Some cases need today, yesterday or tomorrow in the employee's own timezone. Write the actual dates in the result sheet. Use these placeholders:
   - `{TODAY}`, `{YESTERDAY}`, `{TOMORROW}`: the current date in the employee's timezone.
   - `{WEEKDAY}`: a normal Monday to Friday.
   - `{WEEKOFF}`: a Saturday or Sunday for India, and the Friday or Saturday roster off day for Dubai (check the roster; do not assume).
   - `{HOLIDAY}`: a date you add as a holiday for the country under test.
5. Do not change the baseline policies used by real data. Create the test policies in section 2.
6. Keep a result sheet with: case ID, role, account, country, date, result, observed value, screenshot or API response.

---

## 1. Roles and accounts

Accounts and passwords are in `planning/INDIA_DUBAI_TEST_GUIDE.md` sections 2 and 4. The table below shows what each account is for in this plan.

| Role | Account | Country | Branch | Reports to | Used for |
|---|---|---|---|---|---|
| System Admin | `admin` | all | all | | Policies, leave types, leave settings, holidays |
| HR Admin | `priya.hr` | IN | Pune HQ | | HR edits, processing runs, HR leave confirmation, comp-off sync |
| HR Admin | `omar.hr` | AE | Dubai Office | | Same, for Dubai |
| Manager | `rahul.mgr` | IN | Pune HQ | | Team approvals and edits for IN |
| Manager | `fatima.mgr` | AE | Dubai Office | | Team approvals and edits for AE |
| Employee | `anita.emp` | IN | Pune HQ | rahul.mgr | Self-marking, regularization, leave, comp off (IN) |
| Employee | `vikram.emp` | IN | Pune HQ | rahul.mgr | Second IN employee: policy scope and team-size checks |
| Employee | `khalid.emp` | AE | Dubai Office | fatima.mgr | Self-marking, leave, comp off (AE) |
| Employee | `layla.emp` | AE | Abu Dhabi | fatima.mgr | Second AE employee; branch-level policy and timezone check |
| Employee | `yusuf.emp` | AE | Dubai Office | fatima.mgr | Intern (Executive intern): leave type restrictions if any |

**Cross-team accounts** (for permission cases): `rahul.mgr` must not be able to act on Dubai employees, and `fatima.mgr` must not be able to act on Pune employees. Use `james.mgr` (US) as a third manager when a case needs a manager with no link to either team.

### 1.1 Who may do what (summary, from code)

| Action | Employee (own) | Manager (direct reports) | HR Admin (branch) | System Admin |
|---|---|---|---|---|
| Mark own IN / OUT | yes | yes | yes, if linked to an employee | yes, if linked |
| Edit a day (`PUT /attendance/records/:employeeId/:date`) | no | yes, not approved days (if policy says so), statuses PRESENT / ABSENT / NOT_FOUND_PRESENT only | yes, any day, any status | yes (HR types) |
| Add a day with no record | no | no | yes | yes |
| Request a correction | yes | | | |
| Decide a correction | no | yes | yes | yes |
| Run attendance processing | no | no | yes | yes |
| Attendance policies, statuses, Ramadan | no | no | no | yes only |
| Apply for leave | yes | yes | yes | |
| Approve leave (step 1) | no | yes, direct reports | yes | yes |
| Confirm leave (step 2) | no | no | yes | yes |
| Cancel leave | own, not started (started: HR only) | no | yes | yes |
| Adjust balances, accrual, comp-off sync | no | no | yes (adjust, sync) | yes (leave config) |
| Leave types and leave settings | no | no | no | yes only |

Source: `attendance.controller.ts`, `attendance-config` (`@Roles(SystemAdmin)`), `leave.controller.ts` (`@Roles(SystemAdmin, HRAdmin)` on accrual and sync), `leave.service.ts` `assertMayDecide` and `cancel`, `attendance.service.ts` `actorOf` and `canEdit`.

---

## 2. Setup for this run

### 2.1 Attendance policies (System settings → Attendance configuration → Policies)

Create these test policies. Give each a clear code such as `T-APPROVE` (do not reuse an existing code: the guide notes that a duplicate code returns HTTP 500).

| Policy | requiresApproval | lateEnabled | halfDayEnabled | allowPastDateSelfMarking | applyLateRulesToPastDates | selfMarkCutoffTime | cutoffExemptHr | managerEditsOnlyUnapproved | shortHours | overtime | Ramadan start |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `T-APPROVE` | on | on | on | off | off | 10:30 | on | on | on, grace 0 | on, after 0 | off |
| `T-NOAPPROVE` | off | on | on | off | off | 10:30 | on | on | on, grace 0 | on, after 0 | off |
| `T-PASTOK` | on | on | on | on | on | (empty) | on | off | on, grace 15 | off | on |

Then assign:
- `T-APPROVE` to country IN (Assign, scope COUNTRY).
- `T-NOAPPROVE` to country AE.
- `T-PASTOK` to `vikram.emp` only (scope EMPLOYEE), to test that the employee scope wins over the country scope.

Record the policy version. A change bumps it, and each processed day stores the version it was made under.

### 2.2 Shift and schedule

For each country, write down: shift start, `lateMinutes`, `halfDayMinutes`, `altStartTime` (Ramadan), and the work schedule's `requiredDailyMinutes`, `breakMinutes`, `breakAfterMinutes`, `scheduleType` (FIXED or FLEXIBLE) and `latestStartTime`. The expected values in section 3 use the guide's General shift (09:00). If your values differ, recompute the expected values in your result sheet.

Each test employee needs a roster. An employee with no roster is treated as "expectation UNKNOWN": nothing is marked absent (see P10).

### 2.3 Holidays (Attendance setup → Holiday calendars)

- Add `Diwali` on `2026-12-08`, type Public, scoped to country IN.
- Add a UAE holiday on a date you choose, scoped to country AE. Use a date that is **not** a holiday for India.

### 2.4 Leave settings (System settings → Leave configuration, System Admin)

Set and record these values. Some are global (one row for all countries).

- `compOffEnabled` = on, `compOffCreditDays` = 1, `compOffExpiryDays` = 90, `compOffMinWorkedMinutes` = 240.
- `sandwichEnabled` = off for the first run. Turn it on for DC6 to DC9, then off again. `sandwichRequireBothSides` = off to start.
- `leaveYearStartMonth` = 1 (calendar year) unless the test needs April.

### 2.5 Leave types for India (guide section 7 item 1)

Create at least:
- Casual Leave (`CL`), accrual ANNUAL, annualDays 12, `countryCodes` = [IN], allowHalfDay on, allowNegative off.
- Sick Leave (`SL`), accrual ANNUAL, annualDays 6, `countryCodes` = [IN].
- Loss of Pay (`LOP`), `balanceTracking` off, `countryCodes` = [IN] (no balance check).
- **Comp Off** type: `isCompOff` on, active. Without it comp off gives no credit (see CO1).
- A gender-restricted type for IN (for example `Maternity`, `genderRestriction` = Female, `countryCodes` = [IN]).
- An event type for IN (for example `Child Birth`, `eventWindowMonths` = 6, `eventLabel` = Date of birth).
- A variant type for IN (for example `Bereavement`, `variantLabel` = Relationship, variants `[{label: Parent, maxDays: 5}, {label: Sibling, maxDays: 3}]`).
- A type with `unlockAfterTypeIds` pointing to another type (for example `Medical step 2` unlocked after `Medical step 1`).
- A type with `maxTimesInService` = 1 (for example `Hajj`, `countryCodes` = [AE] so it is not shown to India).

Dubai (AE) already has 20 UAE leave types and the UAE statutory policy (guide section 2 and section 6). Do not change them. Use the existing types for AE cases.

### 2.6 Leave policy and opening balances

- Create a leave policy for IN (guide section 7 item 2) that assigns the IN leave types.
- Give `anita.emp` and `vikram.emp` an opening balance of 10 CL and 5 SL (Balances → adjust, HR account). Give `khalid.emp` the same for the AE leave type you use.

---

## 3. Attendance: employee marking (Attendance → Mark)

Use `anita.emp` for India and `khalid.emp` for Dubai unless a case says otherwise. Expected results are for the policy named in the case.

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| ATT-E01 | Employee | IN | `anita.emp`, policy `T-APPROVE`, on time. Press **IN** on `{WEEKDAY}` before 09:00. Check the page and My attendance. | Page: "Attendance marked". Time shown in Asia/Kolkata. Status **NOT_APPROVED** (policy requires approval), approved = false. Source SELF. |
| ATT-E02 | Employee | AE | `khalid.emp`, policy `T-NOAPPROVE`, on time. Press IN. | Time shown in Asia/Dubai. Status **PRESENT**, approved = true (no approval needed). |
| ATT-E03 | Employee | IN | `anita.emp`. Press **OUT** later the same day. | Worked minutes = OUT minus IN, less the automatic break if `breakAfterMinutes` is reached (**confirm** the break is taken off). Required minutes shown. |
| ATT-E04 | Employee | IN | After IN and OUT, press again (API `POST /attendance/mark`). | 403: "You have already marked IN and OUT for today." |
| ATT-E05 | Employee | IN | Open the page before marking anything. | The first press is always IN (`next = IN`). |
| ATT-E06 | Employee | IN | After OUT, reload Mark. | `canMark` false, blocked reason "already marked IN and OUT". |
| ATT-E07 | Employee | IN | Send a mark for `{TOMORROW}` (API or dto.date). | 403: "Attendance cannot be marked for a future date". |
| ATT-E08 | Employee | IN | Policy `T-APPROVE` (past marking off). Send a mark for `{YESTERDAY}`. | 403: "Attendance for a past date cannot be marked by the employee. Ask your manager or HR." |
| ATT-E09 | Employee | IN | Policy `T-PASTOK` for `vikram.emp`. Send a mark for `{YESTERDAY}`. | Accepted. IN stamped at the current clock time on `{YESTERDAY}` (not at midnight). Late rule not applied unless `applyLateRulesToPastDates` is on (here it is on: check the late value). |
| ATT-E10 | Employee | IN | Policy `T-APPROVE` (cutoff 10:30). At 10:31 local, press IN. | 403: "Attendance cannot be marked after 10:30." |
| ATT-E11 | Employee | IN | Same as E10, but the user is HR and also linked to an employee record (use `priya.hr` if linked; if not linked, record BLOCKED). | **(confirm)** The setting "HR exempt from the time limit" says HR can still mark after the limit. The code never reads `cutoffExemptHr` in `mark()`. Expected per the setting: accepted. Observed value decides: if blocked, record as FAIL (see section 11, item 4). |
| ATT-E12 | Employee | IN | Set GPS requirement to REQUIRED (Attendance settings). Press IN with no location, then with a location. | No location: 400 "Your location is required". With location: accepted, coordinates saved on the punch (`inCoordinates`). |
| ATT-E13 | Employee | IN | Turn mood on. Press IN and choose a mood. Press OUT. Then mark IN for a past day (policy `T-PASTOK`) with a mood. | Mood list shown from the Mood parameter. The mood is stored once for the day at IN. OUT does not change it. A mood sent for a past day is not stored. |
| ATT-E14 | Employee | IN | Log in with an account that has no employee record or an inactive one. Open Mark. | 403: "Your account is not linked to an active employee record". |
| ATT-E15 | Employee | IN | `anita.emp`, `{HOLIDAY}` (the Diwali date for IN). Press IN. | Status **WORKED_ON_HOLIDAY**. Late = 0. Approval shown per the policy: pending if `T-APPROVE` (see D1 for the `T-NOAPPROVE` case). |
| ATT-E16 | Employee | IN | `anita.emp` on her roster weekly off. Press IN. | Status **WORKED_ON_WEEKLY_OFF**. Late = 0. |
| ATT-E17 | Employee | AE | `khalid.emp` on `{HOLIDAY}` (the IN Diwali date). | Normal working day for AE. No WORKED_ON_HOLIDAY. The India holiday does not apply to Dubai. |
| ATT-E18 | Employee | AE | `khalid.emp` on the AE holiday from section 2.3. Press IN. | WORKED_ON_HOLIDAY. |
| ATT-E19 | Employee | IN | Press IN, then OUT, then check Mark page "Last punch" and My attendance row. | Both punches listed with local times. |

### 3.1 Late, half day and grace

Shift for these cases: start 09:00, `lateMinutes` = 15, `halfDayMinutes` = 60. Use policy `T-APPROVE` unless stated. Expected status is shown when approval is not needed; when approval is needed, add NOT_APPROVED at the end.

| ID | IN time (local) | Settings | Expected status | Expected `lateMinutes` |
|---|---|---|---|---|
| L01 | 09:15 | default | ON_TIME (grace is inclusive) | 15 is inside grace. **(confirm)** lateMinutes = 15. |
| L02 | 09:16 | lateEnabled on | LATE | 16 |
| L03 | 10:00 | halfDayEnabled on | LATE (60 minutes is still "late" band) | 60 |
| L04 | 10:01 | halfDayEnabled on | HALF_DAY | 61 |
| L05 | 09:30 | lateEnabled **off** | Status ON_TIME (late switched off) | **(confirm)** The code stores `lateMinutes` = 15 even though the status is ON_TIME (`data.lateMinutes = late!.lateBy`). Reports count any `lateMinutes > 0` as late, so this shows in the late report. Expected per the setting: 0 late. See section 11, item 5. |
| L06 | 10:30 | halfDayEnabled **off** | LATE (falls back to the next rule) | 90 |
| L07 | 09:30 | Ramadan (policy `useRamadanShiftStart` on, altStartTime 10:00, a Ramadan period for IN covering the date) | ON_TIME (start is 10:00) | 0 |
| L08 | 09:30 | Past date, `applyLateRulesToPastDates` off (policy `T-APPROVE`) | ON_TIME, lateMinutes 0 | 0 |
| L09 | 09:30 | Past date, `applyLateRulesToPastDates` on (`T-PASTOK`) | LATE | 30 |
| L10 | 09:30, but short hours on the same day | Hours below required | Status stays **LATE** (short hours only change PRESENT or NOT_APPROVED) | 30 |
| L11 | 09:30 late, then manager approves the day with no change | | Status stays **LATE** | 30 |

Flexible schedule (FLEXIBLE) cases, using a schedule with `latestStartTime` = 10:00:

| ID | IN time | Expected |
|---|---|---|
| L12 | 09:50 | ON_TIME, no late |
| L13 | 10:20 | LATE, lateBy 20 |
| L14 | (schedule with no `latestStartTime`) 11:00 | Never late |

### 3.2 Hours, short hours and overtime

Required hours for these cases: 480 minutes (9 hours). Break 60 minutes after 300 minutes worked (set in the work schedule). Policy `T-APPROVE` unless stated.

| ID | Worked (gross) | Settings | Expected |
|---|---|---|---|
| H01 | 9 h 00 gross, break applies | | Net = gross − break. Short 0 if net ≥ 480. |
| H02 | net 7 h 50 (470) | grace 0 | SHORT_HOURS (if status was PRESENT / NOT_APPROVED). shortMinutes = 10. |
| H03 | net 7 h 50 (470) | grace 15 (`T-PASTOK`) | Not short. Status unchanged. shortMinutes 0. |
| H04 | net 7 h 50 (470) | shortHoursEnabled **off** | Not short. shortMinutes 0. |
| H05 | net 9 h 30 (570) | overtime on, after 0 | overtimeMinutes = 90 |
| H06 | net 9 h 30 (570) | overtime **off** | overtimeMinutes 0 |
| H07 | net 9 h 30 (570) | overtime on, after 60 | overtimeMinutes 30 |
| H08 | Short, but late (LATE) | | Status remains LATE; shortMinutes still recorded |
| H09 | Holiday (WORKED_ON_HOLIDAY), 2 h worked | | No short hours and no overtime (required = null on holidays and weekly offs). |
| H10 | IN only, no OUT yet | | No worked minutes yet. Status unchanged. |

---

## 4. Holidays, weekly offs and processing (HR runs the job)

Processing: `Attendance → Process` (HR and System Admin only; `POST /attendance/process`). Nightly job runs at 02:00 and processes the last two finished days.

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| P01 | HR | IN | `priya.hr`: run processing for a finished range that includes `{HOLIDAY}` and a weekly off. | Holiday days with no punches: status **HOLIDAY**, approved (approvedAt set). Weekly off: **WEEKLY_OFF**. Run appears in the runs list with counts. |
| P02 | HR | IN | Range that includes today. | 400: "Only finished days can be processed. The last day allowed is yesterday." |
| P03 | HR | IN | Range longer than 31 days. | 400: "Process at most 31 days at a time." |
| P04 | Employee | IN | `anita.emp` calls the processing API. | 403: "Only HR or System Admin can run attendance processing." |
| P05 | HR | IN | Run P01's range again. | Created 0, updated 0 (every day skipped). Safe to run twice. |
| P06 | HR | IN | A working day with no punches and no leave. | Status **ABSENT**. If `T-APPROVE` (requiresApproval on): not approved, shows in the Pending report and the Absent report. If `T-NOAPPROVE`: approved at once. |
| P07 | HR | IN | A working day with approved leave (CL) and no punches. | Status **ON_LEAVE**, `leaveApplicationId` set. |
| P08 | HR | IN | A weekly off with approved leave that covers it (sandwich counted). | Status **ON_LEAVE** (the day is in the leave calculation with a SANDWICH reason). |
| P09 | HR | IN | A weekly off with no leave. | WEEKLY_OFF. Not absent. |
| P10 | HR | IN | An employee with no roster (source NONE) on a day with no punches. | No status written (the day stays empty). Not ABSENT. |
| P11 | HR | IN | An employee whose date of joining is after the processed day. | Day skipped (not created). |
| P12 | HR | IN | A day someone has already approved (manager or HR). Run processing. | Status and approval kept. Only the numbers refreshed if punches exist. |
| P13 | HR | IN | A day with an IN and no OUT. Run processing. | SKIPPED (day stays as it is). Shows in the Missing punch report (R-exceptions). |
| P14 | HR | IN | Days with punches, auto-approved policy (`T-NOAPPROVE`), and a late day. | Status LATE kept. Hours recalculated. |
| P15 | HR | IN | Open the runs list. | Latest run first, with created, updated, skipped counts and any errors. |
| P16 | HR | AE | Same as P01 for `khalid.emp` with the AE holiday and Dubai weekly off. | HOLIDAY and WEEKLY_OFF follow the AE roster and holiday, not the IN ones. |

---

## 5. Approval, manager edits and HR edits (Attendance → Team, Corrections)

Manager is `rahul.mgr` (IN) or `fatima.mgr` (AE). HR is `priya.hr` or `omar.hr`.

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| A01 | Manager | IN | With `T-APPROVE`, `anita.emp` has a NOT_APPROVED day (E01). Open Team. | Day shows **pending** (not approved). Edit button visible. |
| A02 | Manager | IN | Approve `anita.emp`'s NOT_APPROVED day (edit with no change, or set PRESENT). | Status **PRESENT**. approvedAt and approvedBy set. Day shows **Approved**, no Edit button. |
| A03 | Manager | IN | Manager tries to edit the approved day (with `managerEditsOnlyUnapproved` on). | 403: "This attendance is already approved. Only HR can change it." |
| A04 | HR | IN | `priya.hr` edits the same approved day (change IN time). | Accepted. Source HR. Remarks "Updated by <name> on dd-mm-yyyy". Late and hours recalculated. |
| A05 | Manager | IN | `rahul.mgr` edits a day for an employee who does not report to him (e.g. a Dubai employee, or a Pune employee who reports to someone else). | 403: "You can only edit attendance of your own team". |
| A06 | Manager | IN | Manager sets status ON_LEAVE, HOLIDAY or WORKED_ON_HOLIDAY. | 403: "Managers can set Present, Absent or Not found present. HR can set any status." |
| A07 | Manager | IN | Manager edits a day that has no record. | 403: "There is no attendance to edit for that day. HR can add it." |
| A08 | HR | IN | HR adds a missing day with an IN time only, for `anita.emp`. | Created. Late evaluated from the IN. Source HR. |
| A09 | HR | IN | HR adds a missing day with a status only (e.g. ON_LEAVE). | Created with that status. No punches. |
| A10 | HR | IN | HR sends neither IN nor status for a missing day. | 400: "Give an IN time or a status for a day with no record". |
| A11 | HR | IN | HR sends OUT time earlier than IN time. | 400: "OUT time cannot be before IN time". |
| A12 | HR | IN | HR sends OUT time with no IN (and no IN on the record). | 400: "Add an IN time with the OUT time". |
| A13 | HR | IN | HR sends an IN time that falls on another local date (e.g. 00:30 the next day for an overnight shift). | 400: "Times must fall on <date> in Asia/Kolkata". |
| A14 | HR | IN | HR changes IN time to a later time. | Late minutes re-evaluated from the new IN (L-rules). Status changes accordingly. |
| A15 | HR | IN | HR changes OUT time. | Worked, short and overtime recalculated. |
| A16 | Manager | IN | `rahul.mgr` edits an approved day that has ON_LEAVE (`managerEditsOnlyUnapproved` on). | 403: "This attendance is already approved. Only HR can change it." |
| A17 | Manager | IN | Manager ticks "Eligible for comp off" on a WORKED_ON_HOLIDAY day with worked ≥ 240 minutes. | Comp-off credit created (see CO2). Response shows compOffGranted true. |
| A18 | Manager | IN | Manager un-ticks the same comp-off flag before any leave uses it. | Credit removed; ledger ADJUSTMENT line. |
| A19 | Manager | AE | `fatima.mgr` approves a Dubai employee's day. Check the Pending report for Dubai only. | Works for Dubai reports. `rahul.mgr` does not see Dubai days. |
| A20 | Manager | IN | Team page as `rahul.mgr`. Look at the status filter list. | Only PRESENT, ABSENT and NOT_FOUND_PRESENT are offered (plus any non-HR statuses the page allows). |
| A21 | HR | IN | HR opens Team and uses "+ Add or correct a day". | Dialog opens for any employee in branch. |
| A22 | HR | AE | `omar.hr` tries to edit a Pune employee. | 403: "You do not have access to this employee's branch" (if the account has branch access set). |
| A23 | Manager | IN | Audit: after any edit, check the audit log. | An ATTENDANCE_EDITED entry with the date, employee, status and by = MANAGER or HR. Values of times are not in the payload (only metadata). |

### 5.1 Corrections (employee requests a correction)

Employee: `anita.emp`. Manager: `rahul.mgr`. HR: `priya.hr`.

| ID | Role | Steps | Expected |
|---|---|---|---|
| R01 | Employee | Attendance → Corrections → request for `{YESTERDAY}` with IN and OUT and a reason. | Request **PENDING**. Visible in My corrections. |
| R02 | Employee | Second request for the same day while the first is pending. | 409: "You already have a pending request for that day". |
| R03 | Employee | Request for `{TOMORROW}`. | 400: "You cannot ask to correct a future day". |
| R04 | Employee | Request for a day 32 days ago. | 400: "Requests can go back 31 days. Ask HR for older days." |
| R05 | Employee | Request with neither IN nor OUT. | 400: "Give the IN time, the OUT time, or both". |
| R06 | Employee | Request with OUT earlier than IN. | 400: "OUT time cannot be before IN time". |
| R07 | Employee | Cancel the pending request, then cancel again. | First: CANCELLED. Second: 404 "No pending request to cancel". |
| R08 | Manager | Approve a request for a day with an existing record (`T-APPROVE`, not approved). | Attendance updated with the requested times. Remarks read "Updated by <name> on dd-mm-yyyy. Regularization: <reason>". Request APPROVED, decidedAt set. |
| R09 | Manager | Approve a request for an **already approved** day. | Accepted (the approval is forced). Times updated. |
| R10 | Manager | Reject with a note. | Request REJECTED with note. Attendance unchanged. |
| R11 | Manager | Approve a request for a day with **no attendance record**. | **(confirm)** Expected by code: 403 "There is no attendance to edit for that day. HR can add it." and the request stays PENDING. See section 11, item 2. |
| R12 | HR | Approve the R11 request as `priya.hr`. | Accepted. Record created with the requested times. Request APPROVED. |
| R13 | Manager | Decide a request of an employee who reports to someone else (`anita.emp` under another manager). | Reject: 403 "You can only decide requests from your own team". Approve: 403 "You can only edit attendance of your own team" (the approve path goes through the edit rules). |
| R14 | Manager | Decide the same request twice. | Second: 409 "This request has already been decided". |
| R15 | Employee | Request OUT only, for a day with no IN on the record. | 400: "Add an IN time with the OUT time" (only if the record has no first IN; **confirm**). |
| R16 | Employee | Attendance → Corrections: Team list (manager) shows only pending first. | Sort: pending first, newest first. |

---

## 6. Reports (Attendance → Reports)

Use a 7-day range that contains every case from sections 3 to 5. Compute expected values by hand from the day list first.

| ID | Role | Steps | Expected |
|---|---|---|---|
| RP01 | HR | Summary for the range, IN branches. | One row per employee: days by status, late days and late minutes, worked, short, overtime, pending count. Totals match the day list. |
| RP02 | Manager | Summary as `rahul.mgr`. | Only Pune direct reports. No Dubai rows. |
| RP03 | Employee | Open Reports (if the menu shows it). | Empty, or blocked. Record what shows. An employee has no reports, so the scope is empty. |
| RP04 | HR | Exceptions: **late**. | Every day with `lateMinutes > 0`. Note L05 (late off but minutes stored) appears here. |
| RP05 | HR | Exceptions: **short**, **overtime**. | Days with shortMinutes > 0 and overtimeMinutes > 0 respectively. |
| RP06 | HR | Exceptions: **missing-punch**. | Days with IN and no OUT (P13). |
| RP07 | HR | Exceptions: **absent**. | Days with status ABSENT or NOT_FOUND_PRESENT. |
| RP08 | HR | Exceptions: **pending**. | Days not yet approved under a policy that requires approval. A day under `T-NOAPPROVE` must **not** appear. |
| RP09 | Manager | Any exception list as `rahul.mgr`. | Team rows only. |
| RP10 | HR | Range of 93 days. | 400: "Ask for at most 92 days at a time". |
| RP11 | HR | Range where `to` is before `from`. | 400: "Give a valid from and to date". |

---

## 7. Leave: types, eligibility and conditions

Accounts: `anita.emp` (IN, female), `vikram.emp` (IN, male, for gender checks), `khalid.emp` (AE). Use the leave types from section 2.5 and the UAE types for AE.

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| LV01 | Employee | IN | Leave → Apply. Open the type list. | Only IN types (or types with empty `countryCodes`). AE-only types hidden. |
| LV02 | Employee | AE | Same as `khalid.emp`. | AE types shown. The guide records 13 of 20 for Dubai (country filter); **confirm** the number now. IN types hidden. |
| LV03 | Employee | IN | `vikram.emp` (male). Maternity type. | Maternity type hidden. Apply attempt (API) → 400: "Maternity is only for female employees". |
| LV04 | Employee | IN | `anita.emp` (female). Maternity type. | Shown and accepted. |
| LV05 | Employee | IN | Employee with a blank Gender. | Gender-restricted type hidden (locked). |
| LV06 | Employee | IN | Medical step 2 with step 1 still having days. | Step 2 hidden. API apply → 400: "... can be used only after Medical step 1 is used up". |
| LV07 | Employee | IN | Step 1 used up (balance 0 or no credits ever). | Step 2 visible. A step with no credits **ever** stays locked (the code counts no credits as not used). |
| LV08 | Employee | AE | `khalid.emp`, Hajj type (`maxTimesInService` = 1). First application accepted. Second application. | Second: 400 "can be taken only once during employment". A cancelled first application does not count (cancel first, then retry). |
| LV09 | Employee | IN | Child Birth type (event window 6 months). Apply without an event date. | 400: "Give the date of birth for Child Birth". |
| LV10 | Employee | IN | Child Birth with a start date **before** the event date. | 400: "Child Birth cannot start before the date of birth". |
| LV11 | Employee | IN | Child Birth with an end date after event + 6 months. | 400: "must be taken within 6 month(s) of the date of birth (by <date>)". |
| LV12 | Employee | IN | Bereavement with no relationship chosen. | 400: "Choose the relationship for Bereavement". |
| LV13 | Employee | IN | Bereavement, Parent (max 5 days): request 4 days, then 6 days. | 4 days: accepted. 6 days: 400 "Bereavement (Parent) can be at most 5 days". |
| LV14 | Employee | IN | A type with `maxDaysPerRequest` = 3 and a 5-day request. | 400: "... can be at most 3 days at a time". |
| LV15 | Employee | IN | Leave range over 366 days (API). | 400: "Leave can cover at most a year". |

---

## 8. Leave: day counting, half days, sandwich and the calendar

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| DC01 | Employee | IN | Casual leave, Monday to Friday (5 working days), no holidays in range. Preview. | requestedDays 5, sandwichDays 0, total 5. Preview equals apply result. |
| DC02 | Employee | IN | Casual leave, Friday to Monday (Sat and Sun inside, both are weekly offs), exclusions on (default). | Weekend days: reason OFF_NOT_COUNTED, 0 days. Total 2. |
| DC03 | Employee | IN | Leave range including `{HOLIDAY}` (Diwali), exclusions on. | Holiday not counted. |
| DC04 | HR | IN | Set Casual Leave `excludeWeeklyOffs` and `excludeHolidays` = off. Repeat DC02 and DC03. | Weekend and holiday now counted as 1 day each. Total goes up. Set back afterwards. |
| DC05 | Employee | IN | Half day on a working day (type `allowHalfDay`). Preview. | Total 0.5. Reason HALF_DAY. |
| DC06 | Employee | IN | Half day on a range longer than one day. | 400: "A half day is a single day". |
| DC07 | Employee | IN | Half day on a weekly off. | 400: "The days you chose are all off days or holidays, so there is no leave to take". |
| DC08 | Employee | IN | Half day for a type with `allowHalfDay` off. | 400: "... cannot be taken as a half day". |
| DC09 | HR | IN | Turn on `sandwichEnabled`. Casual Leave type with `isSandwichEligible` on. Apply Friday to Monday (Sat and Sun in between). Preview. | Sat and Sun added as SANDWICH_WEEKLY_OFF. sandwichDays 2. Total 4 (Fri and Mon, plus Sat and Sun). |
| DC10 | HR | IN | Same type, `sandwichRequireBothSides` on. Apply Friday only. | No sandwich (leave on one side only). Total 1. |
| DC11 | HR | IN | Same as DC10. Friday leave already exists (approved or pending). Now apply Monday only. | Monday's request counts Sat and Sun as sandwich days (leave on both sides). sandwichDays 2. Total 3. |
| DC12 | Employee | IN | Sandwich with a holiday between leave days; `sandwichHolidays` on. | Holiday added as SANDWICH_HOLIDAY. With `sandwichHolidays` off: not added. |
| DC13 | HR | IN | Type with `isSandwichEligible` **off** (for example Sick Leave) while the setting is on. | No sandwich on that type. |
| DC14 | Employee | IN | Leave covering only weekly offs and holidays. | 400: "... no leave to take". |
| DC15 | Employee | IN | Preview for a leave overlapping an existing pending or approved leave. | 409 on apply: "You already have leave from <d> to <d> that overlaps these dates". Preview shows the same problem if checked. |
| DC16 | Employee | AE | Same as DC01 for `khalid.emp` on the UAE weekend (Sat and Sun or Fri and Sat, per the AE roster). | Count follows the AE roster. **(confirm)** which days are the weekend. |
| DC17 | Employee | IN | Employee with no roster. Preview. | Warning: "You have no roster assigned, so every day is counted as a working day." Every day counted. |
| DC18 | Employee | IN | Type with `requiresDocument` on and `documentAfterDays` = 2. Preview a 3-day leave. | Warning: "... needs a supporting document. Attach it below before you send." A 2-day leave: no warning. |
| DC19 | Employee | AE | Calendar (Leave → Calendar, own). | Shows own leave days, holidays and weekly offs in the country calendar. |
| DC20 | Manager | IN | Team calendar, filters for employee and leave type and status. | Team leave only. Status filter: Approved and Waiting. |

---

## 9. Leave: balances, approval chain and FEFO

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| BL01 | Employee | IN | Balances page. Note the balance for CL. Apply 3 days (pending). | Available = balance − 3 (pending). Balance itself unchanged until approved. |
| BL02 | Employee | IN | Apply for more days than available. | 400: "Not enough Casual Leave: X available, Y needed". |
| BL03 | Employee | IN | Two pending requests together larger than the balance. Second one. | Second rejected: pending counts against available. |
| BL04 | Manager | IN | Approve step 1 (manager) on a leave. | Status MANAGER_APPROVED. Balance not yet debited. |
| BL05 | HR | IN | Confirm (HR). | APPROVED. Balance debited by the total. Allocations created (FEFO). Ledger DEBIT line. |
| BL06 | HR | IN | Credits with two expiry dates: take leave that needs more than the first. | Earlier-expiring credit used first; allocations show both. |
| BL07 | HR | IN | Credit that expired yesterday. | Not included in the balance. Not used. |
| BL08 | HR | IN | Approve a leave beyond the balance, type with `allowNegative` off. | 400: "The balance does not cover X days (Y short). Adjust the balance first." |
| BL09 | HR | IN | Same, type with `allowNegative` on. | Approved. DEBIT line with note "N day(s) beyond the balance". |
| BL10 | Employee | IN | LOP type (`balanceTracking` off). Apply any days. | No balance check. No credits. Approved only if the type requires approval and HR or manager confirms. |
| BL11 | System Admin | IN | Run monthly accrual (accrual endpoint) for the current month twice. | Credit added once per month (second run adds nothing). Monthly credit = annualDays / 12. |
| BL12 | System Admin | IN | Annual accrual for a new leave year (leaveYearStartMonth). | **(confirm)** credit at the start of the leave year. Check the carry-forward and reset setting on the type. |
| BL13 | HR | IN | Balances → adjust `anita.emp` +2 CL with a note. | Ledger ADJUSTMENT line. Balance +2. |
| BL14 | HR | IN | Adjust group: branch, count, adjust. | Count matches the group. Each employee's ledger line. |
| BL15 | HR | IN | Ledger for `anita.emp`. | CREDIT, DEBIT, REVERSAL, ADJUSTMENT lines in order. |
| BL16 | Employee | AE | Balances page for `khalid.emp`. | Balance per AE type. `nextExpiry` shows the nearest expiry date. |

---

## 10. Leave: approval chain, edits, cancellation and attendance links

### 10.1 Approval chain

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| AP01 | Employee | IN | `anita.emp` applies for CL (type requires approval). | Status PENDING. Shows in My leave. |
| AP02 | Manager | IN | `rahul.mgr` → Leave → Team → Waiting. Approve. | Tab shows the leave. After approve: status MANAGER_APPROVED. Row says "Approved by you. Waiting for HR." |
| AP03 | Manager | IN | `rahul.mgr` tries to confirm (Confirm button or API decide on MANAGER_APPROVED). | 403: "Only HR can confirm a leave that the manager has approved". |
| AP04 | HR | IN | `priya.hr` confirms. | APPROVED. Balance debited (BL05). Past days in range get attendance rebuilt (ON_LEAVE). Future days do not get attendance yet. |
| AP05 | HR | IN | HR approves a PENDING leave directly (no manager step). | APPROVED in one step. |
| AP06 | Manager | IN | Reject a PENDING leave with a note. | REJECTED. Balance freed. The note shows to the employee. |
| AP07 | Manager | IN | `rahul.mgr` decides a leave for `khalid.emp` (Dubai). | 403: "You can only decide leave for your own team". |
| AP08 | HR | IN | Decide a leave that is already APPROVED. | 409: "This application has already been decided". |
| AP09 | Employee | IN | Apply for a type with `requiresApproval` off. | Approved at once. Balance debited at once. Past days in range: attendance ON_LEAVE at once. No team action needed. |
| AP10 | HR | IN | Type with `requiresDocument` and days over `documentAfterDays`. Confirm **without** a document. | 409: "... needs a supporting document. Ask the employee to attach it first." |
| AP11 | Employee | IN | Attach a document to the pending leave (My leave → documents). Confirm as HR. | Attached. Confirm succeeds. |
| AP12 | Employee | IN | Attach a document after HR has decided. Then try to attach as the manager. | After decision: 409 "Documents can be changed only while the leave is waiting for a decision". Manager (not the employee, not HR): 403 "You can attach a document only to your own leave". Only the employee or HR can attach. |
| AP13 | Manager | AE | `fatima.mgr` approves a Dubai employee's leave. Check the exact flow. | Same two-step flow as IN. |

### 10.2 Editing a pending leave (employee)

| ID | Role | Steps | Expected |
|---|---|---|---|
| ED01 | Employee | Edit a PENDING leave: change dates. | Dates re-checked as a new request (the leave does not count against itself). Saved. Attachment kept. |
| ED02 | Employee | Edit a PENDING leave to more days than available. | 400: "Not enough ...". |
| ED03 | Employee | Edit an APPROVED leave, then a MANAGER_APPROVED leave. | 409 for both: "Only leave that is waiting for a decision can be edited". MANAGER_APPROVED is still open for HR, but the edit rule only allows PENDING. |
| ED04 | Employee | Edit a leave of a type that does not require approval. | 400: "... is approved as soon as it is sent, so it cannot be edited. Cancel it and apply again." |
| ED05 | Employee | Another employee's leave via API. | 403: "You can only edit your own leave". |

### 10.3 Cancellation

| ID | Role | Steps | Expected |
|---|---|---|---|
| CA01 | Employee | Cancel own PENDING leave. | CANCELLED. Available balance restored. |
| CA02 | Employee | Cancel own APPROVED leave that starts in the future. | CANCELLED. Allocations returned to credits (REVERSAL line). Auto-generated ON_LEAVE rows for those days are removed. Past days in the range are then rebuilt by the processing logic. |
| CA03 | Employee | Cancel own APPROVED leave whose first day is today or earlier. | 403: "Leave that has started can only be cancelled by HR". |
| CA04 | HR | Cancel a started APPROVED leave. | CANCELLED. Credits restored. Attendance rebuilt for those past days. |
| CA05 | Employee | Cancel a CANCELLED or REJECTED leave. | 409: "This application is already closed". |
| CA06 | Employee | Cancel another employee's leave. | 403: "You can only cancel your own leave". |
| CA07 | Employee | Cancel APPROVED leave that started, on the **first day in the employee's timezone** (see T1). | **(confirm)** The code compares with the UTC date. Expected: 403, as the leave has started in local time. |

### 10.4 Leave and attendance together

| ID | Role | Steps | Expected |
|---|---|---|---|
| LA01 | HR | An approved CL for `anita.emp` on `{WEEKDAY}` (past). Run processing (P07). | ON_LEAVE. |
| LA02 | Employee | `anita.emp` tries to mark IN on that approved leave day. | 400: "This day is already recorded as leave or comp off". **(confirm)** that the ON_LEAVE status has `clearsPunches` set in attendance statuses; if not, the mark is allowed and that is the finding. |
| LA03 | Manager | Edit the leave day to PRESENT (not allowed, A16). HR edits to PRESENT. | HR: accepted, and the day's leave status is replaced. Leave itself is not cancelled (**confirm** the leave still shows as APPROVED). |

---

## 11. Comp off

Prerequisites: `compOffEnabled` on; a Comp Off type exists and is active (section 2.5); `compOffMinWorkedMinutes` = 240.

| ID | Role | Country | Steps | Expected |
|---|---|---|---|---|
| CO01 | Manager | IN | Comp-off setting on, **no** Comp Off leave type active. Tick comp off on a holiday day with 300 worked minutes. | No credit. No error. compOffGranted false. |
| CO02 | Manager | IN | Holiday day for `anita.emp`, worked 300 minutes, status WORKED_ON_HOLIDAY, approved. Tick "Eligible for comp off". | Credit 1 day, expiry 90 days after the worked day (per settings), sourceRef = the worked date. Comp off list (Leave → Comp off, me) shows ACTIVE. Ledger CREDIT "Comp off for <date>". |
| CO03 | Manager | IN | Holiday day with 200 worked minutes (< 240). Tick. | No credit. compOffGranted false. |
| CO04 | Manager | IN | Ordinary PRESENT day with 300 minutes. Tick. | No credit (status is not holiday or weekly off). |
| CO05 | Manager | IN | Tick the same day again (approve again). | Only one credit. No duplicate. |
| CO06 | Manager | IN | Un-tick the credit before any use. | Credit removed. Ledger ADJUSTMENT "removed". |
| CO07 | Manager | IN | Credit already used as leave (an approved CL allocation). Un-tick. | 400: "... has already been used as leave, so it cannot be removed here. Cancel that leave first..." |
| CO08 | Employee | IN | Use comp off for leave (apply with the Comp Off type). HR confirms. | Allocation from the comp off credit. Remaining drops. When remaining is 0, state USED. |
| CO09 | Employee | IN | Comp off whose expiry date has passed, with days unused. | State EXPIRED, `lost` days shown. Remaining shown as 0. |
| CO10 | HR | IN | Comp off sync (HR, `POST /leave/comp-off/sync`) for the last 45 days. Holiday days approved with enough worked minutes but no credit yet. | Credits created for those days. Second run creates 0. |
| CO11 | HR | IN | Holiday day that is **not yet approved** (NOT_APPROVED or pending). Run sync. | Not credited (sync needs approvedAt set). |
| CO12 | Employee | AE | Dubai employee: worked on the AE weekly off with enough minutes; manager ticks. | Credit created. The off day is the Dubai roster off day (**confirm** the day). |
| CO13 | Employee | IN | Comp off list scope: me, team (manager), branch (HR). | Me: own only. Team: direct reports only. HR: branch. |

---

## 12. Country and policy differences (India vs Dubai)

| ID | Role | Steps | Expected |
|---|---|---|---|
| D01 | Employee (IN and AE) | Mark IN at the same real instant from both accounts (the same moment, different local times). | Each shows its own local time (Asia/Kolkata, Asia/Dubai). Late calculated in local time. Dubai is UTC+4 and India UTC+5:30: one day can be late in one and on time in the other if the shift starts differ. |
| D02 | Admin | Policy assignment precedence: `vikram.emp` has `T-PASTOK` (employee), IN country has `T-APPROVE`. | `vikram.emp` uses `T-PASTOK`. `anita.emp` uses `T-APPROVE`. |
| D03 | Admin | Branch-level policy for Abu Dhabi (`layla.emp`) if one is set. | Branch beats country. If no branch policy: country policy. |
| D04 | Admin | Policy with `effectiveFrom` tomorrow. Mark today. | Today still uses the previous policy. Tomorrow the new one. |
| D05 | Admin | An employee in a country with no assigned policy (for example a GB employee `sophie.emp`) tries to mark. | 400: "No attendance policy applies to this employee (country GB). Ask an administrator to assign one." |
| D06 | Admin | Ramadan period for AE (set in Ramadan settings) covering a test date, with `useRamadanShiftStart` on. | Start time switches to the Ramadan start for AE only. IN employees not affected. |
| D07 | Admin | Holiday for IN only. Dubai employee on that date. | Dubai not affected (E17, P16). |
| D08 | Admin | Leave types: an IN-only type. Dubai employee's apply page. | IN-only type hidden for AE (LV02). |
| D09 | Admin | Sandwich and comp-off switches are global (one settings row). Turn sandwich on: check both countries. | Applies to both countries at once. **(confirm)** that this is intended. |
| D10 | Admin | Branch timezone override: set Pune branch timezone to a different zone. Mark from `anita.emp`. | Branch timezone used (branch beats country). |

---

## 13. Timezone and midnight boundary (run between 00:00 and 05:30 IST and 00:00 and 04:00 Dubai time)

The server uses the UTC date (`new Date().toISOString().slice(0, 10)`) in several places: regularization (`regularization.service.ts:55`), leave (`leave.service.ts:31`, the `today()` helper), attendance processing (`attendance-processing.service.ts:36` and `:53`), and comp-off credit dates. Marking uses the employee's timezone correctly (`localParts`).

| ID | Role | Steps | Expected | If different |
|---|---|---|---|---|
| T1 | Employee | Between 00:00 and 05:30 IST, `anita.emp` asks for a correction for **today** (IST). | Accepted (today in her timezone). | **(confirm)** Code uses the UTC date, so today in IST is "tomorrow" in UTC and the request is refused: "You cannot ask to correct a future day". |
| T2 | Employee | Same window, mark IN for today. | Accepted with IST date. | Mark uses the employee's timezone: expected to pass. |
| T3 | HR | Run processing just after midnight IST. `to` is the day that just ended in IST. | The day that ended in IST is processed the next night at the latest. | Processing uses the UTC date, so the lag can be one extra day. Note the result. |
| T4 | Employee | Between 00:00 and 05:30 IST, cancel an approved leave that starts today (IST). | 403 (started). | **(confirm)** Code compares with the UTC date. |
| T5 | Employee | Dubai account between 00:00 and 04:00 local time, correction request for today. | Accepted. | Same UTC issue as T1 for Dubai. |

---

## 14. Permission matrix (negative tests)

Run each row with the account in the column header. Expected result is the message or status in the cell; "allowed" means the action succeeds.

HR rows: "allowed" means allowed for a person in the HR account's branch. If the HR account has branch access set, an action on another branch's employee returns 403 "You do not have access to this employee's branch". Check the account's branch access before running the row.

| Action | Employee `anita.emp` | Manager `rahul.mgr` (own team) | Manager `rahul.mgr` (other team) | HR `priya.hr` (IN branch) | HR `omar.hr` (AE branch) |
|---|---|---|---|---|---|
| View own attendance | allowed | allowed | allowed (own) | allowed | allowed |
| View team attendance (`records/team`) | empty | own reports | empty | IN branch | AE branch |
| Edit a day of an IN report | 403 | allowed (rules, section 5) | 403 | allowed | 403 if branch access is set |
| Run processing | 403 | 403 | 403 | allowed | allowed |
| Decide leave (step 1) of a report | 403 | allowed | 403 | allowed | 403 if branch access is set |
| Confirm leave (step 2) | 403 | 403 | 403 | allowed | 403 if branch access is set |
| Adjust balance (service: HR only) | 403 | 403 "Only HR can adjust a balance" | 403 | allowed | 403 if branch access is set |
| Comp off sync | 403 | 403 | 403 | allowed | allowed |
| Edit a policy (System settings) | 403 | 403 | 403 | 403 | 403 |
| Create a leave type | 403 | 403 | 403 | 403 | 403 |

Also check: an account not linked to an employee record calls `POST /leave/applications` → 403 "Your account is not linked to an active employee record".

---

## 15. Audit trail

For each of these actions, confirm an audit entry exists with actor, entity and metadata (no values of times in the payload):

- ATTENDANCE_IN, ATTENDANCE_OUT (E01, E03).
- ATTENDANCE_EDITED (A02, A04).
- ATTENDANCE_PROCESSED (P01).
- REGULARIZATION_REQUESTED, REGULARIZATION_APPROVED, REGULARIZATION_REJECTED (R01, R08, R10).
- LEAVE_APPLIED, LEAVE_EDITED, LEAVE_MANAGER_APPROVED, LEAVE_APPROVED, LEAVE_REJECTED, LEAVE_CANCELLED (section 10).

---

## 16. Known issues and items to confirm

These come from reading the code. Each one needs to be reproduced in the app before anyone fixes it.

| # | Area | What the code does | Affected cases | Severity (guess) |
|---|---|---|---|---|
| 1 | Approval display | `approved` is `!isAwaitingApproval(approvedAt, policy.requiresApproval)`. With `requiresApproval` off, a day is shown as **Approved** even though no one approved it. Holiday and weekly-off work (`mark()` sets WORKED_ON_HOLIDAY / WORKED_ON_WEEKLY_OFF regardless of policy) is affected the same way. This is the cause of the "Approved, no request" report from the earlier conversation. The team page also hides the Edit button on these days (`frontend/pages/attendance/team.tsx:250`). | ATT-E15, A01, A02, RP08 | High for approval logic |
| 2 | Correction approval | `decide(approve)` calls `edit()` with force. A manager's `edit()` returns NOT_ALLOWED when there is no record, so the approval fails and the request stays PENDING. HR can approve it. | R11, R12 | Medium |
| 3 | Date boundary | The server's "today" is the UTC date in regularization, leave and processing. Between 00:00 and 05:30 IST (00:00 to 04:00 Dubai) those are one day behind. | T1, T4, T5 | Medium |
| 4 | HR exemption from cutoff | `cutoffExemptHr` is saved and labelled "HR exempt from the time limit", but `mark()` never reads it. HR who marks their own attendance after the cutoff is blocked. (Corrections by HR are not limited by the cutoff, so the correction path is fine.) | ATT-E11 | Medium |
| 5 | Late switched off | When `lateEnabled` is off, status is ON_TIME but `lateMinutes` is still stored. Reports count any lateMinutes > 0 as late. | L05, RP04 | Low to medium |
| 6 | Manager edit approved days | Manager edit is blocked on approved days only if `managerEditsOnlyUnapproved` is on. The team page hides Edit on any day with `approved` = true. With `managerEditsOnlyUnapproved` off, a manager can edit an approved day through the API but the page does not offer it. | A03, A04 | Low |
| 7 | Comp off in a transaction | `grantCompOffIfEligible` catches a unique-key error (P2002) inside the same transaction. The pre-check normally avoids that, so this only matters for two approvals racing. | CO05 under concurrency | Low (not tested in this plan; note only) |
| 8 | Double submit of leave | `apply` checks the balance, then creates the application. Two quick submits can both pass the check before either is saved. | BL03 under a double click | Low to medium (**confirm** by a double submit) |

---

## 17. Decision needed before fixing item 1

Two ways to fix the "Approved with no approval" display for holiday and weekly-off work. The user has not chosen yet.

1. **Holiday and weekly-off work always needs manager approval**, whatever the policy says. The day stays pending until someone approves it. This is the recommended option: the work is extra, so it should always be checked. Change is in `mark()` and `processDay()` only.
2. **Turn on "Days need approval" for "India standard"** (policy 4). This makes every self-marked day pending, not only holiday work. It is a policy setting, not a code change.

Until this is decided, the cases ATT-E15, A01, A02, RP08 and item 1 show the current behaviour and should be recorded as-is.

---

## 18. Result sheet template

| Case | Role | Account | Country | Date | Expected | Observed | PASS/FAIL/BLOCKED | Evidence |
|---|---|---|---|---|---|---|---|---|
| ATT-E01 | Employee | anita.emp | IN | | NOT_APPROVED | | | |

Keep one row per case. For FAIL, add the API response body or a screenshot, and the item number from section 16 if it matches.
