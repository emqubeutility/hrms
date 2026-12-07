BEGIN;
-- Remove the generic starter rows the migrations/seed created on a fresh database.
DELETE FROM public.shifts;
DELETE FROM public.branches;
--
-- PostgreSQL database dump
--

\restrict 1NPrGNasZmxpt0nqUhqegiCRyeMlueI9cTfWfdEfc1DD97N5xzDOPtCAKRspZz3

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: attendance_policies; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.attendance_policies (id, code, name, "isActive", version, "lateEnabled", "halfDayEnabled", "allowPastDateSelfMarking", "applyLateRulesToPastDates", "selfMarkCutoffTime", "cutoffExemptHr", "managerEditsOnlyUnapproved", "useRamadanShiftStart", "createdAt", "updatedAt", "requiresApproval", "overtimeAfterMinutes", "overtimeEnabled", "shortHoursEnabled", "shortHoursGraceMinutes") VALUES (4, 'EMOVE', 'EMOVE', true, 1, true, true, false, false, '11:00', true, true, false, '2026-11-23 18:27:14.694+05:30', '2026-11-23 18:27:14.694+05:30', false, 480, true, true, 0);


--
-- Data for Name: branches; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.branches (id, code, name, "countryCode", timezone, address, city, phone, email, "isActive", "sortOrder", "createdAt", "updatedAt", "employeeCodePrefix") VALUES (25, 'IND', 'India', 'IN', NULL, NULL, NULL, NULL, NULL, true, 3, '2026-11-22 23:52:48.214+05:30', '2026-11-22 23:52:48.214+05:30', NULL);
INSERT INTO public.branches (id, code, name, "countryCode", timezone, address, city, phone, email, "isActive", "sortOrder", "createdAt", "updatedAt", "employeeCodePrefix") VALUES (26, 'NEP', 'Nepal', 'NP', NULL, NULL, 'Kathmandu', NULL, NULL, true, 4, '2026-11-22 23:52:48.214+05:30', '2026-11-22 23:52:48.214+05:30', NULL);
INSERT INTO public.branches (id, code, name, "countryCode", timezone, address, city, phone, email, "isActive", "sortOrder", "createdAt", "updatedAt", "employeeCodePrefix") VALUES (20, 'AUH', 'Abudhabi', 'AE', NULL, NULL, 'Abu Dhabi', NULL, NULL, true, 2, '2026-11-22 23:51:39.603+05:30', '2026-11-22 23:52:48.214+05:30', 'EA-');
INSERT INTO public.branches (id, code, name, "countryCode", timezone, address, city, phone, email, "isActive", "sortOrder", "createdAt", "updatedAt", "employeeCodePrefix") VALUES (19, 'DXB', 'Dubai Head Office', 'AE', NULL, NULL, 'Dubai', NULL, NULL, true, 1, '2026-11-22 23:51:39.603+05:30', '2026-11-24 06:31:38.761+05:30', 'EA-');


--
-- Data for Name: attendance_policy_assignments; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.attendance_policy_assignments (id, "policyId", scope, "countryCode", "branchId", "employeeId", "effectiveFrom", "effectiveTo") VALUES (5, 4, 'COUNTRY', 'AE', NULL, NULL, '2026-11-23', NULL);
INSERT INTO public.attendance_policy_assignments (id, "policyId", scope, "countryCode", "branchId", "employeeId", "effectiveFrom", "effectiveTo") VALUES (6, 4, 'COUNTRY', 'IN', NULL, NULL, '2026-11-23', NULL);
INSERT INTO public.attendance_policy_assignments (id, "policyId", scope, "countryCode", "branchId", "employeeId", "effectiveFrom", "effectiveTo") VALUES (7, 4, 'COUNTRY', 'NP', NULL, NULL, '2026-11-23', NULL);


--
-- Data for Name: countries; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.countries (id, "isoCode", name, "currencyCode", "defaultTimezone", "defaultLanguage", "dateFormat", "isActive", "createdAt", "updatedAt") VALUES (1, 'AE', 'United Arab Emirates', 'AED', 'Asia/Dubai', 'en', 'DD/MM/YYYY', true, '2026-11-22 23:52:48.214+05:30', '2026-11-22 23:52:48.214+05:30');
INSERT INTO public.countries (id, "isoCode", name, "currencyCode", "defaultTimezone", "defaultLanguage", "dateFormat", "isActive", "createdAt", "updatedAt") VALUES (2, 'IN', 'India', 'INR', 'Asia/Kolkata', 'en', 'DD/MM/YYYY', true, '2026-11-22 23:52:48.214+05:30', '2026-11-22 23:52:48.214+05:30');
INSERT INTO public.countries (id, "isoCode", name, "currencyCode", "defaultTimezone", "defaultLanguage", "dateFormat", "isActive", "createdAt", "updatedAt") VALUES (3, 'NP', 'Nepal', 'NPR', 'Asia/Kathmandu', 'en', 'DD/MM/YYYY', true, '2026-11-22 23:52:48.214+05:30', '2026-11-22 23:52:48.214+05:30');


--
-- Data for Name: document_types; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (2, 'Passport', true, true, '{}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (3, 'Work Permit', true, true, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (4, 'Emirates Id', true, true, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (5, 'Health Insurance', true, true, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (6, 'Trade License', true, true, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (7, 'Driving License', true, true, '{}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (8, 'NOL', true, false, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (9, 'Visa', true, true, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (10, 'Traffic Fine', true, false, '{AE}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (11, 'Warning Letter', true, false, '{}');
INSERT INTO public.document_types (id, name, "isActive", "hasExpiry", "countryCodes") VALUES (12, 'Accident Document', true, false, '{AE}');


--
-- Data for Name: leave_policies; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.leave_policies (id, name, layer, "countryCode", "branchId", "employeeTypeId", "employeeId", "effectiveFrom", "effectiveTo", priority, "isActive", note, "createdAt", "createdById") VALUES (1, 'UAE statutory', 'STATUTORY', 'AE', NULL, NULL, NULL, '2020-01-01', NULL, 0, true, 'UAE Labour Law leave entitlements', '2026-11-22 19:00:50.312+05:30', NULL);


--
-- Data for Name: leave_types; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (17, 'MAT-SICK-PAID', 'Maternity Baby Sick Paid', true, true, 'NONE', 30.00, false, false, true, 0, NULL, false, false, true, 140, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', 'Female', NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (19, 'PAR', 'Parental Leave', true, true, 'NONE', 5.00, false, false, false, 0, NULL, false, false, true, 160, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, 6, 'Child''s date of birth', 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (20, 'STUDY', 'Study Leave', true, true, 'NONE', 10.00, false, false, false, 0, NULL, false, false, true, 170, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (21, 'HAJJ', 'Hajj Leave Unpaid', false, false, 'NONE', 0.00, false, false, false, 0, 30, true, false, true, 180, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, 1, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (27, 'AL-CF-UNPAID', 'Annual Leave Carried Forward (Unpaid)', false, true, 'NONE', 0.00, false, false, false, 0, NULL, false, false, true, 30, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (7, 'ML-CERT', 'Medical Leave With Certificate', true, true, 'NONE', 8.00, false, false, true, 0, NULL, false, false, true, 40, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (8, 'ML-NOCERT', 'Medical Leave Without Certificate', true, true, 'NONE', 7.00, false, false, false, 0, NULL, false, false, true, 50, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (22, 'UMRAH', 'Umrah Leave Unpaid', false, false, 'NONE', 0.00, false, false, false, 0, NULL, true, false, true, 190, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, NULL, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (11, 'HDL', 'Half Day Leave', false, false, 'NONE', 0.00, true, false, false, 0, NULL, true, false, true, 80, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, NULL, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (191, 'BRV', 'Bereavement Leave', true, false, 'NONE', 0.00, false, false, false, 0, NULL, false, false, true, 200, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, NULL, NULL, NULL, 100, '{}', '[{"label": "Spouse", "maxDays": 5}, {"label": "Parent, child, sibling, grandchild or grandparent", "maxDays": 3}]', 'Relationship');
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (25, 'COMPOFF', 'Comp Off', true, true, 'NONE', 0.00, true, false, false, 0, NULL, false, true, true, 210, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (9, 'ML-HALF', 'Medical Leave Half Pay', true, true, 'NONE', 30.00, false, false, true, 0, NULL, false, false, true, 60, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 50, '{7,8}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (10, 'ML-UNPAID', 'Medical Leave Unpaid', false, true, 'NONE', 45.00, false, false, true, 0, NULL, false, false, true, 70, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', NULL, NULL, NULL, NULL, 0, '{9}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (15, 'MAT-HALF', 'Maternity Half Paid', true, true, 'NONE', 15.00, false, false, false, 0, NULL, false, false, true, 120, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', 'Female', NULL, NULL, NULL, 50, '{14}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (16, 'MAT-UNPAID', 'Maternity Unpaid', false, true, 'NONE', 45.00, false, false, false, 0, NULL, false, false, true, 130, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', 'Female', NULL, NULL, NULL, 0, '{15}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (12, 'LOP', 'LOP', false, false, 'NONE', 0.00, true, false, false, 0, NULL, true, false, true, 90, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, NULL, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (13, 'EL', 'Emergency Leave', false, false, 'NONE', 0.00, true, false, false, 0, NULL, true, false, true, 100, '{AE}', true, false, true, true, false, 'NONE', NULL, '[]', NULL, NULL, NULL, NULL, 0, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (18, 'MAT-SICK-UNPAID', 'Maternity Baby Sick Unpaid', false, true, 'NONE', 30.00, false, false, true, 0, NULL, false, false, true, 150, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', 'Female', NULL, NULL, NULL, 0, '{17}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (6, 'AL', 'Annual Leave', true, true, 'NONE', 30.00, true, false, false, 0, NULL, false, false, true, 20, '{AE}', true, false, true, true, true, 'CARRY_FORWARD', 1, '[{"action": "UNPAID_LEAVE", "category": "Blue Collar", "targetLeaveTypeId": 27}, {"action": "LEAVE_SALARY", "category": "White Collar", "targetLeaveTypeId": null}]', NULL, NULL, NULL, NULL, 100, '{}', '[]', NULL);
INSERT INTO public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") VALUES (14, 'MAT', 'Maternity Paid', true, true, 'NONE', 45.00, false, false, false, 0, NULL, false, false, true, 110, '{AE}', true, false, true, true, true, 'NONE', 1, '[]', 'Female', NULL, NULL, NULL, 100, '{}', '[]', NULL);


--
-- Data for Name: leave_policy_rules; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (67, 1, 14, 45.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (68, 1, 15, 15.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (69, 1, 16, 45.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (70, 1, 17, 30.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (57, 1, 18, 30.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (58, 1, 19, 5.00, 'NONE', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (59, 1, 6, 30.00, 'MONTHLY', '[{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}]', 'IMMEDIATE', 'REJOINING_DATE', 'EXACT_DAYS', NULL, 'NONE', 'UP', NULL, NULL, 'workdays * annualDays / yearDays');
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (60, 1, 20, 10.00, 'UPFRONT', '[{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (63, 1, 7, 8.00, 'UPFRONT', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (64, 1, 8, 7.00, 'UPFRONT', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (65, 1, 9, 30.00, 'UPFRONT', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);
INSERT INTO public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) VALUES (66, 1, 10, 45.00, 'UPFRONT', '[]', 'IMMEDIATE', 'JOINING_DATE', 'NONE', NULL, 'NONE', 'UP', NULL, NULL, NULL);


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (6, 'India Office Shift', '09:30:00', '19:00:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-22 23:52:48.214+05:30');
INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (7, 'Nepal Office Shift', '09:45:00', '19:15:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-22 23:52:48.214+05:30');
INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (10, 'Dubai operations shift', '10:00:00', '19:00:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-24 19:41:40.329+05:30');
INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (9, 'Abudhabi Office Shift', '08:00:00', '17:30:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-24 19:41:48.941+05:30');
INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (11, 'Dubai Office shift', '08:00:00', '17:30:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-24 19:41:51.203+05:30');
INSERT INTO public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") VALUES (8, 'Abudhabi Operation Shift', '09:00:00', '18:00:00', 5, 60, NULL, NULL, true, '2026-11-22 23:52:48.214+05:30', NULL, '2026-11-24 19:47:11.464+05:30');


--
-- Name: attendance_policies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_policies_id_seq', 4, true);


--
-- Name: attendance_policy_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_policy_assignments_id_seq', 7, true);


--
-- Name: branches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.branches_id_seq', 26, true);


--
-- Name: countries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.countries_id_seq', 3, true);


--
-- Name: document_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.document_types_id_seq', 12, true);


--
-- Name: leave_policies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_policies_id_seq', 1, true);


--
-- Name: leave_policy_rules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_policy_rules_id_seq', 138, true);


--
-- Name: leave_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_types_id_seq', 192, true);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shifts_id_seq', 11, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 1NPrGNasZmxpt0nqUhqegiCRyeMlueI9cTfWfdEfc1DD97N5xzDOPtCAKRspZz3

SELECT setval(pg_get_serial_sequence('public.branches','id'), COALESCE((SELECT MAX(id) FROM public.branches), 1), (SELECT MAX(id) FROM public.branches) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.shifts','id'), COALESCE((SELECT MAX(id) FROM public.shifts), 1), (SELECT MAX(id) FROM public.shifts) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.document_types','id'), COALESCE((SELECT MAX(id) FROM public.document_types), 1), (SELECT MAX(id) FROM public.document_types) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.leave_types','id'), COALESCE((SELECT MAX(id) FROM public.leave_types), 1), (SELECT MAX(id) FROM public.leave_types) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.leave_policies','id'), COALESCE((SELECT MAX(id) FROM public.leave_policies), 1), (SELECT MAX(id) FROM public.leave_policies) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.leave_policy_rules','id'), COALESCE((SELECT MAX(id) FROM public.leave_policy_rules), 1), (SELECT MAX(id) FROM public.leave_policy_rules) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.attendance_policies','id'), COALESCE((SELECT MAX(id) FROM public.attendance_policies), 1), (SELECT MAX(id) FROM public.attendance_policies) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.attendance_policy_assignments','id'), COALESCE((SELECT MAX(id) FROM public.attendance_policy_assignments), 1), (SELECT MAX(id) FROM public.attendance_policy_assignments) IS NOT NULL);
COMMIT;
