--
-- PostgreSQL database dump
--

\restrict leMFHdhxsUD5pOMcbxGHdh3kTUgSiRwgCjlMPHRSFbTeKlbq6ZBIwCDz0hmmmJm

-- Dumped from database version 16.11
-- Dumped by pg_dump version 16.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS "users_userTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS "users_profileId_fkey";
ALTER TABLE IF EXISTS ONLY public.user_branches DROP CONSTRAINT IF EXISTS "user_branches_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.user_branches DROP CONSTRAINT IF EXISTS "user_branches_branchId_fkey";
ALTER TABLE IF EXISTS ONLY public.user_activities DROP CONSTRAINT IF EXISTS "user_activities_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.stored_files DROP CONSTRAINT IF EXISTS "stored_files_fileTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.stored_files DROP CONSTRAINT IF EXISTS "stored_files_createdById_fkey";
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS "sessions_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.roster_pattern_days DROP CONSTRAINT IF EXISTS "roster_pattern_days_shiftId_fkey";
ALTER TABLE IF EXISTS ONLY public.roster_pattern_days DROP CONSTRAINT IF EXISTS "roster_pattern_days_patternId_fkey";
ALTER TABLE IF EXISTS ONLY public.roster_entries DROP CONSTRAINT IF EXISTS "roster_entries_shiftId_fkey";
ALTER TABLE IF EXISTS ONLY public.roster_entries DROP CONSTRAINT IF EXISTS "roster_entries_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.profiles DROP CONSTRAINT IF EXISTS "profiles_photoFileId_fkey";
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS "password_reset_tokens_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.parameters DROP CONSTRAINT IF EXISTS "parameters_parameterTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.one_time_login_tokens DROP CONSTRAINT IF EXISTS "one_time_login_tokens_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.mood_logs DROP CONSTRAINT IF EXISTS "mood_logs_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.menu_user_type_permissions DROP CONSTRAINT IF EXISTS "menu_user_type_permissions_userTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.menu_user_type_permissions DROP CONSTRAINT IF EXISTS "menu_user_type_permissions_menuItemId_fkey";
ALTER TABLE IF EXISTS ONLY public.menu_user_overrides DROP CONSTRAINT IF EXISTS "menu_user_overrides_userId_fkey";
ALTER TABLE IF EXISTS ONLY public.menu_user_overrides DROP CONSTRAINT IF EXISTS "menu_user_overrides_menuItemId_fkey";
ALTER TABLE IF EXISTS ONLY public.menu_items DROP CONSTRAINT IF EXISTS "menu_items_parentId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_transactions DROP CONSTRAINT IF EXISTS "leave_transactions_leaveTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_transactions DROP CONSTRAINT IF EXISTS "leave_transactions_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_policy_rules DROP CONSTRAINT IF EXISTS "leave_policy_rules_policyId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_policy_rules DROP CONSTRAINT IF EXISTS "leave_policy_rules_leaveTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_entitlement_runs DROP CONSTRAINT IF EXISTS "leave_entitlement_runs_policyId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_credits DROP CONSTRAINT IF EXISTS "leave_credits_leaveTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_credits DROP CONSTRAINT IF EXISTS "leave_credits_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_attachments DROP CONSTRAINT IF EXISTS "leave_attachments_fileId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_attachments DROP CONSTRAINT IF EXISTS "leave_attachments_applicationId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_applications DROP CONSTRAINT IF EXISTS "leave_applications_leaveTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_applications DROP CONSTRAINT IF EXISTS "leave_applications_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_applications DROP CONSTRAINT IF EXISTS "leave_applications_attachmentFileId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_allocations DROP CONSTRAINT IF EXISTS "leave_allocations_creditId_fkey";
ALTER TABLE IF EXISTS ONLY public.leave_allocations DROP CONSTRAINT IF EXISTS "leave_allocations_applicationId_fkey";
ALTER TABLE IF EXISTS ONLY public.holidays DROP CONSTRAINT IF EXISTS "holidays_calendarId_fkey";
ALTER TABLE IF EXISTS ONLY public.holiday_calendars DROP CONSTRAINT IF EXISTS "holiday_calendars_siteId_fkey";
ALTER TABLE IF EXISTS ONLY public.holiday_calendars DROP CONSTRAINT IF EXISTS "holiday_calendars_branchId_fkey";
ALTER TABLE IF EXISTS ONLY public.form_fields DROP CONSTRAINT IF EXISTS "form_fields_entityId_fkey";
ALTER TABLE IF EXISTS ONLY public.form_fields DROP CONSTRAINT IF EXISTS "form_fields_documentTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.expiry_alert_logs DROP CONSTRAINT IF EXISTS "expiry_alert_logs_documentId_fkey";
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS "employees_siteId_fkey";
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS "employees_shiftId_fkey";
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS "employees_reportingToId_fkey";
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS "employees_profileId_fkey";
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS "employees_branchId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_work_schedules DROP CONSTRAINT IF EXISTS "employee_work_schedules_workScheduleId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_work_schedules DROP CONSTRAINT IF EXISTS "employee_work_schedules_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_weekly_offs DROP CONSTRAINT IF EXISTS "employee_weekly_offs_templateId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_weekly_offs DROP CONSTRAINT IF EXISTS "employee_weekly_offs_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_roster_patterns DROP CONSTRAINT IF EXISTS "employee_roster_patterns_patternId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_roster_patterns DROP CONSTRAINT IF EXISTS "employee_roster_patterns_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_profile_sections DROP CONSTRAINT IF EXISTS "employee_profile_sections_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_holiday_calendars DROP CONSTRAINT IF EXISTS "employee_holiday_calendars_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_holiday_calendars DROP CONSTRAINT IF EXISTS "employee_holiday_calendars_calendarId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_highlights DROP CONSTRAINT IF EXISTS "employee_highlights_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.employee_code_sequences DROP CONSTRAINT IF EXISTS "employee_code_sequences_parameterId_fkey";
ALTER TABLE IF EXISTS ONLY public.documents DROP CONSTRAINT IF EXISTS "documents_profileId_fkey";
ALTER TABLE IF EXISTS ONLY public.documents DROP CONSTRAINT IF EXISTS "documents_documentTypeId_fkey";
ALTER TABLE IF EXISTS ONLY public.document_files DROP CONSTRAINT IF EXISTS "document_files_fileId_fkey";
ALTER TABLE IF EXISTS ONLY public.document_files DROP CONSTRAINT IF EXISTS "document_files_documentId_fkey";
ALTER TABLE IF EXISTS ONLY public.dependants DROP CONSTRAINT IF EXISTS "dependants_employeeProfileId_fkey";
ALTER TABLE IF EXISTS ONLY public.dependants DROP CONSTRAINT IF EXISTS "dependants_dependantProfileId_fkey";
ALTER TABLE IF EXISTS ONLY public.custom_field_values DROP CONSTRAINT IF EXISTS "custom_field_values_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.custom_field_values DROP CONSTRAINT IF EXISTS "custom_field_values_definitionId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_status_mappings DROP CONSTRAINT IF EXISTS "attendance_status_mappings_statusCode_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS "attendance_statusCode_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_regularizations DROP CONSTRAINT IF EXISTS "attendance_regularizations_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_punches DROP CONSTRAINT IF EXISTS "attendance_punches_attendanceId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_policy_assignments DROP CONSTRAINT IF EXISTS "attendance_policy_assignments_policyId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_policy_assignments DROP CONSTRAINT IF EXISTS "attendance_policy_assignments_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_policy_assignments DROP CONSTRAINT IF EXISTS "attendance_policy_assignments_branchId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS "attendance_leaveApplicationId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_group_assignments DROP CONSTRAINT IF EXISTS "attendance_group_assignments_siteId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance_group_assignments DROP CONSTRAINT IF EXISTS "attendance_group_assignments_branchId_fkey";
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS "attendance_employeeId_fkey";
ALTER TABLE IF EXISTS ONLY public.application_branding DROP CONSTRAINT IF EXISTS "application_branding_logoFileId_fkey";
ALTER TABLE IF EXISTS ONLY public.application_branding DROP CONSTRAINT IF EXISTS "application_branding_faviconFileId_fkey";
DROP INDEX IF EXISTS public.work_schedules_name_key;
DROP INDEX IF EXISTS public.work_schedules_code_key;
DROP INDEX IF EXISTS public.weekly_off_templates_name_key;
DROP INDEX IF EXISTS public.users_username_key;
DROP INDEX IF EXISTS public."users_profileId_key";
DROP INDEX IF EXISTS public.user_types_name_key;
DROP INDEX IF EXISTS public."user_branches_branchId_idx";
DROP INDEX IF EXISTS public."user_activities_userId_key";
DROP INDEX IF EXISTS public.system_configurations_name_key;
DROP INDEX IF EXISTS public."stored_files_storageKey_key";
DROP INDEX IF EXISTS public."stored_files_fileTypeId_idx";
DROP INDEX IF EXISTS public.sites_name_key;
DROP INDEX IF EXISTS public.shifts_name_key;
DROP INDEX IF EXISTS public."sessions_userId_idx";
DROP INDEX IF EXISTS public."sessions_refreshTokenHash_key";
DROP INDEX IF EXISTS public."sessions_familyId_idx";
DROP INDEX IF EXISTS public."sessions_expiresAt_idx";
DROP INDEX IF EXISTS public.salary_templates_name_key;
DROP INDEX IF EXISTS public.roster_patterns_name_key;
DROP INDEX IF EXISTS public."roster_pattern_days_patternId_dayIndex_key";
DROP INDEX IF EXISTS public."roster_entries_employeeId_date_key";
DROP INDEX IF EXISTS public.roles_name_key;
DROP INDEX IF EXISTS public."ramadan_periods_countryCode_startDate_idx";
DROP INDEX IF EXISTS public."profiles_statusId_idx";
DROP INDEX IF EXISTS public."profiles_linkId_key";
DROP INDEX IF EXISTS public.profile_field_rules_scope_key;
DROP INDEX IF EXISTS public."profile_field_rules_countryCode_idx";
DROP INDEX IF EXISTS public."password_reset_tokens_userId_expiresAt_idx";
DROP INDEX IF EXISTS public."password_reset_tokens_tokenHash_key";
DROP INDEX IF EXISTS public."parameters_parameterTypeId_text_key";
DROP INDEX IF EXISTS public."parameters_parameterTypeId_idx";
DROP INDEX IF EXISTS public.parameter_types_name_key;
DROP INDEX IF EXISTS public.overtime_configurations_name_key;
DROP INDEX IF EXISTS public."one_time_login_tokens_tokenHash_key";
DROP INDEX IF EXISTS public."mood_logs_employeeId_date_key";
DROP INDEX IF EXISTS public."module_configurations_moduleKey_key";
DROP INDEX IF EXISTS public.messages_code_key;
DROP INDEX IF EXISTS public."menu_user_type_permissions_userTypeId_menuItemId_key";
DROP INDEX IF EXISTS public."menu_user_overrides_userId_menuItemId_key";
DROP INDEX IF EXISTS public.leave_types_name_key;
DROP INDEX IF EXISTS public.leave_types_code_key;
DROP INDEX IF EXISTS public."leave_transactions_employeeId_leaveTypeId_idx";
DROP INDEX IF EXISTS public."leave_policy_rules_policyId_leaveTypeId_key";
DROP INDEX IF EXISTS public."leave_policies_effectiveFrom_idx";
DROP INDEX IF EXISTS public."leave_policies_countryCode_idx";
DROP INDEX IF EXISTS public."leave_entitlement_runs_employeeId_yearStart_idx";
DROP INDEX IF EXISTS public."leave_entitlement_runs_employeeId_leaveTypeId_yearStart_pol_key";
DROP INDEX IF EXISTS public."leave_credits_employeeId_leaveTypeId_source_sourceRef_key";
DROP INDEX IF EXISTS public."leave_credits_employeeId_leaveTypeId_idx";
DROP INDEX IF EXISTS public."leave_attachments_applicationId_idx";
DROP INDEX IF EXISTS public."leave_attachments_applicationId_fileId_key";
DROP INDEX IF EXISTS public.leave_applications_status_idx;
DROP INDEX IF EXISTS public."leave_applications_employeeId_fromDate_idx";
DROP INDEX IF EXISTS public."leave_allocations_applicationId_idx";
DROP INDEX IF EXISTS public.languages_name_key;
DROP INDEX IF EXISTS public."holidays_calendarId_date_key";
DROP INDEX IF EXISTS public."holiday_calendars_siteId_idx";
DROP INDEX IF EXISTS public.holiday_calendars_name_key;
DROP INDEX IF EXISTS public."form_fields_entityId_idx";
DROP INDEX IF EXISTS public."form_fields_entityId_fieldName_documentTypeId_key";
DROP INDEX IF EXISTS public.form_entities_key_key;
DROP INDEX IF EXISTS public."expiry_alert_logs_documentId_alertWindow_runId_key";
DROP INDEX IF EXISTS public."employees_siteId_idx";
DROP INDEX IF EXISTS public."employees_reportingToId_idx";
DROP INDEX IF EXISTS public."employees_profileId_key";
DROP INDEX IF EXISTS public."employees_personIdNumberHash_idx";
DROP INDEX IF EXISTS public."employees_employeeCode_key";
DROP INDEX IF EXISTS public."employees_branchId_idx";
DROP INDEX IF EXISTS public."employee_work_schedules_employeeId_effectiveFrom_idx";
DROP INDEX IF EXISTS public."employee_weekly_offs_templateId_idx";
DROP INDEX IF EXISTS public."employee_weekly_offs_employeeId_effectiveFrom_idx";
DROP INDEX IF EXISTS public."employee_roster_patterns_employeeId_effectiveFrom_idx";
DROP INDEX IF EXISTS public."employee_profile_sections_employeeId_sectionKey_key";
DROP INDEX IF EXISTS public."employee_holiday_calendars_employeeId_effectiveFrom_idx";
DROP INDEX IF EXISTS public."employee_highlights_employeeId_kind_idx";
DROP INDEX IF EXISTS public."documents_profileId_isActive_idx";
DROP INDEX IF EXISTS public."documents_identityNoHash_idx";
DROP INDEX IF EXISTS public."documents_expiryDate_isActive_idx";
DROP INDEX IF EXISTS public."documents_documentTypeId_idx";
DROP INDEX IF EXISTS public.document_types_name_key;
DROP INDEX IF EXISTS public."document_files_fileId_idx";
DROP INDEX IF EXISTS public."document_files_documentId_fileId_fieldId_key";
DROP INDEX IF EXISTS public."dependants_dependantProfileId_employeeProfileId_key";
DROP INDEX IF EXISTS public."custom_field_values_employeeId_definitionId_key";
DROP INDEX IF EXISTS public."custom_field_definitions_tabKey_idx";
DROP INDEX IF EXISTS public.custom_field_definitions_code_key;
DROP INDEX IF EXISTS public."countries_isoCode_key";
DROP INDEX IF EXISTS public.branches_name_key;
DROP INDEX IF EXISTS public."branches_countryCode_idx";
DROP INDEX IF EXISTS public.branches_code_key;
DROP INDEX IF EXISTS public."audit_logs_entityType_entityId_idx";
DROP INDEX IF EXISTS public."audit_logs_createdAt_idx";
DROP INDEX IF EXISTS public."audit_logs_actorProfileId_idx";
DROP INDEX IF EXISTS public."attendance_status_mappings_countryCode_legacyId_key";
DROP INDEX IF EXISTS public.attendance_regularizations_status_idx;
DROP INDEX IF EXISTS public."attendance_regularizations_employeeId_date_idx";
DROP INDEX IF EXISTS public."attendance_punches_attendanceId_at_idx";
DROP INDEX IF EXISTS public."attendance_policy_assignments_scope_countryCode_idx";
DROP INDEX IF EXISTS public."attendance_policy_assignments_employeeId_idx";
DROP INDEX IF EXISTS public."attendance_policy_assignments_branchId_idx";
DROP INDEX IF EXISTS public.attendance_policies_code_key;
DROP INDEX IF EXISTS public."attendance_group_assignments_siteId_idx";
DROP INDEX IF EXISTS public.attendance_group_assignments_kind_scope_idx;
DROP INDEX IF EXISTS public."attendance_group_assignments_branchId_idx";
DROP INDEX IF EXISTS public."attendance_employeeId_date_key";
DROP INDEX IF EXISTS public.attendance_date_idx;
ALTER TABLE IF EXISTS ONLY public.work_schedules DROP CONSTRAINT IF EXISTS work_schedules_pkey;
ALTER TABLE IF EXISTS ONLY public.weekly_off_templates DROP CONSTRAINT IF EXISTS weekly_off_templates_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.user_types DROP CONSTRAINT IF EXISTS user_types_pkey;
ALTER TABLE IF EXISTS ONLY public.user_branches DROP CONSTRAINT IF EXISTS user_branches_pkey;
ALTER TABLE IF EXISTS ONLY public.user_activities DROP CONSTRAINT IF EXISTS user_activities_pkey;
ALTER TABLE IF EXISTS ONLY public.system_configurations DROP CONSTRAINT IF EXISTS system_configurations_pkey;
ALTER TABLE IF EXISTS ONLY public.stored_files DROP CONSTRAINT IF EXISTS stored_files_pkey;
ALTER TABLE IF EXISTS ONLY public.sites DROP CONSTRAINT IF EXISTS sites_pkey;
ALTER TABLE IF EXISTS ONLY public.shifts DROP CONSTRAINT IF EXISTS shifts_pkey;
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.salary_templates DROP CONSTRAINT IF EXISTS salary_templates_pkey;
ALTER TABLE IF EXISTS ONLY public.roster_patterns DROP CONSTRAINT IF EXISTS roster_patterns_pkey;
ALTER TABLE IF EXISTS ONLY public.roster_pattern_days DROP CONSTRAINT IF EXISTS roster_pattern_days_pkey;
ALTER TABLE IF EXISTS ONLY public.roster_entries DROP CONSTRAINT IF EXISTS roster_entries_pkey;
ALTER TABLE IF EXISTS ONLY public.roles DROP CONSTRAINT IF EXISTS roles_pkey;
ALTER TABLE IF EXISTS ONLY public.ramadan_periods DROP CONSTRAINT IF EXISTS ramadan_periods_pkey;
ALTER TABLE IF EXISTS ONLY public.profiles DROP CONSTRAINT IF EXISTS profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.profile_field_rules DROP CONSTRAINT IF EXISTS profile_field_rules_pkey;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.parameters DROP CONSTRAINT IF EXISTS parameters_pkey;
ALTER TABLE IF EXISTS ONLY public.parameter_types DROP CONSTRAINT IF EXISTS parameter_types_pkey;
ALTER TABLE IF EXISTS ONLY public.overtime_configurations DROP CONSTRAINT IF EXISTS overtime_configurations_pkey;
ALTER TABLE IF EXISTS ONLY public.one_time_login_tokens DROP CONSTRAINT IF EXISTS one_time_login_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.mood_logs DROP CONSTRAINT IF EXISTS mood_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.module_configurations DROP CONSTRAINT IF EXISTS module_configurations_pkey;
ALTER TABLE IF EXISTS ONLY public.messages DROP CONSTRAINT IF EXISTS messages_pkey;
ALTER TABLE IF EXISTS ONLY public.menu_user_type_permissions DROP CONSTRAINT IF EXISTS menu_user_type_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.menu_user_overrides DROP CONSTRAINT IF EXISTS menu_user_overrides_pkey;
ALTER TABLE IF EXISTS ONLY public.menu_items DROP CONSTRAINT IF EXISTS menu_items_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_types DROP CONSTRAINT IF EXISTS leave_types_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_transactions DROP CONSTRAINT IF EXISTS leave_transactions_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_settings DROP CONSTRAINT IF EXISTS leave_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_policy_rules DROP CONSTRAINT IF EXISTS leave_policy_rules_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_policies DROP CONSTRAINT IF EXISTS leave_policies_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_entitlement_runs DROP CONSTRAINT IF EXISTS leave_entitlement_runs_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_credits DROP CONSTRAINT IF EXISTS leave_credits_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_attachments DROP CONSTRAINT IF EXISTS leave_attachments_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_applications DROP CONSTRAINT IF EXISTS leave_applications_pkey;
ALTER TABLE IF EXISTS ONLY public.leave_allocations DROP CONSTRAINT IF EXISTS leave_allocations_pkey;
ALTER TABLE IF EXISTS ONLY public.languages DROP CONSTRAINT IF EXISTS languages_pkey;
ALTER TABLE IF EXISTS ONLY public.holidays DROP CONSTRAINT IF EXISTS holidays_pkey;
ALTER TABLE IF EXISTS ONLY public.holiday_calendars DROP CONSTRAINT IF EXISTS holiday_calendars_pkey;
ALTER TABLE IF EXISTS ONLY public.form_fields DROP CONSTRAINT IF EXISTS form_fields_pkey;
ALTER TABLE IF EXISTS ONLY public.form_entities DROP CONSTRAINT IF EXISTS form_entities_pkey;
ALTER TABLE IF EXISTS ONLY public.expiry_alert_logs DROP CONSTRAINT IF EXISTS expiry_alert_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_work_schedules DROP CONSTRAINT IF EXISTS employee_work_schedules_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_weekly_offs DROP CONSTRAINT IF EXISTS employee_weekly_offs_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_roster_patterns DROP CONSTRAINT IF EXISTS employee_roster_patterns_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_profile_sections DROP CONSTRAINT IF EXISTS employee_profile_sections_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_holiday_calendars DROP CONSTRAINT IF EXISTS employee_holiday_calendars_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_highlights DROP CONSTRAINT IF EXISTS employee_highlights_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_code_sequences DROP CONSTRAINT IF EXISTS employee_code_sequences_pkey;
ALTER TABLE IF EXISTS ONLY public.documents DROP CONSTRAINT IF EXISTS documents_pkey;
ALTER TABLE IF EXISTS ONLY public.document_types DROP CONSTRAINT IF EXISTS document_types_pkey;
ALTER TABLE IF EXISTS ONLY public.document_files DROP CONSTRAINT IF EXISTS document_files_pkey;
ALTER TABLE IF EXISTS ONLY public.dependants DROP CONSTRAINT IF EXISTS dependants_pkey;
ALTER TABLE IF EXISTS ONLY public.custom_field_values DROP CONSTRAINT IF EXISTS custom_field_values_pkey;
ALTER TABLE IF EXISTS ONLY public.custom_field_definitions DROP CONSTRAINT IF EXISTS custom_field_definitions_pkey;
ALTER TABLE IF EXISTS ONLY public.countries DROP CONSTRAINT IF EXISTS countries_pkey;
ALTER TABLE IF EXISTS ONLY public.branches DROP CONSTRAINT IF EXISTS branches_pkey;
ALTER TABLE IF EXISTS ONLY public.audit_logs DROP CONSTRAINT IF EXISTS audit_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_statuses DROP CONSTRAINT IF EXISTS attendance_statuses_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_status_mappings DROP CONSTRAINT IF EXISTS attendance_status_mappings_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_settings DROP CONSTRAINT IF EXISTS attendance_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_regularizations DROP CONSTRAINT IF EXISTS attendance_regularizations_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_punches DROP CONSTRAINT IF EXISTS attendance_punches_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_processing_runs DROP CONSTRAINT IF EXISTS attendance_processing_runs_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_policy_assignments DROP CONSTRAINT IF EXISTS attendance_policy_assignments_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_policies DROP CONSTRAINT IF EXISTS attendance_policies_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance DROP CONSTRAINT IF EXISTS attendance_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_import_logs DROP CONSTRAINT IF EXISTS attendance_import_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.attendance_group_assignments DROP CONSTRAINT IF EXISTS attendance_group_assignments_pkey;
ALTER TABLE IF EXISTS ONLY public.application_branding DROP CONSTRAINT IF EXISTS application_branding_pkey;
ALTER TABLE IF EXISTS ONLY public._prisma_migrations DROP CONSTRAINT IF EXISTS _prisma_migrations_pkey;
ALTER TABLE IF EXISTS public.work_schedules ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.weekly_off_templates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.user_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.user_activities ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.system_configurations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.stored_files ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.sites ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.shifts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.sessions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.salary_templates ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roster_patterns ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roster_pattern_days ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roster_entries ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.roles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.ramadan_periods ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.profiles ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.profile_field_rules ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.password_reset_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.parameters ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.parameter_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.overtime_configurations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.one_time_login_tokens ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.mood_logs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.module_configurations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.messages ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.menu_user_type_permissions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.menu_user_overrides ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.menu_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_transactions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_policy_rules ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_policies ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_entitlement_runs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_credits ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_attachments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_applications ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.leave_allocations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.languages ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.holidays ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.holiday_calendars ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.form_fields ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.form_entities ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.expiry_alert_logs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employees ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_work_schedules ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_weekly_offs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_roster_patterns ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_profile_sections ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_holiday_calendars ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.employee_highlights ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.documents ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.document_types ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.document_files ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.dependants ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.custom_field_values ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.custom_field_definitions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.countries ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.branches ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.audit_logs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_status_mappings ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_regularizations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_punches ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_processing_runs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_policy_assignments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_policies ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_import_logs ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance_group_assignments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attendance ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.work_schedules_id_seq;
DROP TABLE IF EXISTS public.work_schedules;
DROP SEQUENCE IF EXISTS public.weekly_off_templates_id_seq;
DROP TABLE IF EXISTS public.weekly_off_templates;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP SEQUENCE IF EXISTS public.user_types_id_seq;
DROP TABLE IF EXISTS public.user_types;
DROP TABLE IF EXISTS public.user_branches;
DROP SEQUENCE IF EXISTS public.user_activities_id_seq;
DROP TABLE IF EXISTS public.user_activities;
DROP SEQUENCE IF EXISTS public.system_configurations_id_seq;
DROP TABLE IF EXISTS public.system_configurations;
DROP SEQUENCE IF EXISTS public.stored_files_id_seq;
DROP TABLE IF EXISTS public.stored_files;
DROP SEQUENCE IF EXISTS public.sites_id_seq;
DROP TABLE IF EXISTS public.sites;
DROP SEQUENCE IF EXISTS public.shifts_id_seq;
DROP TABLE IF EXISTS public.shifts;
DROP SEQUENCE IF EXISTS public.sessions_id_seq;
DROP TABLE IF EXISTS public.sessions;
DROP SEQUENCE IF EXISTS public.salary_templates_id_seq;
DROP TABLE IF EXISTS public.salary_templates;
DROP SEQUENCE IF EXISTS public.roster_patterns_id_seq;
DROP TABLE IF EXISTS public.roster_patterns;
DROP SEQUENCE IF EXISTS public.roster_pattern_days_id_seq;
DROP TABLE IF EXISTS public.roster_pattern_days;
DROP SEQUENCE IF EXISTS public.roster_entries_id_seq;
DROP TABLE IF EXISTS public.roster_entries;
DROP SEQUENCE IF EXISTS public.roles_id_seq;
DROP TABLE IF EXISTS public.roles;
DROP SEQUENCE IF EXISTS public.ramadan_periods_id_seq;
DROP TABLE IF EXISTS public.ramadan_periods;
DROP SEQUENCE IF EXISTS public.profiles_id_seq;
DROP TABLE IF EXISTS public.profiles;
DROP SEQUENCE IF EXISTS public.profile_field_rules_id_seq;
DROP TABLE IF EXISTS public.profile_field_rules;
DROP SEQUENCE IF EXISTS public.password_reset_tokens_id_seq;
DROP TABLE IF EXISTS public.password_reset_tokens;
DROP SEQUENCE IF EXISTS public.parameters_id_seq;
DROP TABLE IF EXISTS public.parameters;
DROP SEQUENCE IF EXISTS public.parameter_types_id_seq;
DROP TABLE IF EXISTS public.parameter_types;
DROP SEQUENCE IF EXISTS public.overtime_configurations_id_seq;
DROP TABLE IF EXISTS public.overtime_configurations;
DROP SEQUENCE IF EXISTS public.one_time_login_tokens_id_seq;
DROP TABLE IF EXISTS public.one_time_login_tokens;
DROP SEQUENCE IF EXISTS public.mood_logs_id_seq;
DROP TABLE IF EXISTS public.mood_logs;
DROP SEQUENCE IF EXISTS public.module_configurations_id_seq;
DROP TABLE IF EXISTS public.module_configurations;
DROP SEQUENCE IF EXISTS public.messages_id_seq;
DROP TABLE IF EXISTS public.messages;
DROP SEQUENCE IF EXISTS public.menu_user_type_permissions_id_seq;
DROP TABLE IF EXISTS public.menu_user_type_permissions;
DROP SEQUENCE IF EXISTS public.menu_user_overrides_id_seq;
DROP TABLE IF EXISTS public.menu_user_overrides;
DROP SEQUENCE IF EXISTS public.menu_items_id_seq;
DROP TABLE IF EXISTS public.menu_items;
DROP SEQUENCE IF EXISTS public.leave_types_id_seq;
DROP TABLE IF EXISTS public.leave_types;
DROP SEQUENCE IF EXISTS public.leave_transactions_id_seq;
DROP TABLE IF EXISTS public.leave_transactions;
DROP TABLE IF EXISTS public.leave_settings;
DROP SEQUENCE IF EXISTS public.leave_policy_rules_id_seq;
DROP TABLE IF EXISTS public.leave_policy_rules;
DROP SEQUENCE IF EXISTS public.leave_policies_id_seq;
DROP TABLE IF EXISTS public.leave_policies;
DROP SEQUENCE IF EXISTS public.leave_entitlement_runs_id_seq;
DROP TABLE IF EXISTS public.leave_entitlement_runs;
DROP SEQUENCE IF EXISTS public.leave_credits_id_seq;
DROP TABLE IF EXISTS public.leave_credits;
DROP SEQUENCE IF EXISTS public.leave_attachments_id_seq;
DROP TABLE IF EXISTS public.leave_attachments;
DROP SEQUENCE IF EXISTS public.leave_applications_id_seq;
DROP TABLE IF EXISTS public.leave_applications;
DROP SEQUENCE IF EXISTS public.leave_allocations_id_seq;
DROP TABLE IF EXISTS public.leave_allocations;
DROP SEQUENCE IF EXISTS public.languages_id_seq;
DROP TABLE IF EXISTS public.languages;
DROP SEQUENCE IF EXISTS public.holidays_id_seq;
DROP TABLE IF EXISTS public.holidays;
DROP SEQUENCE IF EXISTS public.holiday_calendars_id_seq;
DROP TABLE IF EXISTS public.holiday_calendars;
DROP SEQUENCE IF EXISTS public.form_fields_id_seq;
DROP TABLE IF EXISTS public.form_fields;
DROP SEQUENCE IF EXISTS public.form_entities_id_seq;
DROP TABLE IF EXISTS public.form_entities;
DROP SEQUENCE IF EXISTS public.expiry_alert_logs_id_seq;
DROP TABLE IF EXISTS public.expiry_alert_logs;
DROP SEQUENCE IF EXISTS public.employees_id_seq;
DROP TABLE IF EXISTS public.employees;
DROP SEQUENCE IF EXISTS public.employee_work_schedules_id_seq;
DROP TABLE IF EXISTS public.employee_work_schedules;
DROP SEQUENCE IF EXISTS public.employee_weekly_offs_id_seq;
DROP TABLE IF EXISTS public.employee_weekly_offs;
DROP SEQUENCE IF EXISTS public.employee_roster_patterns_id_seq;
DROP TABLE IF EXISTS public.employee_roster_patterns;
DROP SEQUENCE IF EXISTS public.employee_profile_sections_id_seq;
DROP TABLE IF EXISTS public.employee_profile_sections;
DROP SEQUENCE IF EXISTS public.employee_holiday_calendars_id_seq;
DROP TABLE IF EXISTS public.employee_holiday_calendars;
DROP SEQUENCE IF EXISTS public.employee_highlights_id_seq;
DROP TABLE IF EXISTS public.employee_highlights;
DROP TABLE IF EXISTS public.employee_code_sequences;
DROP SEQUENCE IF EXISTS public.documents_id_seq;
DROP TABLE IF EXISTS public.documents;
DROP SEQUENCE IF EXISTS public.document_types_id_seq;
DROP TABLE IF EXISTS public.document_types;
DROP SEQUENCE IF EXISTS public.document_files_id_seq;
DROP TABLE IF EXISTS public.document_files;
DROP SEQUENCE IF EXISTS public.dependants_id_seq;
DROP TABLE IF EXISTS public.dependants;
DROP SEQUENCE IF EXISTS public.custom_field_values_id_seq;
DROP TABLE IF EXISTS public.custom_field_values;
DROP SEQUENCE IF EXISTS public.custom_field_definitions_id_seq;
DROP TABLE IF EXISTS public.custom_field_definitions;
DROP SEQUENCE IF EXISTS public.countries_id_seq;
DROP TABLE IF EXISTS public.countries;
DROP SEQUENCE IF EXISTS public.branches_id_seq;
DROP TABLE IF EXISTS public.branches;
DROP SEQUENCE IF EXISTS public.audit_logs_id_seq;
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.attendance_statuses;
DROP SEQUENCE IF EXISTS public.attendance_status_mappings_id_seq;
DROP TABLE IF EXISTS public.attendance_status_mappings;
DROP TABLE IF EXISTS public.attendance_settings;
DROP SEQUENCE IF EXISTS public.attendance_regularizations_id_seq;
DROP TABLE IF EXISTS public.attendance_regularizations;
DROP SEQUENCE IF EXISTS public.attendance_punches_id_seq;
DROP TABLE IF EXISTS public.attendance_punches;
DROP SEQUENCE IF EXISTS public.attendance_processing_runs_id_seq;
DROP TABLE IF EXISTS public.attendance_processing_runs;
DROP SEQUENCE IF EXISTS public.attendance_policy_assignments_id_seq;
DROP TABLE IF EXISTS public.attendance_policy_assignments;
DROP SEQUENCE IF EXISTS public.attendance_policies_id_seq;
DROP TABLE IF EXISTS public.attendance_policies;
DROP SEQUENCE IF EXISTS public.attendance_import_logs_id_seq;
DROP TABLE IF EXISTS public.attendance_import_logs;
DROP SEQUENCE IF EXISTS public.attendance_id_seq;
DROP SEQUENCE IF EXISTS public.attendance_group_assignments_id_seq;
DROP TABLE IF EXISTS public.attendance_group_assignments;
DROP TABLE IF EXISTS public.attendance;
DROP TABLE IF EXISTS public.application_branding;
DROP TABLE IF EXISTS public._prisma_migrations;
-- *not* dropping schema, since initdb creates it
--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


--
-- Name: application_branding; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.application_branding (
    id integer DEFAULT 1 NOT NULL,
    "appName" text DEFAULT 'HRMS'::text NOT NULL,
    "logoFileId" bigint,
    "faviconFileId" bigint,
    "primaryColor" text,
    "secondaryColor" text,
    "accentColor" text,
    "loginBrandingText" text,
    "footerText" text,
    "updatedByProfileId" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: attendance; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance (
    id bigint NOT NULL,
    "employeeId" integer NOT NULL,
    date date NOT NULL,
    "shiftId" integer,
    "policyId" integer,
    "policyVersion" integer,
    "statusCode" text NOT NULL,
    "isPresent" boolean DEFAULT false NOT NULL,
    "firstInAt" timestamp(3) with time zone,
    "lastOutAt" timestamp(3) with time zone,
    "lateMinutes" integer DEFAULT 0 NOT NULL,
    "workedMinutes" integer,
    "inIp" text,
    "inCoordinates" text,
    "inAddress" text,
    "outIp" text,
    "outCoordinates" text,
    "outAddress" text,
    source text DEFAULT 'SELF'::text NOT NULL,
    "markedById" integer,
    "markedAt" timestamp(3) with time zone,
    "approvedById" integer,
    "approvedAt" timestamp(3) with time zone,
    "modifiedById" integer,
    "modifiedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    remarks text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "isAutoGenerated" boolean DEFAULT false NOT NULL,
    "leaveApplicationId" integer,
    "overtimeMinutes" integer DEFAULT 0 NOT NULL,
    "requiredMinutes" integer,
    "shortMinutes" integer DEFAULT 0 NOT NULL
);


--
-- Name: attendance_group_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_group_assignments (
    id integer NOT NULL,
    kind text NOT NULL,
    scope text NOT NULL,
    "countryCode" text,
    "branchId" integer,
    "refId" integer NOT NULL,
    "anchorDate" date,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "siteId" integer
);


--
-- Name: attendance_group_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_group_assignments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_group_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_group_assignments_id_seq OWNED BY public.attendance_group_assignments.id;


--
-- Name: attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_id_seq OWNED BY public.attendance.id;


--
-- Name: attendance_import_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_import_logs (
    id integer NOT NULL,
    kind text NOT NULL,
    "fileName" text NOT NULL,
    "totalRows" integer NOT NULL,
    "importedRows" integer NOT NULL,
    "failedRows" integer NOT NULL,
    errors jsonb DEFAULT '[]'::jsonb NOT NULL,
    "createdById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: attendance_import_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_import_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_import_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_import_logs_id_seq OWNED BY public.attendance_import_logs.id;


--
-- Name: attendance_policies; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_policies (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    "lateEnabled" boolean DEFAULT true NOT NULL,
    "halfDayEnabled" boolean DEFAULT true NOT NULL,
    "allowPastDateSelfMarking" boolean DEFAULT false NOT NULL,
    "applyLateRulesToPastDates" boolean DEFAULT false NOT NULL,
    "selfMarkCutoffTime" text,
    "cutoffExemptHr" boolean DEFAULT true NOT NULL,
    "managerEditsOnlyUnapproved" boolean DEFAULT true NOT NULL,
    "useRamadanShiftStart" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL,
    "requiresApproval" boolean DEFAULT true NOT NULL,
    "overtimeAfterMinutes" integer DEFAULT 0 NOT NULL,
    "overtimeEnabled" boolean DEFAULT false NOT NULL,
    "shortHoursEnabled" boolean DEFAULT true NOT NULL,
    "shortHoursGraceMinutes" integer DEFAULT 0 NOT NULL
);


--
-- Name: attendance_policies_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_policies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_policies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_policies_id_seq OWNED BY public.attendance_policies.id;


--
-- Name: attendance_policy_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_policy_assignments (
    id integer NOT NULL,
    "policyId" integer NOT NULL,
    scope text NOT NULL,
    "countryCode" text,
    "branchId" integer,
    "employeeId" integer,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date
);


--
-- Name: attendance_policy_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_policy_assignments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_policy_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_policy_assignments_id_seq OWNED BY public.attendance_policy_assignments.id;


--
-- Name: attendance_processing_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_processing_runs (
    id integer NOT NULL,
    "fromDate" date NOT NULL,
    "toDate" date NOT NULL,
    trigger text NOT NULL,
    "createdDays" integer DEFAULT 0 NOT NULL,
    "updatedDays" integer DEFAULT 0 NOT NULL,
    "skippedDays" integer DEFAULT 0 NOT NULL,
    errors jsonb DEFAULT '[]'::jsonb NOT NULL,
    "startedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "finishedAt" timestamp(3) with time zone,
    "createdById" integer
);


--
-- Name: attendance_processing_runs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_processing_runs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_processing_runs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_processing_runs_id_seq OWNED BY public.attendance_processing_runs.id;


--
-- Name: attendance_punches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_punches (
    id bigint NOT NULL,
    "attendanceId" bigint NOT NULL,
    "punchType" text NOT NULL,
    at timestamp(3) with time zone NOT NULL,
    ip text,
    coordinates text,
    address text,
    source text DEFAULT 'SELF'::text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: attendance_punches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_punches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_punches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_punches_id_seq OWNED BY public.attendance_punches.id;


--
-- Name: attendance_regularizations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_regularizations (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    date date NOT NULL,
    "requestedIn" text,
    "requestedOut" text,
    reason text NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    "decidedById" integer,
    "decidedAt" timestamp(3) with time zone,
    "decisionNote" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: attendance_regularizations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_regularizations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_regularizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_regularizations_id_seq OWNED BY public.attendance_regularizations.id;


--
-- Name: attendance_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_settings (
    id integer DEFAULT 1 NOT NULL,
    "moodEnabled" boolean DEFAULT true NOT NULL,
    "gpsRequirement" text DEFAULT 'OPTIONAL'::text NOT NULL,
    "addressRequirement" text DEFAULT 'OPTIONAL'::text NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: attendance_status_mappings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_status_mappings (
    id integer NOT NULL,
    "countryCode" text NOT NULL,
    "statusCode" text NOT NULL,
    "legacyId" integer NOT NULL,
    "legacyName" text NOT NULL
);


--
-- Name: attendance_status_mappings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attendance_status_mappings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_status_mappings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attendance_status_mappings_id_seq OWNED BY public.attendance_status_mappings.id;


--
-- Name: attendance_statuses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance_statuses (
    code text NOT NULL,
    name text NOT NULL,
    color text DEFAULT '#6b7280'::text NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    category text NOT NULL,
    "skipsLateRule" boolean DEFAULT false NOT NULL,
    "clearsPunches" boolean DEFAULT false NOT NULL,
    "managerEditable" boolean DEFAULT false NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs (
    id bigint NOT NULL,
    "actorProfileId" integer,
    action text NOT NULL,
    "entityType" text,
    "entityId" text,
    "ipAddress" text,
    metadata jsonb,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.audit_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.audit_logs_id_seq OWNED BY public.audit_logs.id;


--
-- Name: branches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.branches (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    "countryCode" text,
    timezone text,
    address text,
    city text,
    phone text,
    email text,
    "isActive" boolean DEFAULT true NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL,
    "employeeCodePrefix" text
);


--
-- Name: branches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.branches_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: branches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.branches_id_seq OWNED BY public.branches.id;


--
-- Name: countries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.countries (
    id integer NOT NULL,
    "isoCode" text NOT NULL,
    name text NOT NULL,
    "currencyCode" text NOT NULL,
    "defaultTimezone" text NOT NULL,
    "defaultLanguage" text NOT NULL,
    "dateFormat" text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: countries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.countries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: countries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.countries_id_seq OWNED BY public.countries.id;


--
-- Name: custom_field_definitions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.custom_field_definitions (
    id integer NOT NULL,
    code text NOT NULL,
    label text NOT NULL,
    "tabKey" text NOT NULL,
    "sectionName" text NOT NULL,
    "fieldType" text NOT NULL,
    options jsonb DEFAULT '[]'::jsonb NOT NULL,
    "countryCode" text DEFAULT 'ALL'::text NOT NULL,
    "isRequired" boolean DEFAULT false NOT NULL,
    "isSensitive" boolean DEFAULT false NOT NULL,
    "helpText" text,
    "isActive" boolean DEFAULT true NOT NULL,
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "createdByProfileId" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    placeholder text
);


--
-- Name: custom_field_definitions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.custom_field_definitions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: custom_field_definitions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.custom_field_definitions_id_seq OWNED BY public.custom_field_definitions.id;


--
-- Name: custom_field_values; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.custom_field_values (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "definitionId" integer NOT NULL,
    value jsonb NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: custom_field_values_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.custom_field_values_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: custom_field_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.custom_field_values_id_seq OWNED BY public.custom_field_values.id;


--
-- Name: dependants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dependants (
    id integer NOT NULL,
    "dependantProfileId" integer NOT NULL,
    "employeeProfileId" integer NOT NULL,
    "relationTypeId" integer
);


--
-- Name: dependants_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dependants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dependants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dependants_id_seq OWNED BY public.dependants.id;


--
-- Name: document_files; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document_files (
    id bigint NOT NULL,
    "documentId" bigint NOT NULL,
    "fileId" bigint NOT NULL,
    "fieldId" integer,
    "isCurrent" boolean DEFAULT true NOT NULL,
    "uploadedById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: document_files_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_files_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_files_id_seq OWNED BY public.document_files.id;


--
-- Name: document_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document_types (
    id integer NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "hasExpiry" boolean DEFAULT false NOT NULL,
    "countryCodes" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "allowMultiple" boolean DEFAULT true NOT NULL
);


--
-- Name: document_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_types_id_seq OWNED BY public.document_types.id;


--
-- Name: documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documents (
    id bigint NOT NULL,
    "documentTypeId" integer NOT NULL,
    "profileId" integer NOT NULL,
    "issueDate" date,
    "expiryDate" date,
    "identityNoEnc" text,
    "identityNoHash" text,
    "documentTitle" text,
    remarks text,
    "isActive" boolean DEFAULT true NOT NULL,
    "isSelf" boolean DEFAULT true NOT NULL,
    "companyId" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdById" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.documents_id_seq OWNED BY public.documents.id;


--
-- Name: employee_code_sequences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_code_sequences (
    "parameterId" integer NOT NULL,
    "lastNumber" integer DEFAULT 0 NOT NULL
);


--
-- Name: employee_highlights; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_highlights (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    kind text NOT NULL,
    title text NOT NULL,
    detail text,
    tag text,
    "eventDate" date,
    current integer,
    target integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: employee_highlights_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_highlights_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_highlights_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_highlights_id_seq OWNED BY public.employee_highlights.id;


--
-- Name: employee_holiday_calendars; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_holiday_calendars (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "calendarId" integer NOT NULL,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date
);


--
-- Name: employee_holiday_calendars_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_holiday_calendars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_holiday_calendars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_holiday_calendars_id_seq OWNED BY public.employee_holiday_calendars.id;


--
-- Name: employee_profile_sections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_profile_sections (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "sectionKey" text NOT NULL,
    data jsonb NOT NULL,
    "updatedByProfileId" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: employee_profile_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_profile_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_profile_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_profile_sections_id_seq OWNED BY public.employee_profile_sections.id;


--
-- Name: employee_roster_patterns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_roster_patterns (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "patternId" integer NOT NULL,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date,
    "anchorDate" date NOT NULL
);


--
-- Name: employee_roster_patterns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_roster_patterns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_roster_patterns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_roster_patterns_id_seq OWNED BY public.employee_roster_patterns.id;


--
-- Name: employee_weekly_offs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_weekly_offs (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "templateId" integer NOT NULL,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: employee_weekly_offs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_weekly_offs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_weekly_offs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_weekly_offs_id_seq OWNED BY public.employee_weekly_offs.id;


--
-- Name: employee_work_schedules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_work_schedules (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "workScheduleId" integer NOT NULL,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date
);


--
-- Name: employee_work_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employee_work_schedules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_work_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employee_work_schedules_id_seq OWNED BY public.employee_work_schedules.id;


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    "profileId" integer NOT NULL,
    "employeeCode" text NOT NULL,
    "reportingToId" integer,
    "sourceOfHireId" integer,
    "locationId" integer,
    "siteId" integer,
    "employeeStatusId" integer,
    "employeeTypeId" integer,
    "contractTypeId" integer,
    "workPhone" text,
    extension text,
    "workEmail" text,
    "dateOfJoining" timestamp(3) with time zone NOT NULL,
    "dateOfConfirmation" timestamp(3) with time zone,
    "personIdNumberEnc" text,
    "personIdNumberHash" text,
    designation text,
    "shiftId" integer,
    "isActive" boolean DEFAULT true NOT NULL,
    "exitUploadId" integer,
    "isWPSProcessing" boolean,
    "isSalaryProcessing" boolean,
    "isAttendanceProcessing" boolean,
    "companyMobileNo" text,
    "companyLandNo" text,
    "payrollSiteId" integer,
    "isAllowedAdvanceLeave" boolean,
    "branchId" integer
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- Name: expiry_alert_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.expiry_alert_logs (
    id bigint NOT NULL,
    "documentId" bigint NOT NULL,
    "alertWindow" text NOT NULL,
    "sentAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    recipients text NOT NULL,
    "runId" text NOT NULL
);


--
-- Name: expiry_alert_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.expiry_alert_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: expiry_alert_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.expiry_alert_logs_id_seq OWNED BY public.expiry_alert_logs.id;


--
-- Name: form_entities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.form_entities (
    id integer NOT NULL,
    name text NOT NULL,
    key text NOT NULL,
    "legacyTableName" text,
    "legacyPrimaryKey" text,
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: form_entities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.form_entities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: form_entities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.form_entities_id_seq OWNED BY public.form_entities.id;


--
-- Name: form_fields; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.form_fields (
    id integer NOT NULL,
    "entityId" integer NOT NULL,
    "fieldName" text NOT NULL,
    "displayName" text NOT NULL,
    "dataTypeId" integer NOT NULL,
    "isMandatory" boolean DEFAULT false NOT NULL,
    "validationRegex" text,
    "isForeignKey" boolean DEFAULT false NOT NULL,
    "foreignEntityId" integer,
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "isGridVisible" boolean DEFAULT true NOT NULL,
    "documentTypeId" integer,
    config jsonb
);


--
-- Name: form_fields_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.form_fields_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: form_fields_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.form_fields_id_seq OWNED BY public.form_fields.id;


--
-- Name: holiday_calendars; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.holiday_calendars (
    id integer NOT NULL,
    name text NOT NULL,
    scope text NOT NULL,
    "countryCode" text,
    "branchId" integer,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL,
    "siteId" integer
);


--
-- Name: holiday_calendars_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.holiday_calendars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: holiday_calendars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.holiday_calendars_id_seq OWNED BY public.holiday_calendars.id;


--
-- Name: holidays; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.holidays (
    id integer NOT NULL,
    "calendarId" integer NOT NULL,
    date date NOT NULL,
    name text NOT NULL,
    "holidayType" text DEFAULT 'PUBLIC'::text NOT NULL,
    "endDate" date
);


--
-- Name: holidays_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.holidays_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: holidays_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.holidays_id_seq OWNED BY public.holidays.id;


--
-- Name: languages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.languages (
    id integer NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: languages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.languages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: languages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.languages_id_seq OWNED BY public.languages.id;


--
-- Name: leave_allocations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_allocations (
    id integer NOT NULL,
    "applicationId" integer NOT NULL,
    "creditId" integer NOT NULL,
    days numeric(6,2) NOT NULL
);


--
-- Name: leave_allocations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_allocations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_allocations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_allocations_id_seq OWNED BY public.leave_allocations.id;


--
-- Name: leave_applications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_applications (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "leaveTypeId" integer NOT NULL,
    "fromDate" date NOT NULL,
    "toDate" date NOT NULL,
    "halfDayPart" text,
    "requestedDays" numeric(6,2) NOT NULL,
    "sandwichDays" numeric(6,2) DEFAULT 0 NOT NULL,
    "totalDays" numeric(6,2) NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    reason text,
    calculation jsonb DEFAULT '[]'::jsonb NOT NULL,
    "decidedById" integer,
    "decidedAt" timestamp(3) with time zone,
    "decisionNote" text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "eventDate" date,
    "attachmentFileId" bigint,
    variant text,
    "managerDecidedById" integer,
    "managerDecidedAt" timestamp(3) with time zone,
    "managerNote" text
);


--
-- Name: leave_applications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_applications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_applications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_applications_id_seq OWNED BY public.leave_applications.id;


--
-- Name: leave_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_attachments (
    id bigint NOT NULL,
    "applicationId" integer NOT NULL,
    "fileId" bigint NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: leave_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_attachments_id_seq OWNED BY public.leave_attachments.id;


--
-- Name: leave_credits; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_credits (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "leaveTypeId" integer NOT NULL,
    quantity numeric(6,2) NOT NULL,
    remaining numeric(6,2) NOT NULL,
    "creditedOn" date NOT NULL,
    "expiresOn" date,
    source text NOT NULL,
    "sourceRef" text,
    note text,
    "createdById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: leave_credits_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_credits_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_credits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_credits_id_seq OWNED BY public.leave_credits.id;


--
-- Name: leave_entitlement_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_entitlement_runs (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "leaveTypeId" integer NOT NULL,
    "policyId" integer NOT NULL,
    "yearStart" date NOT NULL,
    input jsonb NOT NULL,
    "rawDays" numeric(8,4) NOT NULL,
    quantity numeric(6,2) NOT NULL,
    lines jsonb DEFAULT '[]'::jsonb NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: leave_entitlement_runs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_entitlement_runs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_entitlement_runs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_entitlement_runs_id_seq OWNED BY public.leave_entitlement_runs.id;


--
-- Name: leave_policies; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_policies (
    id integer NOT NULL,
    name text NOT NULL,
    layer text DEFAULT 'COMPANY'::text NOT NULL,
    "countryCode" text,
    "branchId" integer,
    "employeeTypeId" integer,
    "employeeId" integer,
    "effectiveFrom" date NOT NULL,
    "effectiveTo" date,
    priority integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    note text,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdById" integer
);


--
-- Name: leave_policies_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_policies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_policies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_policies_id_seq OWNED BY public.leave_policies.id;


--
-- Name: leave_policy_rules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_policy_rules (
    id integer NOT NULL,
    "policyId" integer NOT NULL,
    "leaveTypeId" integer NOT NULL,
    "annualDays" numeric(6,2) DEFAULT 0 NOT NULL,
    "creditMethod" text DEFAULT 'MONTHLY'::text NOT NULL,
    slabs jsonb DEFAULT '[]'::jsonb NOT NULL,
    "slabTiming" text DEFAULT 'IMMEDIATE'::text NOT NULL,
    "serviceBasis" text DEFAULT 'JOINING_DATE'::text NOT NULL,
    proration text DEFAULT 'COMPLETED_MONTHS'::text NOT NULL,
    "cutoffDay" integer,
    rounding text DEFAULT 'NONE'::text NOT NULL,
    "tieRule" text DEFAULT 'UP'::text NOT NULL,
    "minDays" numeric(6,2),
    "maxDays" numeric(6,2),
    formula text
);


--
-- Name: leave_policy_rules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_policy_rules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_policy_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_policy_rules_id_seq OWNED BY public.leave_policy_rules.id;


--
-- Name: leave_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_settings (
    id integer DEFAULT 1 NOT NULL,
    "sandwichEnabled" boolean DEFAULT false NOT NULL,
    "sandwichWeeklyOffs" boolean DEFAULT true NOT NULL,
    "sandwichHolidays" boolean DEFAULT true NOT NULL,
    "sandwichRequireBothSides" boolean DEFAULT false NOT NULL,
    "leaveYearStartMonth" integer DEFAULT 1 NOT NULL,
    "compOffEnabled" boolean DEFAULT false NOT NULL,
    "compOffCreditDays" numeric(4,2) DEFAULT 1 NOT NULL,
    "compOffExpiryDays" integer DEFAULT 90,
    "compOffMinWorkedMinutes" integer DEFAULT 240 NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: leave_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_transactions (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    "leaveTypeId" integer NOT NULL,
    kind text NOT NULL,
    days numeric(6,2) NOT NULL,
    "applicationId" integer,
    note text,
    "createdById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: leave_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_transactions_id_seq OWNED BY public.leave_transactions.id;


--
-- Name: leave_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.leave_types (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    "isPaid" boolean DEFAULT true NOT NULL,
    "balanceTracking" boolean DEFAULT true NOT NULL,
    accrual text DEFAULT 'NONE'::text NOT NULL,
    "annualDays" numeric(6,2) DEFAULT 0 NOT NULL,
    "allowHalfDay" boolean DEFAULT true NOT NULL,
    "allowNegative" boolean DEFAULT false NOT NULL,
    "requiresDocument" boolean DEFAULT false NOT NULL,
    "documentAfterDays" integer DEFAULT 0 NOT NULL,
    "maxDaysPerRequest" integer,
    "isSandwichEligible" boolean DEFAULT false NOT NULL,
    "isCompOff" boolean DEFAULT false NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "countryCodes" text[] DEFAULT ARRAY[]::text[] NOT NULL,
    "requiresApproval" boolean DEFAULT true NOT NULL,
    "isEncashable" boolean DEFAULT false NOT NULL,
    "excludeWeeklyOffs" boolean DEFAULT true NOT NULL,
    "excludeHolidays" boolean DEFAULT true NOT NULL,
    "resetBalance" boolean DEFAULT true NOT NULL,
    "carryForwardType" text DEFAULT 'NONE'::text NOT NULL,
    "calendarStartMonth" integer,
    "carryForwardRules" jsonb DEFAULT '[]'::jsonb NOT NULL,
    "genderRestriction" text,
    "maxTimesInService" integer,
    "eventWindowMonths" integer,
    "eventLabel" text,
    "payPercent" integer DEFAULT 100 NOT NULL,
    "unlockAfterTypeIds" integer[] DEFAULT ARRAY[]::integer[],
    variants jsonb DEFAULT '[]'::jsonb NOT NULL,
    "variantLabel" text
);


--
-- Name: leave_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.leave_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.leave_types_id_seq OWNED BY public.leave_types.id;


--
-- Name: menu_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.menu_items (
    id integer NOT NULL,
    "parentId" integer,
    name text NOT NULL,
    "pageUrl" text,
    "iconClass" text,
    "displayOrder" integer NOT NULL,
    "isMainMenu" boolean DEFAULT true NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: menu_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.menu_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_items_id_seq OWNED BY public.menu_items.id;


--
-- Name: menu_user_overrides; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.menu_user_overrides (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "menuItemId" integer NOT NULL,
    "isInclude" boolean NOT NULL,
    "pageUrlOverride" text
);


--
-- Name: menu_user_overrides_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.menu_user_overrides_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_user_overrides_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_user_overrides_id_seq OWNED BY public.menu_user_overrides.id;


--
-- Name: menu_user_type_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.menu_user_type_permissions (
    id integer NOT NULL,
    "userTypeId" integer NOT NULL,
    "menuItemId" integer NOT NULL,
    "pageUrlOverride" text,
    "isCreate" boolean DEFAULT false NOT NULL,
    "isEdit" boolean DEFAULT false NOT NULL,
    "isDelete" boolean DEFAULT false NOT NULL
);


--
-- Name: menu_user_type_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.menu_user_type_permissions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_user_type_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_user_type_permissions_id_seq OWNED BY public.menu_user_type_permissions.id;


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id integer NOT NULL,
    code text NOT NULL,
    text text NOT NULL,
    "shortDesc" text,
    "messageTypeId" integer NOT NULL,
    "displayOrder" integer DEFAULT 0 NOT NULL
);


--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: module_configurations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.module_configurations (
    id integer NOT NULL,
    "moduleKey" text NOT NULL,
    name text NOT NULL,
    "isEnabled" boolean DEFAULT false NOT NULL,
    "isImplemented" boolean DEFAULT false NOT NULL,
    "dependsOn" text[] DEFAULT ARRAY[]::text[],
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "updatedByProfileId" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: module_configurations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.module_configurations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: module_configurations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.module_configurations_id_seq OWNED BY public.module_configurations.id;


--
-- Name: mood_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mood_logs (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    date date NOT NULL,
    mood text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: mood_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.mood_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mood_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.mood_logs_id_seq OWNED BY public.mood_logs.id;


--
-- Name: one_time_login_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.one_time_login_tokens (
    id bigint NOT NULL,
    "userId" integer NOT NULL,
    "tokenHash" text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) with time zone NOT NULL,
    "usedAt" timestamp(3) with time zone,
    "usedIp" text
);


--
-- Name: one_time_login_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.one_time_login_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: one_time_login_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.one_time_login_tokens_id_seq OWNED BY public.one_time_login_tokens.id;


--
-- Name: overtime_configurations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.overtime_configurations (
    id integer NOT NULL,
    name text NOT NULL,
    type text NOT NULL,
    "fixedAmount" numeric(12,2),
    "weekdayMultiplier" numeric(6,3),
    "weekendMultiplier" numeric(6,3),
    "isActive" boolean DEFAULT true NOT NULL,
    "createdByProfileId" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: overtime_configurations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.overtime_configurations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: overtime_configurations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.overtime_configurations_id_seq OWNED BY public.overtime_configurations.id;


--
-- Name: parameter_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.parameter_types (
    id integer NOT NULL,
    name text NOT NULL
);


--
-- Name: parameter_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.parameter_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: parameter_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.parameter_types_id_seq OWNED BY public.parameter_types.id;


--
-- Name: parameters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.parameters (
    id integer NOT NULL,
    "parameterTypeId" integer NOT NULL,
    text text NOT NULL,
    "parameterValue" integer,
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "isVisible" boolean DEFAULT true NOT NULL,
    code text
);


--
-- Name: parameters_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.parameters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: parameters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.parameters_id_seq OWNED BY public.parameters.id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    id bigint NOT NULL,
    "userId" integer NOT NULL,
    "tokenHash" text NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) with time zone NOT NULL,
    "usedAt" timestamp(3) with time zone,
    "requestedIp" text,
    "usedIp" text
);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.password_reset_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.password_reset_tokens_id_seq OWNED BY public.password_reset_tokens.id;


--
-- Name: profile_field_rules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profile_field_rules (
    id integer NOT NULL,
    "countryCode" text NOT NULL,
    "sectionKey" text NOT NULL,
    "groupTitle" text DEFAULT ''::text NOT NULL,
    "fieldKey" text DEFAULT ''::text NOT NULL,
    "isVisible" boolean,
    "isRequired" boolean,
    "updatedByProfileId" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: profile_field_rules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.profile_field_rules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: profile_field_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.profile_field_rules_id_seq OWNED BY public.profile_field_rules.id;


--
-- Name: profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profiles (
    id integer NOT NULL,
    "userTypeId" integer,
    "statusId" integer,
    "customerId" integer,
    name text NOT NULL,
    "middleName" text,
    "lastName" text,
    email text,
    "contactNo" text,
    "dateOfBirth" date,
    "maritalStatusId" integer,
    "genderId" integer,
    "motherTongueId" integer,
    "bloodGroupId" integer,
    "nationalityId" integer,
    "visaTypeId" integer,
    "photoFileId" bigint,
    address text,
    "linkId" integer,
    "isSiteAccess" boolean DEFAULT false NOT NULL,
    qualification text,
    "homeCountryAddress" text,
    "homeCountryPhoneNo" text,
    "contractTypeId" integer,
    "dateOfExit" timestamp(3) with time zone,
    "exitReasonCode" integer,
    "exitRemarks" text,
    "dateOfRejoining" timestamp(3) with time zone,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdById" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: profiles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.profiles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: profiles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.profiles_id_seq OWNED BY public.profiles.id;


--
-- Name: ramadan_periods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ramadan_periods (
    id integer NOT NULL,
    "countryCode" text NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date NOT NULL
);


--
-- Name: ramadan_periods_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ramadan_periods_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ramadan_periods_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ramadan_periods_id_seq OWNED BY public.ramadan_periods.id;


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: roster_entries; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roster_entries (
    id integer NOT NULL,
    "employeeId" integer NOT NULL,
    date date NOT NULL,
    "shiftId" integer,
    "isWeeklyOff" boolean DEFAULT false NOT NULL,
    source text DEFAULT 'MANUAL'::text NOT NULL,
    "createdById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: roster_entries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roster_entries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roster_entries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roster_entries_id_seq OWNED BY public.roster_entries.id;


--
-- Name: roster_pattern_days; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roster_pattern_days (
    id integer NOT NULL,
    "patternId" integer NOT NULL,
    "dayIndex" integer NOT NULL,
    "shiftId" integer,
    "isWeeklyOff" boolean DEFAULT false NOT NULL
);


--
-- Name: roster_pattern_days_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roster_pattern_days_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roster_pattern_days_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roster_pattern_days_id_seq OWNED BY public.roster_pattern_days.id;


--
-- Name: roster_patterns; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roster_patterns (
    id integer NOT NULL,
    name text NOT NULL,
    "cycleDays" integer NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: roster_patterns_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roster_patterns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roster_patterns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roster_patterns_id_seq OWNED BY public.roster_patterns.id;


--
-- Name: salary_templates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.salary_templates (
    id integer NOT NULL,
    name text NOT NULL,
    "countryCode" text DEFAULT 'ALL'::text NOT NULL,
    components jsonb NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdByProfileId" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: salary_templates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.salary_templates_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: salary_templates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.salary_templates_id_seq OWNED BY public.salary_templates.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id bigint NOT NULL,
    "userId" integer NOT NULL,
    "refreshTokenHash" text NOT NULL,
    "issuedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "expiresAt" timestamp(3) with time zone NOT NULL,
    "lastUsedAt" timestamp(3) with time zone NOT NULL,
    "rotatedAt" timestamp(3) with time zone,
    "revokedAt" timestamp(3) with time zone,
    "revokedReason" text,
    "ipAddress" text,
    "userAgent" text,
    "familyId" text NOT NULL,
    "familyStartedAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sessions_id_seq OWNED BY public.sessions.id;


--
-- Name: shifts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shifts (
    id integer NOT NULL,
    name text NOT NULL,
    "startTime" time without time zone NOT NULL,
    "endTime" time without time zone NOT NULL,
    "lateMinutes" integer NOT NULL,
    "halfDayMinutes" integer NOT NULL,
    "altStartTime" time without time zone,
    "altEndTime" time without time zone,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdById" integer,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: shifts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shifts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shifts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shifts_id_seq OWNED BY public.shifts.id;


--
-- Name: sites; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sites (
    id integer NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: sites_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sites_id_seq OWNED BY public.sites.id;


--
-- Name: stored_files; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stored_files (
    id bigint NOT NULL,
    "originalName" text NOT NULL,
    "legacyFolderPath" text,
    "storageKey" text NOT NULL,
    "mimeType" text,
    "sizeBytes" bigint,
    sha256 text,
    "fileTypeId" integer,
    "createdById" integer,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL
);


--
-- Name: stored_files_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stored_files_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: stored_files_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stored_files_id_seq OWNED BY public.stored_files.id;


--
-- Name: system_configurations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.system_configurations (
    id integer NOT NULL,
    name text NOT NULL,
    value text,
    "valueDate" date,
    "valueKind" text DEFAULT 'string'::text NOT NULL,
    description text
);


--
-- Name: system_configurations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.system_configurations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: system_configurations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.system_configurations_id_seq OWNED BY public.system_configurations.id;


--
-- Name: user_activities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_activities (
    id integer NOT NULL,
    "userId" integer NOT NULL,
    "lastLoginAt" timestamp(3) with time zone,
    "lastIpUsed" text,
    "passwordChangedAt" timestamp(3) with time zone,
    "isPasswordReset" boolean DEFAULT false NOT NULL,
    "failedLoginAttempts" integer DEFAULT 0 NOT NULL,
    "isLocked" boolean DEFAULT false NOT NULL,
    "failedLoginAttemptAt" timestamp(3) with time zone,
    "lockedUntil" timestamp(3) with time zone
);


--
-- Name: user_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_activities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_activities_id_seq OWNED BY public.user_activities.id;


--
-- Name: user_branches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_branches (
    "userId" integer NOT NULL,
    "branchId" integer NOT NULL
);


--
-- Name: user_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_types (
    id integer NOT NULL,
    name text NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "displayOrder" integer DEFAULT 0 NOT NULL
);


--
-- Name: user_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_types_id_seq OWNED BY public.user_types.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    "profileId" integer NOT NULL,
    "userTypeId" integer NOT NULL,
    username text NOT NULL,
    "passwordHash" text,
    "mustChangePassword" boolean DEFAULT false NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL,
    "allBranches" boolean DEFAULT true NOT NULL,
    "devQuickLogin" boolean DEFAULT false NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: weekly_off_templates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.weekly_off_templates (
    id integer NOT NULL,
    name text NOT NULL,
    days integer[],
    note text,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL,
    rules jsonb DEFAULT '[]'::jsonb NOT NULL
);


--
-- Name: weekly_off_templates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.weekly_off_templates_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: weekly_off_templates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.weekly_off_templates_id_seq OWNED BY public.weekly_off_templates.id;


--
-- Name: work_schedules; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.work_schedules (
    id integer NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    "scheduleType" text NOT NULL,
    "startTime" text,
    "endTime" text,
    "earliestStartTime" text,
    "latestStartTime" text,
    "requiredDailyMinutes" integer NOT NULL,
    "breakMinutes" integer DEFAULT 0 NOT NULL,
    "breakAfterMinutes" integer DEFAULT 0 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) with time zone NOT NULL
);


--
-- Name: work_schedules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.work_schedules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: work_schedules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.work_schedules_id_seq OWNED BY public.work_schedules.id;


--
-- Name: attendance id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance ALTER COLUMN id SET DEFAULT nextval('public.attendance_id_seq'::regclass);


--
-- Name: attendance_group_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_group_assignments ALTER COLUMN id SET DEFAULT nextval('public.attendance_group_assignments_id_seq'::regclass);


--
-- Name: attendance_import_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_import_logs ALTER COLUMN id SET DEFAULT nextval('public.attendance_import_logs_id_seq'::regclass);


--
-- Name: attendance_policies id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policies ALTER COLUMN id SET DEFAULT nextval('public.attendance_policies_id_seq'::regclass);


--
-- Name: attendance_policy_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policy_assignments ALTER COLUMN id SET DEFAULT nextval('public.attendance_policy_assignments_id_seq'::regclass);


--
-- Name: attendance_processing_runs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_processing_runs ALTER COLUMN id SET DEFAULT nextval('public.attendance_processing_runs_id_seq'::regclass);


--
-- Name: attendance_punches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_punches ALTER COLUMN id SET DEFAULT nextval('public.attendance_punches_id_seq'::regclass);


--
-- Name: attendance_regularizations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_regularizations ALTER COLUMN id SET DEFAULT nextval('public.attendance_regularizations_id_seq'::regclass);


--
-- Name: attendance_status_mappings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_status_mappings ALTER COLUMN id SET DEFAULT nextval('public.attendance_status_mappings_id_seq'::regclass);


--
-- Name: audit_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_id_seq'::regclass);


--
-- Name: branches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.branches ALTER COLUMN id SET DEFAULT nextval('public.branches_id_seq'::regclass);


--
-- Name: countries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries ALTER COLUMN id SET DEFAULT nextval('public.countries_id_seq'::regclass);


--
-- Name: custom_field_definitions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_definitions ALTER COLUMN id SET DEFAULT nextval('public.custom_field_definitions_id_seq'::regclass);


--
-- Name: custom_field_values id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_values ALTER COLUMN id SET DEFAULT nextval('public.custom_field_values_id_seq'::regclass);


--
-- Name: dependants id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependants ALTER COLUMN id SET DEFAULT nextval('public.dependants_id_seq'::regclass);


--
-- Name: document_files id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_files ALTER COLUMN id SET DEFAULT nextval('public.document_files_id_seq'::regclass);


--
-- Name: document_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_types ALTER COLUMN id SET DEFAULT nextval('public.document_types_id_seq'::regclass);


--
-- Name: documents id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents ALTER COLUMN id SET DEFAULT nextval('public.documents_id_seq'::regclass);


--
-- Name: employee_highlights id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_highlights ALTER COLUMN id SET DEFAULT nextval('public.employee_highlights_id_seq'::regclass);


--
-- Name: employee_holiday_calendars id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_holiday_calendars ALTER COLUMN id SET DEFAULT nextval('public.employee_holiday_calendars_id_seq'::regclass);


--
-- Name: employee_profile_sections id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_profile_sections ALTER COLUMN id SET DEFAULT nextval('public.employee_profile_sections_id_seq'::regclass);


--
-- Name: employee_roster_patterns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_roster_patterns ALTER COLUMN id SET DEFAULT nextval('public.employee_roster_patterns_id_seq'::regclass);


--
-- Name: employee_weekly_offs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_weekly_offs ALTER COLUMN id SET DEFAULT nextval('public.employee_weekly_offs_id_seq'::regclass);


--
-- Name: employee_work_schedules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_work_schedules ALTER COLUMN id SET DEFAULT nextval('public.employee_work_schedules_id_seq'::regclass);


--
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- Name: expiry_alert_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expiry_alert_logs ALTER COLUMN id SET DEFAULT nextval('public.expiry_alert_logs_id_seq'::regclass);


--
-- Name: form_entities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_entities ALTER COLUMN id SET DEFAULT nextval('public.form_entities_id_seq'::regclass);


--
-- Name: form_fields id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_fields ALTER COLUMN id SET DEFAULT nextval('public.form_fields_id_seq'::regclass);


--
-- Name: holiday_calendars id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holiday_calendars ALTER COLUMN id SET DEFAULT nextval('public.holiday_calendars_id_seq'::regclass);


--
-- Name: holidays id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays ALTER COLUMN id SET DEFAULT nextval('public.holidays_id_seq'::regclass);


--
-- Name: languages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.languages ALTER COLUMN id SET DEFAULT nextval('public.languages_id_seq'::regclass);


--
-- Name: leave_allocations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_allocations ALTER COLUMN id SET DEFAULT nextval('public.leave_allocations_id_seq'::regclass);


--
-- Name: leave_applications id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_applications ALTER COLUMN id SET DEFAULT nextval('public.leave_applications_id_seq'::regclass);


--
-- Name: leave_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_attachments ALTER COLUMN id SET DEFAULT nextval('public.leave_attachments_id_seq'::regclass);


--
-- Name: leave_credits id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_credits ALTER COLUMN id SET DEFAULT nextval('public.leave_credits_id_seq'::regclass);


--
-- Name: leave_entitlement_runs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_entitlement_runs ALTER COLUMN id SET DEFAULT nextval('public.leave_entitlement_runs_id_seq'::regclass);


--
-- Name: leave_policies id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policies ALTER COLUMN id SET DEFAULT nextval('public.leave_policies_id_seq'::regclass);


--
-- Name: leave_policy_rules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policy_rules ALTER COLUMN id SET DEFAULT nextval('public.leave_policy_rules_id_seq'::regclass);


--
-- Name: leave_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_transactions ALTER COLUMN id SET DEFAULT nextval('public.leave_transactions_id_seq'::regclass);


--
-- Name: leave_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_types ALTER COLUMN id SET DEFAULT nextval('public.leave_types_id_seq'::regclass);


--
-- Name: menu_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_items ALTER COLUMN id SET DEFAULT nextval('public.menu_items_id_seq'::regclass);


--
-- Name: menu_user_overrides id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_overrides ALTER COLUMN id SET DEFAULT nextval('public.menu_user_overrides_id_seq'::regclass);


--
-- Name: menu_user_type_permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_type_permissions ALTER COLUMN id SET DEFAULT nextval('public.menu_user_type_permissions_id_seq'::regclass);


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: module_configurations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_configurations ALTER COLUMN id SET DEFAULT nextval('public.module_configurations_id_seq'::regclass);


--
-- Name: mood_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mood_logs ALTER COLUMN id SET DEFAULT nextval('public.mood_logs_id_seq'::regclass);


--
-- Name: one_time_login_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.one_time_login_tokens ALTER COLUMN id SET DEFAULT nextval('public.one_time_login_tokens_id_seq'::regclass);


--
-- Name: overtime_configurations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.overtime_configurations ALTER COLUMN id SET DEFAULT nextval('public.overtime_configurations_id_seq'::regclass);


--
-- Name: parameter_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_types ALTER COLUMN id SET DEFAULT nextval('public.parameter_types_id_seq'::regclass);


--
-- Name: parameters id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameters ALTER COLUMN id SET DEFAULT nextval('public.parameters_id_seq'::regclass);


--
-- Name: password_reset_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN id SET DEFAULT nextval('public.password_reset_tokens_id_seq'::regclass);


--
-- Name: profile_field_rules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profile_field_rules ALTER COLUMN id SET DEFAULT nextval('public.profile_field_rules_id_seq'::regclass);


--
-- Name: profiles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles ALTER COLUMN id SET DEFAULT nextval('public.profiles_id_seq'::regclass);


--
-- Name: ramadan_periods id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ramadan_periods ALTER COLUMN id SET DEFAULT nextval('public.ramadan_periods_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: roster_entries id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_entries ALTER COLUMN id SET DEFAULT nextval('public.roster_entries_id_seq'::regclass);


--
-- Name: roster_pattern_days id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_pattern_days ALTER COLUMN id SET DEFAULT nextval('public.roster_pattern_days_id_seq'::regclass);


--
-- Name: roster_patterns id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_patterns ALTER COLUMN id SET DEFAULT nextval('public.roster_patterns_id_seq'::regclass);


--
-- Name: salary_templates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salary_templates ALTER COLUMN id SET DEFAULT nextval('public.salary_templates_id_seq'::regclass);


--
-- Name: sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions ALTER COLUMN id SET DEFAULT nextval('public.sessions_id_seq'::regclass);


--
-- Name: shifts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shifts ALTER COLUMN id SET DEFAULT nextval('public.shifts_id_seq'::regclass);


--
-- Name: sites id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites ALTER COLUMN id SET DEFAULT nextval('public.sites_id_seq'::regclass);


--
-- Name: stored_files id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_files ALTER COLUMN id SET DEFAULT nextval('public.stored_files_id_seq'::regclass);


--
-- Name: system_configurations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_configurations ALTER COLUMN id SET DEFAULT nextval('public.system_configurations_id_seq'::regclass);


--
-- Name: user_activities id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities ALTER COLUMN id SET DEFAULT nextval('public.user_activities_id_seq'::regclass);


--
-- Name: user_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_types ALTER COLUMN id SET DEFAULT nextval('public.user_types_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: weekly_off_templates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_off_templates ALTER COLUMN id SET DEFAULT nextval('public.weekly_off_templates_id_seq'::regclass);


--
-- Name: work_schedules id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.work_schedules ALTER COLUMN id SET DEFAULT nextval('public.work_schedules_id_seq'::regclass);


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
6611890a-ef22-40f6-acc2-f9d10759e7d7	7ea2cc8c3e9fa3161cb64072ae103fee64922b720bbb0d276cdcbc35f918f72e	2026-11-22 23:51:39.582959+05:30	20261118090000_drop_unused_legacy_tables	\N	\N	2026-11-22 23:51:39.554631+05:30	1
0e556770-62af-4c36-a2a9-beb2aadbb745	67d346e1b5724f66802517922dd6bb125a3a2cecd58b4316aa6d6127b83d23be	2026-11-22 23:51:39.123446+05:30	20261029124942_init	\N	\N	2026-11-22 23:51:38.836738+05:30	1
c4185d59-8974-487e-85bb-3100e4bb8d9f	ebc8c2d2b80da53387054ad4397b6aa3b73e8524a012f798f3a294055924e04c	2026-11-22 23:51:39.238287+05:30	20261114160000_department_parameters	\N	\N	2026-11-22 23:51:39.235751+05:30	1
7464aeee-03aa-4266-adf0-6f255d664aa5	120f61b58ed390d4371146444e56e32988de8d8e7af89e4d1a266149760cf888	2026-11-22 23:51:39.13931+05:30	20261103090000_session_family	\N	\N	2026-11-22 23:51:39.123874+05:30	1
b252cf5f-6b2e-4e0e-b327-b3d814f98cc9	dec065ab65e1ca3ee0f4e18ddd04e914ddf9687928cf3e972a482da22c18e0e8	2026-11-22 23:51:39.16461+05:30	20261111140212_employee_profile_sections	\N	\N	2026-11-22 23:51:39.139816+05:30	1
de4a47f0-4088-4a13-9220-85226731dd68	9d8c5825e821c19e416696119c9a7968e53a7bd719e8f04ffe80ed2d4e33be2a	2026-11-22 23:51:39.458511+05:30	20261115120000_attendance_marking	\N	\N	2026-11-22 23:51:39.37779+05:30	1
9c5f9c67-bfa5-4a8e-a02d-8d02b96dd1fe	89d79f9ad41e6d1ee58fff09e4be2b03fda62ceb841e2f1b9ed4c5f61253e609	2026-11-22 23:51:39.171361+05:30	20261111153814_salary_templates	\N	\N	2026-11-22 23:51:39.165016+05:30	1
5cfe3ca8-e83e-4760-934d-b76496112228	963126ac2ec8f4ca5f2de2ce7ef2d89be4acc81765cf5bbff3d2d572c0fb07b0	2026-11-22 23:51:39.244683+05:30	20261114170000_employee_code_sequences	\N	\N	2026-11-22 23:51:39.2387+05:30	1
3229efdb-32e2-4f29-9bcb-058e750f1054	f1fd0d05c2af2aa02222afa5962214c7f492909b06eb44f58d315287f2d364ab	2026-11-22 23:51:39.177487+05:30	20261113124202_system_application	\N	\N	2026-11-22 23:51:39.171745+05:30	1
eae8dd65-f01d-438b-ac64-6836c0194790	00b8fb314ecfbe8fc186662f4263fc2c2ceff225deb3d6436c31cfa716a5266f	2026-11-22 23:51:39.184207+05:30	20261113124652_application_branding	\N	\N	2026-11-22 23:51:39.177949+05:30	1
daba0ffb-67ea-4a4f-8031-727bd6dd8bd2	dfbe407b6d5f354fd2a48545fcc854805815da61b8773eb66731158c5f680661	2026-11-22 23:51:39.185751+05:30	20261113125114_custom_field_placeholder	\N	\N	2026-11-22 23:51:39.184595+05:30	1
5eded1f7-d0ee-49e8-b04d-7453b5f2c1f5	bb8c3ad5e621fd6f6c29ecd30134b7e2a23257f271422a94ab0d9f860c914bf0	2026-11-22 23:51:39.263236+05:30	20261114190000_branches_departments_to_parameters	\N	\N	2026-11-22 23:51:39.245139+05:30	1
755cb5fc-738b-4382-bfd8-6c5083e3894b	bd4d3c2b56dbacd94f62a8bfb31005059c1b39f21598ac2ce623204df0afc279	2026-11-22 23:51:39.192016+05:30	20261113125903_module_configuration	\N	\N	2026-11-22 23:51:39.186151+05:30	1
9455aa3d-e2e9-4c76-956e-2b8fa8e0078c	bc4a0c3f574432a2888d56b3d31ee38b8bfefbc623e41c4e077cc286918a09af	2026-11-22 23:51:39.194266+05:30	20261114090000_document_type_has_expiry	\N	\N	2026-11-22 23:51:39.192387+05:30	1
059c1767-d7ce-4d17-9034-33656fcd30a7	1293cfeb665829aa02cbaa8a5d7d5123e1784393ba0ad001c84563fb0dea40fc	2026-11-22 23:51:39.202393+05:30	20261114100000_drop_unused_identity_and_legacy_columns	\N	\N	2026-11-22 23:51:39.194661+05:30	1
b7d05866-ab57-473b-86ba-0f93b71cad80	111aac66d94de1e644f9543f1f10d9c31253cac562163b74de2c01992946905f	2026-11-22 23:51:39.26704+05:30	20261114200000_emergency_relationship_parameters	\N	\N	2026-11-22 23:51:39.263724+05:30	1
d6f067db-bf14-412e-9711-802d97a85811	df16406b17aada4f80ca7dda257dd2c6673f2b1774e0986e07dcccaa792d3d31	2026-11-22 23:51:39.209999+05:30	20261114120000_profile_field_rules	\N	\N	2026-11-22 23:51:39.20283+05:30	1
a441c5f1-71a5-4671-8609-2f873d9fe60d	b292b384aeeae552970db8311ec377f144dec25b6c3250a671127d4d5662d264	2026-11-22 23:51:39.21512+05:30	20261114140000_notice_reason_parameters	\N	\N	2026-11-22 23:51:39.21044+05:30	1
6a3e8365-8fcb-47f8-b4ba-a9e5b19abd21	1f50bdbb18d4b31ab4be649a97e504dc776afb839223b8322a5f3e12a508df25	2026-11-22 23:51:39.460365+05:30	20261115130000_attendance_policy_requires_approval	\N	\N	2026-11-22 23:51:39.458961+05:30	1
ded53cf4-2269-4115-92a7-c4505251ecc8	e65accad0a346e094477093eacf39b6532fe2e6b3ec637bfc20b5ecb707dfd55	2026-11-22 23:51:39.235279+05:30	20261114150000_branches	\N	\N	2026-11-22 23:51:39.215636+05:30	1
90135b0e-5b86-4ad1-8c6c-c1edc4c52d3c	2ad8c46eb9e0f44d20b425b687bddf77972972d013e11b3b3eec6737ada947ce	2026-11-22 23:51:39.270033+05:30	20261114210000_profile_dropdown_parameters	\N	\N	2026-11-22 23:51:39.267506+05:30	1
df6b468d-fb35-4e2e-9e38-6ad865d0da6b	9786aecbf12642f797fffa0a9e959b25619000e30d357dc978fab9ada5c46f99	2026-11-22 23:51:39.275646+05:30	20261114220000_remaining_profile_dropdowns	\N	\N	2026-11-22 23:51:39.27043+05:30	1
bb2de192-01c9-4e1e-84af-59dc91c59089	4e33127057bf9306abb8a4d1d93929e935a18a6cec3e74636a797eac1a32127f	2026-11-22 23:51:39.637871+05:30	20261123090000_weekly_off_templates	\N	\N	2026-11-22 23:51:39.620739+05:30	1
c5c34b73-13e3-419f-b4b0-a339527858a0	c3e3e9ce7bca6ac4b9b5d0c7a26b25940e63b3f112c95742fa1c66ba373ffc7d	2026-11-22 23:51:39.338553+05:30	20261115090000_attendance_setup	\N	\N	2026-11-22 23:51:39.276105+05:30	1
bddadad5-94ab-4f2c-82eb-b071e624c0ed	6a07dca93476c763390cd5b6b824f7b084d22f23d03bd4a6e0fea234f27ab7b5	2026-11-22 23:51:39.523561+05:30	20261116090000_attendance_processing_and_leave	\N	\N	2026-11-22 23:51:39.460859+05:30	1
db8c60d7-bfa5-4b4b-a5fb-06e682a9e624	a032de068d384c0a3a3d098c48f5f1ef7fe8be5ca09f271638659e6c42b89933	2026-11-22 23:51:39.377152+05:30	20261115100000_realign_id_sequences	\N	\N	2026-11-22 23:51:39.338931+05:30	1
4eb00e44-6021-49de-b52a-79fd267d0039	7ee6b7d1dd91f7f079d967aae1cb628f47b7c4cfb5c8d005937b0350e349f52a	2026-11-22 23:51:39.584811+05:30	20261118100000_document_type_countries_array	\N	\N	2026-11-22 23:51:39.583386+05:30	1
64df75f8-3d59-4f82-83e6-6393a00aa660	c66ce2ac48cbd4089ee05644b581437ec46f73346fc9119b813e8cf8b62dd380	2026-11-22 23:51:39.552333+05:30	20261117090000_leave_policies	\N	\N	2026-11-22 23:51:39.524007+05:30	1
2a505837-ed13-4dcc-b58e-4ad5c546b350	699e7760800035d9dfa669b4670aa237253ab21e2d7057310bdc88422d7b75df	2026-11-22 23:51:39.554271+05:30	20261118090000_document_type_country	\N	\N	2026-11-22 23:51:39.552782+05:30	1
26f75fb4-2bd5-4771-afd4-130b146f7917	2a3885b1b0e33773b2733275bb7bc7bd27293f5e043e71a3563c35a80fa5643b	2026-11-22 23:51:39.615033+05:30	20261120090000_branches_table	\N	\N	2026-11-22 23:51:39.590197+05:30	1
15801789-80de-45d7-bdf3-44688279b6fa	a0c72fe25873828cc59a05ccb61652641d93391dc886b234aa80cf509d61ab02	2026-11-22 23:51:39.586427+05:30	20261118110000_leave_type_countries	\N	\N	2026-11-22 23:51:39.585221+05:30	1
1c0f6b67-8c41-4822-8182-e8e5b9f43049	e80c63946abafe80cd242e58d6bf7552aaa99044afda3305a487984cfc225e86	2026-11-22 23:51:39.620384+05:30	20261122090000_holiday_end_date	\N	\N	2026-11-22 23:51:39.61927+05:30	1
1bb8371d-e029-46a4-825a-3dfd2ab0df18	f03ac6bd4af55ae00bb03bf05378684c20510b595a37c1944b3c7aed61ddde88	2026-11-22 23:51:39.589754+05:30	20261119090000_remove_starter_attendance_policies	\N	\N	2026-11-22 23:51:39.58682+05:30	1
ddf6a130-6af2-4aeb-b9e7-22dd1370d987	5b1bf79e8b31b35bd7c783ad8974d387395c0d2852e8cf022844bc1ee92db68a	2026-11-22 23:51:39.618879+05:30	20261121090000_remove_starter_leave_types	\N	\N	2026-11-22 23:51:39.615471+05:30	1
f3179b22-12aa-43fc-bae2-0c5f245fd89c	78e1fb5712c727cc39933c4e034e07ca7c16fb2777a0a99ef4cbeb95fcd11421	2026-11-22 23:51:39.639612+05:30	20261124090000_weekly_off_rules	\N	\N	2026-11-22 23:51:39.63834+05:30	1
5a41cdd2-bd17-4fdc-8afe-08f1930671f5	46f12fb78bd0bb49583e46a8bdd738bef77923763d9a733e5a276e2f4f260ef1	2026-11-22 23:51:39.643534+05:30	20261125090000_reporting_manager_to_employment	\N	\N	2026-11-22 23:51:39.639992+05:30	1
3fa7ccd3-0dc5-4478-b143-3457da0a3772	fe86567955b0e7635cc4e0a129af3fa74253af47a6e762e46f802d6624433b53	2026-11-22 23:51:39.653864+05:30	20261126090000_attendance_group_assignments	\N	\N	2026-11-22 23:51:39.643977+05:30	1
1d893cdf-e1c3-4c20-9e49-2184a39b75be	c121ff3aa78ac6d6e171027b33f128295dc6bf2a7ce8e93a69665c5b35d818b8	2026-11-22 23:51:39.658359+05:30	20261127090000_holiday_calendar_site	\N	\N	2026-11-22 23:51:39.654298+05:30	1
3223a56f-761d-471b-a3ad-82e62e52de03	fec6afb8b4c3f267fe35f9161cdf9f8851a85d6a8b45abca2c6bb128a065c6fe	2026-11-22 23:51:39.663271+05:30	20261128090000_group_assignment_site	\N	\N	2026-11-22 23:51:39.658785+05:30	1
f6405685-8be6-487f-8e9b-8f59d54c6109	5be6033c114cf3c2998605aad6e4778bb49762e20940dd828705360eee757ef8	2026-11-22 23:51:39.666912+05:30	20261129090000_leave_type_toggles	\N	\N	2026-11-22 23:51:39.663659+05:30	1
10589f91-7211-49b5-9965-bf731bb85b7b	152714baef562ffd942e800e574d64bc0b2fb9c3b246117b13a03c8697c3caad	2026-11-22 23:51:39.669146+05:30	20261130090000_leave_type_reset	\N	\N	2026-11-22 23:51:39.667373+05:30	1
4e1cab34-e5f2-4967-99e2-93fca1a57696	b44f56730a59194e121aec4a081e64e11776853f628d1437f5a6a78c6cb735f5	2026-11-22 23:51:39.671383+05:30	20261201090000_leave_type_calendar_filled	\N	\N	2026-11-22 23:51:39.669546+05:30	1
c110d55f-458f-4184-9275-3f7e2253e1a8	4b138fd91eda36212128c564ba01f8d6164d094b55e3cd8da0280174c6abb709	2026-11-23 00:00:37.371342+05:30	20261202090000_branch_employee_code_prefix	\N	\N	2026-11-23 00:00:37.367616+05:30	1
d36a2358-5883-45b8-8f7d-a0c7926912f5	107120224e3312f4f4d441c35e4e3f0645a8fb45e516216fdd6ae9ef3bf6aecd	2026-11-23 00:34:07.50008+05:30	20261203090000_leave_formula_and_carry_rules	\N	\N	2026-11-23 00:34:07.477018+05:30	1
6de5375c-15be-40e1-baba-3ac7c0a5f9bc	75ad4d2be02bb45b5e686ec26f99fd51662aea01829a80ecdeb2a0d6ed25c3af	2026-11-23 00:42:18.800105+05:30	20261204090000_leave_conditions	\N	\N	2026-11-23 00:42:18.775924+05:30	1
8c2823af-9f16-446e-994f-160747b4db4d	e4045b6e6a8dea582201a19051d53059ca8dd1ffec519275ac60e33dae72ec14	2026-11-23 23:36:19.814944+05:30	20261123090000_overtime_configurations	\N	\N	2026-11-23 23:36:19.741028+05:30	1
a7970c88-9a09-4974-a02f-a4c7c415b074	d153f62a0fe7a75e858d47e4f62eda0610c11fe15e5e1ba4e30780824c5b7426	2026-11-24 00:37:39.456612+05:30	20261205090000_leave_unlock_after	\N	\N	2026-11-24 00:37:39.436919+05:30	1
da1caae0-9df1-42cf-8ddd-316cde48ec94	9e2b08b1ca1f2b49e6dc1e33b811ed5222039ce9b5489856a68681a16ae4582e	2026-11-24 00:52:51.547914+05:30	20261206090000_leave_attachment	\N	\N	2026-11-24 00:52:51.483168+05:30	1
cf914caa-e77e-4c2f-a01b-3f403e87607f	dc8129a5fe27cc6cadfed925093d9c06ea80fd940e184a4a697fc7b6bd56f789	2026-11-24 01:00:25.977388+05:30	20261207090000_leave_variants	\N	\N	2026-11-24 01:00:25.96011+05:30	1
df10f51a-fa0f-4d0a-b83f-2e0e2a71ed2e	db8593e3aaab3b3919f9805dee2e6f1a60f7530e85b78136ff73505a79ddd3db	2026-11-24 14:59:01.661174+05:30	20261125090000_profile_email_from_contact	\N	\N	2026-11-24 14:59:01.612747+05:30	1
4a928eff-cea2-43cc-a381-71dfd7a4655c	bfaecf751b102919416347eb04bdbf8219c17dfdef0427f65a4bfe667b21fc01	2026-11-24 15:30:54.173516+05:30	20261126090000_leave_two_step_approval	\N	\N	2026-11-24 15:30:54.12988+05:30	1
03b1c55a-34fa-46dc-8440-4747129d388e	891d9faf7ca60ce0063ba589377487e0b1eda974201099c85670ea2f4b28a2cc	2026-11-24 14:14:51.419368+05:30	20261208090000_leave_attachments	\N	\N	2026-11-24 14:14:51.101576+05:30	1
e1d87d65-0810-4d04-bb41-2b137fda133d	5fbce2393255445d871309dd55437c05935c57289496808fc950a6f7b617c8d5	2026-12-08 23:18:41.884675+05:30	20261127090000_user_dev_quick_login	\N	\N	2026-12-08 23:18:41.87053+05:30	1
f4cb6217-a05b-4a2c-8371-18ab3e794107	8c4f420799c2891b9e5d481109f7fce25f606dd0b7636ab0150e3103613cb699	2026-12-08 23:18:41.890319+05:30	20261209090000_document_type_allow_multiple	\N	\N	2026-12-08 23:18:41.885994+05:30	1
60d5ff03-0284-42b6-9d97-49884cf17094	64d180b3248e84a8cda7fa89adb6e97bc42bbee927785fa4350d36b306020cfd	2026-12-09 01:38:59.654666+05:30	20261209100000_employee_highlights	\N	\N	2026-12-09 01:38:59.565157+05:30	1
\.


--
-- Data for Name: application_branding; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.application_branding (id, "appName", "logoFileId", "faviconFileId", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText", "updatedByProfileId", "updatedAt") FROM stdin;
1	HRMS	\N	\N	#703d57	#402a2c	#d9b8c4			1	2026-12-08 21:07:53.783+05:30
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance (id, "employeeId", date, "shiftId", "policyId", "policyVersion", "statusCode", "isPresent", "firstInAt", "lastOutAt", "lateMinutes", "workedMinutes", "inIp", "inCoordinates", "inAddress", "outIp", "outCoordinates", "outAddress", source, "markedById", "markedAt", "approvedById", "approvedAt", "modifiedById", "modifiedAt", remarks, "createdAt", "isAutoGenerated", "leaveApplicationId", "overtimeMinutes", "requiredMinutes", "shortMinutes") FROM stdin;
1	6	2026-11-24	11	4	1	HALF_DAY	t	2026-11-24 06:29:15.638+05:30	\N	149	0	::1	19.112165,72.888021	\N	\N	\N	\N	SELF	8	2026-11-24 06:29:15.638+05:30	\N	\N	8	2026-11-24 06:29:15.638+05:30	\N	2026-11-24 06:29:15.916+05:30	f	\N	0	570	0
2	6	2026-12-01	11	4	1	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-02 15:29:44.278+05:30	\N	2026-12-02 15:29:44.278+05:30	\N	2026-12-02 15:29:44.284+05:30	t	1	0	570	0
3	1	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:25:00+05:30	2026-11-26 19:35:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.518+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
4	2	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:27:00+05:30	2026-11-26 19:31:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.521+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
5	4	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:28:00+05:30	2026-11-26 19:32:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.522+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
6	5	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:30:00+05:30	2026-11-26 19:39:00+05:30	0	549	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.523+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
7	6	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:23:00+05:30	2026-11-26 19:35:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.523+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
8	7	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:24:00+05:30	2026-11-26 19:36:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.524+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
9	8	2026-11-26	\N	\N	\N	LATE	t	2026-11-26 10:55:00+05:30	2026-11-26 19:32:00+05:30	25	517	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.525+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
10	9	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:27:00+05:30	2026-11-26 19:33:00+05:30	0	546	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.525+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
11	10	2026-11-26	\N	\N	\N	PRESENT	t	2026-11-26 10:29:00+05:30	2026-11-26 19:40:00+05:30	0	551	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.526+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
12	1	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:28:00+05:30	2026-11-27 19:32:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.527+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
13	2	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:30:00+05:30	2026-11-27 19:39:00+05:30	0	549	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.527+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
14	4	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:23:00+05:30	2026-11-27 19:35:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.528+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
15	5	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:24:00+05:30	2026-11-27 19:36:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.528+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
16	6	2026-11-27	\N	\N	\N	LATE	t	2026-11-27 10:55:00+05:30	2026-11-27 19:32:00+05:30	25	517	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.529+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
17	7	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:27:00+05:30	2026-11-27 19:33:00+05:30	0	546	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.529+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
18	8	2026-11-27	\N	\N	\N	PRESENT	t	2026-11-27 10:29:00+05:30	2026-11-27 19:40:00+05:30	0	551	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.53+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
19	9	2026-11-27	\N	\N	\N	ABSENT	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.53+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
20	10	2026-11-27	\N	\N	\N	LATE	t	2026-11-27 10:49:00+05:30	2026-11-27 19:37:00+05:30	19	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.531+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
21	1	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:29:00+05:30	2026-11-30 19:40:00+05:30	0	551	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.531+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
22	2	2026-11-30	\N	\N	\N	ABSENT	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.532+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
23	4	2026-11-30	\N	\N	\N	LATE	t	2026-11-30 10:49:00+05:30	2026-11-30 19:37:00+05:30	19	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.532+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
24	5	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:25:00+05:30	2026-11-30 19:33:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.533+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
25	6	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:26:00+05:30	2026-11-30 19:34:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.533+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
26	7	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:28:00+05:30	2026-11-30 19:30:00+05:30	0	542	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.534+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
27	8	2026-11-30	\N	\N	\N	LATE	t	2026-11-30 10:43:00+05:30	2026-11-30 19:31:00+05:30	13	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.534+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
28	9	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:22:00+05:30	2026-11-30 19:38:00+05:30	0	556	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.535+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
29	10	2026-11-30	\N	\N	\N	PRESENT	t	2026-11-30 10:24:00+05:30	2026-11-30 19:34:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.535+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
30	1	2026-12-01	\N	\N	\N	LATE	t	2026-12-01 10:49:00+05:30	2026-12-01 19:37:00+05:30	19	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.536+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
31	2	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:25:00+05:30	2026-12-01 19:33:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.536+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
32	4	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:26:00+05:30	2026-12-01 19:34:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.537+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
33	5	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:28:00+05:30	2026-12-01 19:30:00+05:30	0	542	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.537+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
34	7	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:22:00+05:30	2026-12-01 19:38:00+05:30	0	556	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.538+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
35	8	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:24:00+05:30	2026-12-01 19:34:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.539+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
36	9	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:25:00+05:30	2026-12-01 19:35:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.54+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
37	10	2026-12-01	\N	\N	\N	PRESENT	t	2026-12-01 10:27:00+05:30	2026-12-01 19:31:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.54+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
38	1	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:26:00+05:30	2026-12-02 19:34:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.541+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
39	2	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:28:00+05:30	2026-12-02 19:30:00+05:30	0	542	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.541+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
40	4	2026-12-02	\N	\N	\N	LATE	t	2026-12-02 10:43:00+05:30	2026-12-02 19:31:00+05:30	13	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.542+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
41	5	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:22:00+05:30	2026-12-02 19:38:00+05:30	0	556	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.542+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
42	6	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:24:00+05:30	2026-12-02 19:34:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.543+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
43	7	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:25:00+05:30	2026-12-02 19:35:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.543+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
45	9	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:28:00+05:30	2026-12-02 19:32:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.544+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
46	10	2026-12-02	\N	\N	\N	PRESENT	t	2026-12-02 10:30:00+05:30	2026-12-02 19:39:00+05:30	0	549	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.545+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
47	1	2026-12-03	\N	\N	\N	LATE	t	2026-12-03 10:43:00+05:30	2026-12-03 19:31:00+05:30	13	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.545+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
49	4	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:24:00+05:30	2026-12-03 19:34:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.546+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
50	5	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:25:00+05:30	2026-12-03 19:35:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.547+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
51	6	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:27:00+05:30	2026-12-03 19:31:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.547+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
52	7	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:28:00+05:30	2026-12-03 19:32:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.548+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
53	8	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:30:00+05:30	2026-12-03 19:39:00+05:30	0	549	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.548+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
55	10	2026-12-03	\N	\N	\N	PRESENT	t	2026-12-03 10:24:00+05:30	2026-12-03 19:36:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.551+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
56	1	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:24:00+05:30	2026-12-04 19:34:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.551+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
57	2	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:25:00+05:30	2026-12-04 19:35:00+05:30	0	550	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.552+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
58	4	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:27:00+05:30	2026-12-04 19:31:00+05:30	0	544	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.552+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
60	6	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:30:00+05:30	2026-12-04 19:39:00+05:30	0	549	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.553+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
61	7	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:23:00+05:30	2026-12-04 19:35:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.554+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
62	8	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:24:00+05:30	2026-12-04 19:36:00+05:30	0	552	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.555+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
63	9	2026-12-04	\N	\N	\N	LATE	t	2026-12-04 10:55:00+05:30	2026-12-04 19:32:00+05:30	25	517	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.555+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
64	10	2026-12-04	\N	\N	\N	PRESENT	t	2026-12-04 10:27:00+05:30	2026-12-04 19:33:00+05:30	0	546	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.556+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
69	6	2026-12-07	\N	\N	\N	ABSENT	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.558+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
74	1	2026-12-08	\N	\N	\N	PRESENT	t	2026-12-08 10:27:00+05:30	2026-12-08 19:33:00+05:30	0	546	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.561+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
76	4	2026-12-08	\N	\N	\N	ABSENT	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.562+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
78	6	2026-12-08	\N	\N	\N	PRESENT	t	2026-12-08 10:25:00+05:30	2026-12-08 19:33:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.563+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
79	7	2026-12-08	\N	\N	\N	PRESENT	t	2026-12-08 10:26:00+05:30	2026-12-08 19:34:00+05:30	0	548	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.563+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
81	9	2026-12-08	\N	\N	\N	LATE	t	2026-12-08 10:43:00+05:30	2026-12-08 19:31:00+05:30	13	528	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.564+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
82	10	2026-12-08	\N	\N	\N	PRESENT	t	2026-12-08 10:22:00+05:30	2026-12-08 19:38:00+05:30	0	556	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.564+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
83	1	2026-12-09	\N	\N	\N	PRESENT	t	2026-12-09 10:30:00+05:30	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
84	2	2026-12-09	\N	\N	\N	LATE	t	2026-12-09 10:49:00+05:30	\N	19	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
85	4	2026-12-09	\N	\N	\N	PRESENT	t	2026-12-09 10:25:00+05:30	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
86	5	2026-12-09	\N	\N	\N	PRESENT	t	2026-12-09 10:26:00+05:30	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
87	7	2026-12-09	\N	\N	\N	LATE	t	2026-12-09 10:43:00+05:30	\N	13	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
88	8	2026-12-09	\N	\N	\N	PRESENT	t	2026-12-09 10:22:00+05:30	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
90	10	2026-12-09	\N	\N	\N	PRESENT	t	2026-12-09 10:25:00+05:30	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
73	10	2026-12-07	\N	4	1	PRESENT	t	2026-12-07 10:28:00+05:30	2026-12-07 19:30:00+05:30	0	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.56+05:30	\N	2026-12-08 20:30:00.314+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	\N	0
91	6	2026-12-06	11	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.358+05:30	\N	2026-12-08 20:30:00.358+05:30	\N	2026-12-08 20:30:00.359+05:30	t	\N	0	570	0
92	2	2026-12-06	9	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.424+05:30	\N	2026-12-08 20:30:00.424+05:30	\N	2026-12-08 20:30:00.425+05:30	t	\N	0	570	0
66	2	2026-12-07	\N	4	1	LATE	t	2026-12-07 10:55:00+05:30	2026-12-07 19:32:00+05:30	25	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.557+05:30	\N	2026-12-08 20:30:00.462+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	570	570
93	8	2026-12-06	9	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.493+05:30	\N	2026-12-08 20:30:00.493+05:30	\N	2026-12-08 20:30:00.493+05:30	t	\N	0	570	0
71	8	2026-12-07	\N	4	1	PRESENT	t	2026-12-07 10:25:00+05:30	2026-12-07 19:33:00+05:30	0	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.559+05:30	\N	2026-12-08 20:30:00.515+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	570	570
94	9	2026-12-06	9	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.533+05:30	\N	2026-12-08 20:30:00.533+05:30	\N	2026-12-08 20:30:00.534+05:30	t	\N	0	570	0
72	9	2026-12-07	\N	4	1	PRESENT	t	2026-12-07 10:26:00+05:30	2026-12-07 19:34:00+05:30	0	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.56+05:30	\N	2026-12-08 20:30:00.553+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	570	570
95	1	2026-12-06	9	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.58+05:30	\N	2026-12-08 20:30:00.58+05:30	\N	2026-12-08 20:30:00.581+05:30	t	\N	0	570	0
65	1	2026-12-07	\N	4	1	PRESENT	t	2026-12-07 10:24:00+05:30	2026-12-07 19:36:00+05:30	0	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.556+05:30	\N	2026-12-08 20:30:00.598+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	570	570
96	4	2026-12-06	11	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.615+05:30	\N	2026-12-08 20:30:00.615+05:30	\N	2026-12-08 20:30:00.616+05:30	t	\N	0	570	0
97	5	2026-12-06	10	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.648+05:30	\N	2026-12-08 20:30:00.648+05:30	\N	2026-12-08 20:30:00.648+05:30	t	\N	0	540	0
68	5	2026-12-07	\N	4	1	PRESENT	t	2026-12-07 10:29:00+05:30	2026-12-07 19:40:00+05:30	0	0	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.558+05:30	\N	2026-12-08 20:30:00.672+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	\N	0	540	540
98	7	2026-12-06	9	4	1	WEEKLY_OFF	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	SYSTEM	\N	\N	\N	2026-12-08 20:30:00.69+05:30	\N	2026-12-08 20:30:00.69+05:30	\N	2026-12-08 20:30:00.691+05:30	t	\N	0	570	0
44	8	2026-12-02	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.544+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	163	0	\N	0
54	9	2026-12-03	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.549+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	164	0	\N	0
48	2	2026-12-03	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.545+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	165	0	\N	0
59	5	2026-12-04	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.553+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	166	0	\N	0
70	7	2026-12-07	\N	4	1	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.559+05:30	\N	2026-12-08 20:30:00.704+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	167	0	570	570
67	4	2026-12-07	\N	4	1	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.557+05:30	\N	2026-12-08 20:30:00.632+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	168	0	570	570
80	8	2026-12-08	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.563+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	169	0	\N	0
75	2	2026-12-08	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.561+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	170	0	\N	0
77	5	2026-12-08	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	2026-12-09 00:48:49.562+05:30	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	171	0	\N	0
89	9	2026-12-09	\N	\N	\N	ON_LEAVE	f	\N	\N	0	\N	\N	\N	\N	\N	\N	\N	HR	\N	\N	\N	\N	\N	2026-12-09 00:48:49.525+05:30	SAMPLE DATA	2026-12-09 00:48:49.525+05:30	f	172	0	\N	0
\.


--
-- Data for Name: attendance_group_assignments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_group_assignments (id, kind, scope, "countryCode", "branchId", "refId", "anchorDate", "effectiveFrom", "effectiveTo", "createdAt", "siteId") FROM stdin;
1	WEEKLY_OFF	COUNTRY	AE	\N	2	\N	2020-01-01	\N	2026-11-25 01:46:13.317+05:30	\N
\.


--
-- Data for Name: attendance_import_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_import_logs (id, kind, "fileName", "totalRows", "importedRows", "failedRows", errors, "createdById", "createdAt") FROM stdin;
1	HOLIDAY	uae-holidays.xlsx	24	24	0	[]	1	2026-11-22 18:23:35.429+05:30
\.


--
-- Data for Name: attendance_policies; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_policies (id, code, name, "isActive", version, "lateEnabled", "halfDayEnabled", "allowPastDateSelfMarking", "applyLateRulesToPastDates", "selfMarkCutoffTime", "cutoffExemptHr", "managerEditsOnlyUnapproved", "useRamadanShiftStart", "createdAt", "updatedAt", "requiresApproval", "overtimeAfterMinutes", "overtimeEnabled", "shortHoursEnabled", "shortHoursGraceMinutes") FROM stdin;
4	EMOVE	EMOVE	t	1	t	t	f	f	11:00	t	t	f	2026-11-23 18:27:14.694+05:30	2026-11-23 18:27:14.694+05:30	f	480	t	t	0
\.


--
-- Data for Name: attendance_policy_assignments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_policy_assignments (id, "policyId", scope, "countryCode", "branchId", "employeeId", "effectiveFrom", "effectiveTo") FROM stdin;
5	4	COUNTRY	AE	\N	\N	2026-11-23	\N
6	4	COUNTRY	IN	\N	\N	2026-11-23	\N
7	4	COUNTRY	NP	\N	\N	2026-11-23	\N
\.


--
-- Data for Name: attendance_processing_runs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_processing_runs (id, "fromDate", "toDate", trigger, "createdDays", "updatedDays", "skippedDays", errors, "startedAt", "finishedAt", "createdById") FROM stdin;
1	2026-12-06	2026-12-07	CRON	8	8	2	[]	2026-12-08 20:30:00.013+05:30	2026-12-08 20:30:00.704+05:30	\N
\.


--
-- Data for Name: attendance_punches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_punches (id, "attendanceId", "punchType", at, ip, coordinates, address, source, "createdAt") FROM stdin;
1	1	IN	2026-11-24 06:29:15.638+05:30	::1	19.112165,72.888021	\N	SELF	2026-11-24 06:29:15.934+05:30
\.


--
-- Data for Name: attendance_regularizations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_regularizations (id, "employeeId", date, "requestedIn", "requestedOut", reason, status, "decidedById", "decidedAt", "decisionNote", "createdAt") FROM stdin;
\.


--
-- Data for Name: attendance_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_settings (id, "moodEnabled", "gpsRequirement", "addressRequirement", "updatedAt") FROM stdin;
1	t	OPTIONAL	OPTIONAL	2026-11-22 23:51:39.455+05:30
\.


--
-- Data for Name: attendance_status_mappings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_status_mappings (id, "countryCode", "statusCode", "legacyId", "legacyName") FROM stdin;
1	AE	ABSENT	177	Absent
2	AE	NOT_APPROVED	178	Not Approved
3	AE	PRESENT	179	Present
4	AE	HOLIDAY	180	Holiday
5	AE	NOT_FOUND_PRESENT	181	Not Found Present
6	AE	WORKED_ON_HOLIDAY	182	Worked on Holiday
7	AE	COMP_OFF_AVAILED	183	Comp off Availed
8	AE	LATE	184	Late
9	AE	HALF_DAY	185	Half Day
10	AE	WEEKLY_OFF	186	Weekly Off
\.


--
-- Data for Name: attendance_statuses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance_statuses (code, name, color, "sortOrder", category, "skipsLateRule", "clearsPunches", "managerEditable", "isActive") FROM stdin;
PRESENT	Present	#16a34a	1	WORK	f	f	f	t
LATE	Late	#d97706	2	WORK	f	f	f	t
HALF_DAY	Half day	#ea580c	3	WORK	t	f	f	t
SHORT_HOURS	Short hours	#ca8a04	4	WORK	f	f	f	t
NOT_APPROVED	Not approved	#6366f1	5	WORK	f	f	t	t
ABSENT	Absent	#dc2626	6	ABSENCE	t	f	f	t
NOT_FOUND_PRESENT	Not found present	#b91c1c	7	ABSENCE	t	f	f	t
ON_LEAVE	On leave	#2563eb	8	LEAVE	t	t	f	t
COMP_OFF_AVAILED	Comp off availed	#0891b2	9	LEAVE	t	t	f	t
HOLIDAY	Holiday	#7c3aed	10	OFF	t	f	f	t
WEEKLY_OFF	Weekly off	#6b7280	11	OFF	t	f	f	t
WORKED_ON_HOLIDAY	Worked on holiday	#9333ea	12	WORK	t	f	f	t
WORKED_ON_WEEKLY_OFF	Worked on weekly off	#8b5cf6	13	WORK	t	f	f	t
\.


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.audit_logs (id, "actorProfileId", action, "entityType", "entityId", "ipAddress", metadata, "createdAt") FROM stdin;
777	\N	TOKEN_REFRESHED	Session	156	::1	{"previousSessionId": "155"}	2026-12-02 15:24:55.75+05:30
778	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "157", "mustChangePassword": false}	2026-12-02 15:29:26.268+05:30
779	1	LEAVE_APPROVED	LeaveApplication	1	::1	{"days": 1}	2026-12-02 15:29:37.98+05:30
780	\N	TOKEN_REFRESHED	Session	158	::1	{"previousSessionId": "156"}	2026-12-02 15:41:04.063+05:30
793	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-02 18:21:51.751+05:30
794	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "170", "mustChangePassword": false}	2026-12-02 18:21:52.841+05:30
797	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-03 12:46:14.184+05:30
798	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "173", "mustChangePassword": false}	2026-12-03 12:46:15.311+05:30
799	\N	TOKEN_REFRESHED	Session	174	::1	{"previousSessionId": "173"}	2026-12-03 13:02:24.228+05:30
800	\N	TOKEN_REFRESHED	Session	175	::1	{"previousSessionId": "174"}	2026-12-03 13:58:30.624+05:30
825	\N	TOKEN_REFRESHED	Session	188	::1	{"previousSessionId": "186"}	2026-12-03 16:44:33.365+05:30
826	\N	TOKEN_REFRESHED	Session	189	::1	{"previousSessionId": "187"}	2026-12-03 16:56:08.784+05:30
827	\N	TOKEN_REFRESHED	Session	190	::1	{"previousSessionId": "188"}	2026-12-03 17:00:34.835+05:30
834	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-07 15:45:07.754+05:30
835	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "197", "mustChangePassword": false}	2026-12-07 15:45:08.986+05:30
836	1	LOGOUT	Session	197	::1	{}	2026-12-07 15:45:55.572+05:30
837	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-07 15:46:00.349+05:30
838	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "198", "mustChangePassword": false}	2026-12-07 15:46:01.209+05:30
840	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-07 15:54:44.786+05:30
841	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "199", "mustChangePassword": false}	2026-12-07 15:54:45.965+05:30
842	8	LOGOUT	Session	199	::1	{}	2026-12-07 16:00:44.378+05:30
849	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["firstName", "lastName", "gender", "maritalStatus", "dateOfBirth", "nationality"], "section": "personal"}	2026-12-07 16:20:03.088+05:30
855	3	LOGOUT	Session	203	::1	{}	2026-12-07 16:33:30.729+05:30
856	\N	TOKEN_REFRESHED	Session	204	::1	{"previousSessionId": "202"}	2026-12-07 16:33:37.08+05:30
781	\N	TOKEN_REFRESHED	Session	159	::1	{"previousSessionId": "158"}	2026-12-02 15:56:19.888+05:30
782	\N	TOKEN_REFRESHED	Session	160	::1	{"previousSessionId": "159"}	2026-12-02 16:12:54.927+05:30
783	\N	TOKEN_REFRESHED	Session	161	::1	{"previousSessionId": "160"}	2026-12-02 16:28:25.189+05:30
795	\N	TOKEN_REFRESHED	Session	171	::1	{"previousSessionId": "170"}	2026-12-02 18:38:03.164+05:30
796	\N	TOKEN_REFRESHED	Session	172	::1	{"previousSessionId": "171"}	2026-12-02 18:54:03.388+05:30
801	\N	TOKEN_REFRESHED	Session	176	::1	{"previousSessionId": "175"}	2026-12-03 14:14:23.677+05:30
828	\N	TOKEN_REFRESHED	Session	191	::1	{"previousSessionId": "189"}	2026-12-03 17:12:04.179+05:30
839	10	LOGOUT	Session	198	::1	{}	2026-12-07 15:54:33.626+05:30
843	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-07 16:00:50.608+05:30
844	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "200", "mustChangePassword": false}	2026-12-07 16:00:51.394+05:30
174	8	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	4	::1	{}	2026-11-24 08:35:15.651+05:30
784	\N	TOKEN_REFRESHED	Session	162	::1	{"previousSessionId": "161"}	2026-12-02 16:45:24.712+05:30
802	\N	TOKEN_REFRESHED	Session	177	::1	{"previousSessionId": "176"}	2026-12-03 14:29:32.879+05:30
829	\N	TOKEN_REFRESHED	Session	192	::1	{"previousSessionId": "190"}	2026-12-03 17:16:34.438+05:30
831	\N	TOKEN_REFRESHED	Session	194	::1	{"previousSessionId": "192"}	2026-12-03 17:32:34.81+05:30
832	\N	TOKEN_REFRESHED	Session	195	::1	{"previousSessionId": "193"}	2026-12-03 17:44:20.502+05:30
833	\N	TOKEN_REFRESHED	Session	196	::1	{"previousSessionId": "194"}	2026-12-03 17:48:33.392+05:30
845	2	EMPLOYEE_CREATED	Employee	2	::1	{"profileId": 3, "employeeCode": "EA-320"}	2026-12-07 16:04:45.881+05:30
119	1	PARAMETER_DELETED	Master	82	::1	{"name": "Plan 1", "type": "Location"}	2026-11-23 18:58:05.222+05:30
120	1	PARAMETER_DELETED	Master	84	::1	{"name": "Plan 4", "type": "Location"}	2026-11-23 18:58:08.32+05:30
121	1	PARAMETER_DELETED	Master	83	::1	{"name": "Plan 2", "type": "Location"}	2026-11-23 18:58:12.122+05:30
122	1	PARAMETER_DELETED	Master	81	::1	{"name": "None", "type": "Location"}	2026-11-23 18:58:16.717+05:30
123	1	PARAMETER_DELETED	Master	85	::1	{"name": "Opted in", "type": "Gender"}	2026-11-23 18:58:24.786+05:30
124	1	PARAMETER_DELETED	Master	86	::1	{"name": "Opted out", "type": "Gender"}	2026-11-23 18:58:27.832+05:30
125	1	PARAMETER_DELETED	Master	39	::1	{"name": "3 months", "type": "ExitReason"}	2026-11-23 18:58:46.014+05:30
126	1	PARAMETER_DELETED	Master	40	::1	{"name": "6 months", "type": "ExitReason"}	2026-11-23 18:58:50.863+05:30
127	1	PARAMETER_DELETED	Master	41	::1	{"name": "1 year", "type": "ExitReason"}	2026-11-23 18:58:53.552+05:30
128	1	PARAMETER_DELETED	Master	73	::1	{"name": "Checking", "type": "Employee Type"}	2026-11-23 18:59:10.129+05:30
129	1	PARAMETER_DELETED	Master	74	::1	{"name": "Savings", "type": "Employee Type"}	2026-11-23 18:59:17.361+05:30
130	1	PARAMETER_CREATED	Master	1933	::1	{"text": "Manual", "type": "Attendance Processing"}	2026-11-23 18:59:48.598+05:30
131	6	LOGIN_SUCCESS	User	3	::1	{"sessionId": "4", "mustChangePassword": true}	2026-11-23 19:00:30.446+05:30
132	6	PASSWORD_CHANGED	User	3	::1	{}	2026-11-23 19:01:21.83+05:30
133	\N	TOKEN_REFRESHED	Session	5	::1	{"previousSessionId": "3"}	2026-11-23 19:03:41.14+05:30
134	\N	TOKEN_REFRESHED	Session	6	::1	{"previousSessionId": "5"}	2026-11-23 19:05:20.124+05:30
135	6	LOGIN_SUCCESS	User	3	::1	{"sessionId": "7", "mustChangePassword": false}	2026-11-23 19:15:00.393+05:30
136	\N	TOKEN_REFRESHED	Session	8	::1	{"previousSessionId": "6"}	2026-11-23 19:19:40.799+05:30
137	\N	TOKEN_REFRESHED	Session	9	::1	{"previousSessionId": "8"}	2026-11-23 19:21:20.121+05:30
138	2	LEAVE_APPLIED	LeaveApplication	2	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-23 19:24:18.265+05:30
139	2	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	2	\N	{}	2026-11-23 19:24:18.332+05:30
140	\N	TOKEN_REFRESHED	Session	10	::1	{"previousSessionId": "7"}	2026-11-23 19:30:03.914+05:30
141	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "11", "mustChangePassword": false}	2026-11-23 19:37:43.751+05:30
142	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-11-23	\N	{"skipped": 0, "credited": 47}	2026-11-23 19:41:33.186+05:30
143	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-11-23	\N	{"skipped": 47, "credited": 0}	2026-11-23 19:41:36.049+05:30
144	\N	TOKEN_REFRESHED	Session	12	::1	{"previousSessionId": "10"}	2026-11-23 19:45:49.876+05:30
145	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "13", "mustChangePassword": false}	2026-11-24 05:55:42.358+05:30
146	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "14", "mustChangePassword": true}	2026-11-24 05:56:56.026+05:30
147	8	PASSWORD_CHANGED	User	4	::1	{}	2026-11-24 05:58:14.446+05:30
148	\N	TOKEN_REFRESHED	Session	15	::1	{"previousSessionId": "13"}	2026-11-24 06:11:43.22+05:30
149	\N	TOKEN_REFRESHED	Session	16	::1	{"previousSessionId": "14"}	2026-11-24 06:13:18.204+05:30
150	\N	TOKEN_REFRESHED	Session	17	::1	{"previousSessionId": "15"}	2026-11-24 06:26:43.332+05:30
151	\N	TOKEN_REFRESHED	Session	18	::1	{"previousSessionId": "16"}	2026-11-24 06:28:49.104+05:30
152	8	ATTENDANCE_IN	Attendance	1	::1	{"date": "2026-11-24", "status": "HALF_DAY"}	2026-11-24 06:29:15.978+05:30
153	1	BRANCH_UPDATED	Branch	19	::1	{}	2026-11-24 06:31:38.765+05:30
154	1	PROFILE_RULES_UPDATED	ProfileFieldRule	AE	::1	{"rules": 1}	2026-11-24 06:34:11.501+05:30
155	\N	TOKEN_REFRESHED	Session	19	::1	{"previousSessionId": "17"}	2026-11-24 06:43:23.072+05:30
156	\N	TOKEN_REFRESHED	Session	20	::1	{"previousSessionId": "18"}	2026-11-24 06:44:18.055+05:30
157	\N	TOKEN_REFRESHED	Session	21	::1	{"previousSessionId": "19"}	2026-11-24 06:59:27.192+05:30
158	\N	TOKEN_REFRESHED	Session	22	::1	{"previousSessionId": "20"}	2026-11-24 07:00:18.183+05:30
159	\N	TOKEN_REFRESHED	Session	23	::1	{"previousSessionId": "21"}	2026-11-24 07:15:28.062+05:30
160	\N	TOKEN_REFRESHED	Session	24	::1	{"previousSessionId": "22"}	2026-11-24 07:16:18.256+05:30
161	1	EMPLOYEE_CREATED	Employee	7	::1	{"profileId": 10, "employeeCode": "EA-316"}	2026-11-24 07:21:53.054+05:30
162	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["employeeCategory", "employmentType", "employmentStatus", "dateOfJoining", "confirmationDate", "rejoiningDate"], "section": "employment"}	2026-11-24 07:21:53.282+05:30
163	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["legalEntityCountry", "department", "designation", "branch", "payrollSite"], "section": "organization"}	2026-11-24 07:21:53.39+05:30
164	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["firstName", "middleName", "lastName", "gender", "nationality"], "section": "personal"}	2026-11-24 07:22:34.528+05:30
165	1	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["dateOfJoining", "rejoiningDate", "employmentType", "confirmationDate", "employeeCategory", "employmentStatus", "reportingManager"], "section": "employment"}	2026-11-24 07:23:08.22+05:30
166	\N	TOKEN_REFRESHED	Session	25	::1	{"previousSessionId": "23"}	2026-11-24 07:30:40.162+05:30
167	\N	TOKEN_REFRESHED	Session	26	::1	{"previousSessionId": "24"}	2026-11-24 07:32:18.088+05:30
168	\N	TOKEN_REFRESHED	Session	27	::1	{"previousSessionId": "25"}	2026-11-24 08:23:22.68+05:30
169	\N	TOKEN_REFRESHED	Session	28	::1	{"previousSessionId": "26"}	2026-11-24 08:23:27.153+05:30
170	8	LEAVE_APPLIED	LeaveApplication	3	::1	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 08:26:07.232+05:30
171	8	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	3	::1	{}	2026-11-24 08:26:07.351+05:30
172	8	LEAVE_CANCELLED	LeaveApplication	3	::1	{}	2026-11-24 08:26:15.232+05:30
173	8	LEAVE_APPLIED	LeaveApplication	4	::1	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 08:35:15.545+05:30
175	\N	TOKEN_REFRESHED	Session	29	::1	{"previousSessionId": "28"}	2026-11-24 08:38:51.742+05:30
176	\N	TOKEN_REFRESHED	Session	30	::1	{"previousSessionId": "27"}	2026-11-24 08:40:54.283+05:30
177	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["loginEnabled", "username", "accessRole", "loginStatus"], "section": "access"}	2026-11-24 08:41:19.176+05:30
178	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "31", "mustChangePassword": false}	2026-11-24 08:57:07.945+05:30
179	1	USER_CREATED	User	5	::1	{"profileId": 10, "userTypeId": 2, "passwordGenerated": true}	2026-11-24 09:02:40.023+05:30
180	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "middleName", "nationality", "officialEmail", "personalEmail"], "section": "personal"}	2026-11-24 09:04:06.926+05:30
181	\N	TOKEN_REFRESHED	Session	32	::1	{"previousSessionId": "31"}	2026-11-24 09:12:21.014+05:30
182	1	ADMIN_PASSWORD_RESET	User	5	::1	{"passwordGenerated": true}	2026-11-24 09:13:47.449+05:30
183	1	LOGIN_DETAILS_SENT	User	5	::1	{}	2026-11-24 09:13:48.077+05:30
184	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "middleName", "nationality", "officialEmail", "personalEmail"], "section": "personal"}	2026-11-24 09:22:43.693+05:30
185	1	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile"], "section": "personal"}	2026-11-24 09:23:12.483+05:30
186	1	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile"], "section": "personal"}	2026-11-24 09:23:16.454+05:30
187	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "33", "mustChangePassword": false}	2026-11-24 09:30:21.208+05:30
188	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "middleName", "nationality", "officialEmail", "personalEmail"], "section": "personal"}	2026-11-24 09:31:05.715+05:30
189	1	ADMIN_PASSWORD_RESET	User	5	::1	{"passwordGenerated": true}	2026-11-24 09:31:10.292+05:30
190	1	LOGIN_DETAILS_SENT	User	5	::1	{}	2026-11-24 09:31:10.923+05:30
191	1	ADMIN_PASSWORD_RESET	User	5	::1	{"passwordGenerated": true}	2026-11-24 09:32:56.444+05:30
192	1	LOGIN_DETAILS_SENT	User	5	::1	{}	2026-11-24 09:32:57.574+05:30
193	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "34", "mustChangePassword": true}	2026-11-24 09:34:03.669+05:30
194	10	PASSWORD_CHANGED	User	5	::1	{}	2026-11-24 09:34:26.72+05:30
195	10	LEAVE_APPROVED	LeaveApplication	4	::1	{"days": 1}	2026-11-24 09:44:10.933+05:30
196	\N	TOKEN_REFRESHED	Session	35	::1	{"previousSessionId": "33"}	2026-11-24 09:46:21.78+05:30
197	\N	TOKEN_REFRESHED	Session	36	::1	{"previousSessionId": "34"}	2026-11-24 09:50:40.842+05:30
198	1	USER_UPDATED	User	5	::1	{"isActive": true, "branchIds": [19], "allBranches": false}	2026-11-24 10:00:10.571+05:30
199	\N	TOKEN_REFRESHED	Session	37	::1	{"previousSessionId": "35"}	2026-11-24 10:02:21.704+05:30
200	\N	TOKEN_REFRESHED	Session	38	::1	{"previousSessionId": "36"}	2026-11-24 10:06:15.114+05:30
201	1	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["loginEnabled", "loginStatus", "username", "accessRole"], "section": "access"}	2026-11-24 10:14:05.405+05:30
202	1	ADMIN_PASSWORD_RESET	User	2	::1	{"passwordGenerated": true}	2026-11-24 10:14:38.033+05:30
203	1	LOGIN_DETAILS_SENT	User	2	::1	{}	2026-11-24 10:14:38.996+05:30
204	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "39", "mustChangePassword": true}	2026-11-24 10:15:01.844+05:30
205	2	PASSWORD_CHANGED	User	2	::1	{}	2026-11-24 10:15:58.437+05:30
206	\N	TOKEN_REFRESHED	Session	40	::1	{"previousSessionId": "37"}	2026-11-24 10:18:18.1+05:30
207	1	EMPLOYEE_PHOTO_UPLOADED	Employee	7	::1	{"fileId": "4"}	2026-11-24 10:19:21.785+05:30
208	\N	TOKEN_REFRESHED	Session	41	::1	{"previousSessionId": "39"}	2026-11-24 10:31:03.184+05:30
209	\N	TOKEN_REFRESHED	Session	42	::1	{"previousSessionId": "40"}	2026-11-24 10:34:12.166+05:30
210	\N	TOKEN_REFRESHED	Session	43	::1	{"previousSessionId": "38"}	2026-11-24 11:30:37.543+05:30
211	\N	TOKEN_REFRESHED	Session	44	::1	{"previousSessionId": "43"}	2026-11-24 11:53:05.763+05:30
212	\N	TOKEN_REFRESHED	Session	45	::1	{"previousSessionId": "42"}	2026-11-24 11:53:23.204+05:30
213	\N	TOKEN_REFRESHED	Session	46	::1	{"previousSessionId": "41"}	2026-11-24 11:53:37.347+05:30
214	\N	TOKEN_REFRESHED	Session	47	::1	{"previousSessionId": "45"}	2026-11-24 12:09:24.163+05:30
215	\N	TOKEN_REFRESHED	Session	48	::1	{"previousSessionId": "46"}	2026-11-24 12:09:38.036+05:30
216	\N	TOKEN_REFRESHED	Session	49	::1	{"previousSessionId": "47"}	2026-11-24 12:24:53.439+05:30
217	\N	TOKEN_REFRESHED	Session	50	::1	{"previousSessionId": "49"}	2026-11-24 12:40:53.166+05:30
218	\N	TOKEN_REFRESHED	Session	51	::1	{"previousSessionId": "50"}	2026-11-24 12:56:53.034+05:30
219	1	EMPLOYEE_CREATED	Employee	8	::1	{"profileId": 11, "employeeCode": "EA-317"}	2026-11-24 13:01:44.854+05:30
220	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["firstName", "lastName", "gender", "dateOfBirth", "nationality"], "section": "personal"}	2026-11-24 13:01:44.964+05:30
221	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["employeeCategory", "employmentType", "employmentStatus", "dateOfJoining", "confirmationDate", "rejoiningDate", "reportingManager"], "section": "employment"}	2026-11-24 13:01:45.047+05:30
222	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["legalEntityCountry", "department", "designation", "payrollSite", "branch"], "section": "organization"}	2026-11-24 13:01:45.113+05:30
223	1	EMPLOYEE_CREATED	Employee	9	::1	{"profileId": 12, "employeeCode": "EA-318"}	2026-11-24 13:07:17.555+05:30
224	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["firstName", "lastName", "dateOfBirth", "maritalStatus", "gender", "nationality"], "section": "personal"}	2026-11-24 13:07:17.634+05:30
225	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["employeeCategory", "employmentType", "employmentStatus", "confirmationDate", "dateOfJoining", "rejoiningDate", "reportingManager"], "section": "employment"}	2026-11-24 13:07:17.689+05:30
226	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["legalEntityCountry", "branch", "department", "designation", "payrollSite"], "section": "organization"}	2026-11-24 13:07:17.78+05:30
227	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-11-24 13:08:43.391+05:30
228	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["loginEnabled", "username", "accessRole", "loginStatus"], "section": "access"}	2026-11-24 13:09:33.086+05:30
229	1	USER_CREATED	User	6	::1	{"profileId": 12, "userTypeId": 4, "passwordGenerated": true}	2026-11-24 13:09:33.567+05:30
230	\N	TOKEN_REFRESHED	Session	52	::1	{"previousSessionId": "48"}	2026-11-24 13:09:52.764+05:30
231	2	LOGOUT	Session	52	::1	{}	2026-11-24 13:09:57.039+05:30
232	12	LOGIN_SUCCESS	User	6	::1	{"sessionId": "53", "mustChangePassword": true}	2026-11-24 13:10:08.139+05:30
233	12	PASSWORD_CHANGED	User	6	::1	{}	2026-11-24 13:10:20.448+05:30
234	\N	TOKEN_REFRESHED	Session	54	::1	{"previousSessionId": "51"}	2026-11-24 13:12:53.12+05:30
235	\N	TOKEN_REFRESHED	Session	55	::1	{"previousSessionId": "53"}	2026-11-24 13:27:08.025+05:30
236	\N	TOKEN_REFRESHED	Session	56	::1	{"previousSessionId": "54"}	2026-11-24 13:28:53.02+05:30
237	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "57", "mustChangePassword": false}	2026-11-24 18:40:20.14+05:30
238	\N	TOKEN_REFRESHED	Session	58	::1	{"previousSessionId": "57"}	2026-11-24 18:56:34.008+05:30
239	\N	TOKEN_REFRESHED	Session	59	::1	{"previousSessionId": "58"}	2026-11-24 19:12:34.008+05:30
240	\N	TOKEN_REFRESHED	Session	60	::1	{"previousSessionId": "59"}	2026-11-24 19:28:21.105+05:30
241	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-11-24	\N	{"skipped": 47, "credited": 39}	2026-11-24 19:29:59.759+05:30
242	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-11-24	\N	{"skipped": 86, "credited": 0}	2026-11-24 19:30:02.36+05:30
243	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-11-24	\N	{"skipped": 86, "credited": 0}	2026-11-24 19:32:18.178+05:30
244	10	LEAVE_APPLIED	LeaveApplication	5	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 19:38:05.14+05:30
245	2	LEAVE_APPROVED	LeaveApplication	5	\N	{"days": 2}	2026-11-24 19:38:05.308+05:30
246	10	LEAVE_APPLIED	LeaveApplication	6	\N	{"days": 5, "type": "AL", "sandwich": 0}	2026-11-24 19:38:05.43+05:30
247	2	LEAVE_CANCELLED	LeaveApplication	5	\N	{}	2026-11-24 19:38:05.501+05:30
248	10	LEAVE_APPLIED	LeaveApplication	7	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 19:38:17.939+05:30
249	2	LEAVE_APPROVED	LeaveApplication	7	\N	{"days": 2}	2026-11-24 19:38:18.108+05:30
250	2	LEAVE_CANCELLED	LeaveApplication	7	\N	{}	2026-11-24 19:38:18.268+05:30
251	10	LEAVE_APPLIED	LeaveApplication	8	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:18.375+05:30
252	2	LEAVE_REJECTED	LeaveApplication	8	\N	{}	2026-11-24 19:38:18.396+05:30
253	10	LEAVE_APPLIED	LeaveApplication	9	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 19:38:18.474+05:30
254	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	9	\N	{"file": "cert.pdf"}	2026-11-24 19:38:18.507+05:30
255	2	LEAVE_APPROVED	LeaveApplication	9	\N	{"days": 1}	2026-11-24 19:38:18.589+05:30
256	10	LEAVE_APPLIED	LeaveApplication	10	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 19:38:18.638+05:30
257	2	LEAVE_APPROVED	LeaveApplication	10	\N	{"days": 1}	2026-11-24 19:38:18.699+05:30
258	10	LEAVE_APPLIED	LeaveApplication	11	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 19:38:18.845+05:30
259	2	LEAVE_APPROVED	LeaveApplication	11	\N	{"days": 0.5}	2026-11-24 19:38:18.924+05:30
260	10	LEAVE_APPLIED	LeaveApplication	12	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 19:38:18.954+05:30
261	2	LEAVE_APPROVED	LeaveApplication	12	\N	{"days": 1}	2026-11-24 19:38:19.004+05:30
262	10	LEAVE_APPLIED	LeaveApplication	13	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 19:38:19.035+05:30
263	2	LEAVE_APPROVED	LeaveApplication	13	\N	{"days": 1}	2026-11-24 19:38:19.075+05:30
264	11	LEAVE_APPLIED	LeaveApplication	14	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 19:38:19.256+05:30
847	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-07 16:17:50.992+05:30
265	2	LEAVE_APPROVED	LeaveApplication	14	\N	{"days": 1}	2026-11-24 19:38:19.295+05:30
266	11	LEAVE_APPLIED	LeaveApplication	15	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 19:38:19.351+05:30
267	10	LEAVE_APPLIED	LeaveApplication	16	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 19:38:19.404+05:30
268	10	LEAVE_APPLIED	LeaveApplication	17	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 19:38:19.443+05:30
269	2	LEAVE_APPROVED	LeaveApplication	17	\N	{"days": 1}	2026-11-24 19:38:19.482+05:30
270	10	LEAVE_APPLIED	LeaveApplication	18	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 19:38:19.527+05:30
271	2	LEAVE_APPROVED	LeaveApplication	18	\N	{"days": 2}	2026-11-24 19:38:19.555+05:30
272	10	LEAVE_APPLIED	LeaveApplication	19	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 19:38:19.584+05:30
273	10	LEAVE_APPLIED	LeaveApplication	20	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-24 19:38:19.665+05:30
274	10	LEAVE_APPLIED	LeaveApplication	21	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-24 19:38:19.703+05:30
275	2	LEAVE_APPROVED	LeaveApplication	21	\N	{"days": 1}	2026-11-24 19:38:19.745+05:30
276	11	LEAVE_APPLIED	LeaveApplication	22	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:19.78+05:30
277	10	LEAVE_MANAGER_APPROVED	LeaveApplication	22	\N	{}	2026-11-24 19:38:19.799+05:30
278	2	LEAVE_APPROVED	LeaveApplication	22	\N	{"days": 1}	2026-11-24 19:38:19.858+05:30
279	10	LEAVE_APPLIED	LeaveApplication	23	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:19.948+05:30
280	10	LEAVE_APPLIED	LeaveApplication	24	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 19:38:43.867+05:30
281	2	LEAVE_APPROVED	LeaveApplication	24	\N	{"days": 2}	2026-11-24 19:38:44.029+05:30
282	2	LEAVE_CANCELLED	LeaveApplication	24	\N	{}	2026-11-24 19:38:44.201+05:30
283	10	LEAVE_APPLIED	LeaveApplication	25	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:44.283+05:30
284	2	LEAVE_REJECTED	LeaveApplication	25	\N	{}	2026-11-24 19:38:44.307+05:30
285	10	LEAVE_APPLIED	LeaveApplication	26	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 19:38:44.392+05:30
286	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	26	\N	{"file": "cert.pdf"}	2026-11-24 19:38:44.424+05:30
287	2	LEAVE_APPROVED	LeaveApplication	26	\N	{"days": 1}	2026-11-24 19:38:44.471+05:30
288	10	LEAVE_APPLIED	LeaveApplication	27	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 19:38:44.546+05:30
289	2	LEAVE_APPROVED	LeaveApplication	27	\N	{"days": 1}	2026-11-24 19:38:44.627+05:30
290	10	LEAVE_APPLIED	LeaveApplication	28	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 19:38:44.782+05:30
291	2	LEAVE_APPROVED	LeaveApplication	28	\N	{"days": 0.5}	2026-11-24 19:38:44.833+05:30
292	10	LEAVE_APPLIED	LeaveApplication	29	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 19:38:44.879+05:30
293	2	LEAVE_APPROVED	LeaveApplication	29	\N	{"days": 1}	2026-11-24 19:38:44.921+05:30
294	10	LEAVE_APPLIED	LeaveApplication	30	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 19:38:44.957+05:30
298	11	LEAVE_APPLIED	LeaveApplication	32	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 19:38:45.334+05:30
299	10	LEAVE_APPLIED	LeaveApplication	33	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 19:38:45.385+05:30
300	10	LEAVE_APPLIED	LeaveApplication	34	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 19:38:45.421+05:30
301	2	LEAVE_APPROVED	LeaveApplication	34	\N	{"days": 1}	2026-11-24 19:38:45.466+05:30
295	2	LEAVE_APPROVED	LeaveApplication	30	\N	{"days": 1}	2026-11-24 19:38:45.007+05:30
296	11	LEAVE_APPLIED	LeaveApplication	31	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 19:38:45.217+05:30
297	2	LEAVE_APPROVED	LeaveApplication	31	\N	{"days": 1}	2026-11-24 19:38:45.271+05:30
308	11	LEAVE_APPLIED	LeaveApplication	39	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:45.817+05:30
310	2	LEAVE_APPROVED	LeaveApplication	39	\N	{"days": 1}	2026-11-24 19:38:45.899+05:30
302	10	LEAVE_APPLIED	LeaveApplication	35	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 19:38:45.515+05:30
303	2	LEAVE_APPROVED	LeaveApplication	35	\N	{"days": 2}	2026-11-24 19:38:45.55+05:30
304	10	LEAVE_APPLIED	LeaveApplication	36	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 19:38:45.584+05:30
305	10	LEAVE_APPLIED	LeaveApplication	37	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-24 19:38:45.681+05:30
306	10	LEAVE_APPLIED	LeaveApplication	38	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-24 19:38:45.741+05:30
307	2	LEAVE_APPROVED	LeaveApplication	38	\N	{"days": 1}	2026-11-24 19:38:45.785+05:30
309	10	LEAVE_MANAGER_APPROVED	LeaveApplication	39	\N	{}	2026-11-24 19:38:45.832+05:30
311	10	LEAVE_APPLIED	LeaveApplication	40	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:38:45.987+05:30
312	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile"], "section": "personal"}	2026-11-24 19:39:44.518+05:30
313	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile"], "section": "personal"}	2026-11-24 19:39:58.265+05:30
314	1	SHIFT_UPDATED	Master	9	::1	{"changes": {"name": "Abudhabi Office Shift", "endTime": "17:30", "startTime": "08:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:41:28.421+05:30
315	1	SHIFT_UPDATED	Master	9	::1	{"changes": {"name": "Abudhabi Office Shift", "endTime": "17:30", "startTime": "08:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:41:36.596+05:30
316	1	SHIFT_UPDATED	Master	10	::1	{"changes": {"name": "Dubai operations shift", "endTime": "19:00", "startTime": "10:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:41:40.331+05:30
317	1	SHIFT_UPDATED	Master	9	::1	{"changes": {"name": "Abudhabi Office Shift", "endTime": "17:30", "startTime": "08:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:41:48.954+05:30
318	1	SHIFT_UPDATED	Master	11	::1	{"changes": {"name": "Dubai Office shift", "endTime": "17:30", "startTime": "08:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:41:51.205+05:30
319	\N	TOKEN_REFRESHED	Session	61	::1	{"previousSessionId": "60"}	2026-11-24 19:43:25.133+05:30
742	1	BRANCH_DELETED	Branch	21	::1	{}	2026-11-23 18:40:51.722+05:30
320	1	SHIFT_UPDATED	Master	8	::1	{"changes": {"name": "Abudhabi Operation Shift", "endTime": "18:00", "startTime": "09:00", "lateMinutes": 5, "halfDayMinutes": 60}}	2026-11-24 19:47:11.468+05:30
321	10	LEAVE_APPLIED	LeaveApplication	41	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 19:48:32.474+05:30
322	2	LEAVE_APPROVED	LeaveApplication	41	\N	{"days": 2}	2026-11-24 19:48:32.65+05:30
323	2	LEAVE_CANCELLED	LeaveApplication	41	\N	{}	2026-11-24 19:48:32.8+05:30
324	10	LEAVE_APPLIED	LeaveApplication	42	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:48:32.902+05:30
325	2	LEAVE_REJECTED	LeaveApplication	42	\N	{}	2026-11-24 19:48:32.926+05:30
326	10	LEAVE_APPLIED	LeaveApplication	43	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 19:48:33+05:30
327	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	43	\N	{"file": "cert.pdf"}	2026-11-24 19:48:33.044+05:30
328	2	LEAVE_APPROVED	LeaveApplication	43	\N	{"days": 1}	2026-11-24 19:48:33.112+05:30
329	10	LEAVE_APPLIED	LeaveApplication	44	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 19:48:33.159+05:30
330	2	LEAVE_APPROVED	LeaveApplication	44	\N	{"days": 1}	2026-11-24 19:48:33.236+05:30
331	10	LEAVE_APPLIED	LeaveApplication	45	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 19:48:33.381+05:30
332	2	LEAVE_APPROVED	LeaveApplication	45	\N	{"days": 0.5}	2026-11-24 19:48:33.443+05:30
333	10	LEAVE_APPLIED	LeaveApplication	46	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 19:48:33.494+05:30
334	2	LEAVE_APPROVED	LeaveApplication	46	\N	{"days": 1}	2026-11-24 19:48:33.535+05:30
335	10	LEAVE_APPLIED	LeaveApplication	47	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 19:48:33.576+05:30
336	2	LEAVE_APPROVED	LeaveApplication	47	\N	{"days": 1}	2026-11-24 19:48:33.612+05:30
337	11	LEAVE_APPLIED	LeaveApplication	48	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 19:48:33.81+05:30
338	2	LEAVE_APPROVED	LeaveApplication	48	\N	{"days": 1}	2026-11-24 19:48:33.852+05:30
339	11	LEAVE_APPLIED	LeaveApplication	49	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 19:48:33.914+05:30
340	10	LEAVE_APPLIED	LeaveApplication	50	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 19:48:33.966+05:30
341	10	LEAVE_APPLIED	LeaveApplication	51	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 19:48:34.007+05:30
342	2	LEAVE_APPROVED	LeaveApplication	51	\N	{"days": 1}	2026-11-24 19:48:34.062+05:30
343	10	LEAVE_APPLIED	LeaveApplication	52	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 19:48:34.115+05:30
344	2	LEAVE_APPROVED	LeaveApplication	52	\N	{"days": 2}	2026-11-24 19:48:34.155+05:30
345	10	LEAVE_APPLIED	LeaveApplication	53	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 19:48:34.187+05:30
346	10	LEAVE_APPLIED	LeaveApplication	54	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-24 19:48:34.283+05:30
347	10	LEAVE_APPLIED	LeaveApplication	55	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-24 19:48:34.331+05:30
348	2	LEAVE_APPROVED	LeaveApplication	55	\N	{"days": 1}	2026-11-24 19:48:34.374+05:30
349	11	LEAVE_APPLIED	LeaveApplication	56	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:48:34.415+05:30
350	10	LEAVE_MANAGER_APPROVED	LeaveApplication	56	\N	{}	2026-11-24 19:48:34.431+05:30
351	2	LEAVE_APPROVED	LeaveApplication	56	\N	{"days": 1}	2026-11-24 19:48:34.489+05:30
352	10	LEAVE_APPLIED	LeaveApplication	57	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 19:48:34.557+05:30
353	8	LOGIN_FAILED	User	4	::1	{"reason": "invalid_password"}	2026-11-24 19:51:26.606+05:30
354	\N	LOGIN_FAILED	\N	\N	::1	{"reason": "unknown_user", "username": "ea-681"}	2026-11-24 19:51:32.969+05:30
355	\N	LOGIN_FAILED	\N	\N	::1	{"reason": "unknown_user", "username": "ea-681"}	2026-11-24 19:51:40.06+05:30
356	1	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["loginEnabled", "loginStatus", "username", "accessRole"], "section": "access"}	2026-11-24 19:52:14.042+05:30
357	1	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile", "personalEmail"], "section": "personal"}	2026-11-24 19:54:03.05+05:30
358	1	ADMIN_PASSWORD_RESET	User	4	::1	{"passwordGenerated": true}	2026-11-24 19:54:09.371+05:30
359	1	LOGIN_DETAILS_SENT	User	4	::1	{}	2026-11-24 19:54:11.042+05:30
360	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "62", "mustChangePassword": true}	2026-11-24 19:54:37.074+05:30
361	8	PASSWORD_CHANGED	User	4	::1	{}	2026-11-24 19:55:01.758+05:30
362	8	LOGOUT	Session	62	::1	{}	2026-11-24 19:55:16.678+05:30
363	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "63", "mustChangePassword": false}	2026-11-24 19:55:37.104+05:30
364	\N	TOKEN_REFRESHED	Session	64	::1	{"previousSessionId": "61"}	2026-11-24 19:59:29.105+05:30
365	10	LEAVE_APPLIED	LeaveApplication	58	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 20:03:48.114+05:30
366	2	LEAVE_APPROVED	LeaveApplication	58	\N	{"days": 2}	2026-11-24 20:03:48.267+05:30
367	2	LEAVE_CANCELLED	LeaveApplication	58	\N	{}	2026-11-24 20:03:48.412+05:30
368	10	LEAVE_APPLIED	LeaveApplication	59	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:03:48.511+05:30
369	2	LEAVE_REJECTED	LeaveApplication	59	\N	{}	2026-11-24 20:03:48.547+05:30
370	10	LEAVE_APPLIED	LeaveApplication	60	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:03:48.625+05:30
371	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	60	\N	{"file": "cert.pdf"}	2026-11-24 20:03:48.655+05:30
372	2	LEAVE_APPROVED	LeaveApplication	60	\N	{"days": 1}	2026-11-24 20:03:48.737+05:30
373	10	LEAVE_APPLIED	LeaveApplication	61	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:03:48.789+05:30
374	2	LEAVE_APPROVED	LeaveApplication	61	\N	{"days": 1}	2026-11-24 20:03:48.86+05:30
375	11	LEAVE_APPLIED	LeaveApplication	62	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:03:49.033+05:30
376	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	62	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.06+05:30
377	2	LEAVE_APPROVED	LeaveApplication	62	\N	{"days": 1}	2026-11-24 20:03:49.107+05:30
378	11	LEAVE_APPLIED	LeaveApplication	63	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:03:49.181+05:30
379	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	63	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.202+05:30
380	2	LEAVE_APPROVED	LeaveApplication	63	\N	{"days": 1}	2026-11-24 20:03:49.236+05:30
381	11	LEAVE_APPLIED	LeaveApplication	64	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:03:49.32+05:30
382	2	LEAVE_APPROVED	LeaveApplication	64	\N	{"days": 1}	2026-11-24 20:03:49.386+05:30
383	11	LEAVE_APPLIED	LeaveApplication	65	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:03:49.508+05:30
384	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	65	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.519+05:30
385	2	LEAVE_APPROVED	LeaveApplication	65	\N	{"days": 1}	2026-11-24 20:03:49.549+05:30
386	11	LEAVE_APPLIED	LeaveApplication	66	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:03:49.622+05:30
387	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	66	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.637+05:30
388	2	LEAVE_APPROVED	LeaveApplication	66	\N	{"days": 1}	2026-11-24 20:03:49.67+05:30
389	11	LEAVE_APPLIED	LeaveApplication	67	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:03:49.704+05:30
390	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	67	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.715+05:30
391	2	LEAVE_APPROVED	LeaveApplication	67	\N	{"days": 1}	2026-11-24 20:03:49.743+05:30
392	11	LEAVE_APPLIED	LeaveApplication	68	\N	{"days": 1, "type": "ML-UNPAID", "sandwich": 0}	2026-11-24 20:03:49.813+05:30
393	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	68	\N	{"file": "cert.pdf"}	2026-11-24 20:03:49.825+05:30
394	2	LEAVE_APPROVED	LeaveApplication	68	\N	{"days": 1}	2026-11-24 20:03:49.854+05:30
395	10	LEAVE_APPLIED	LeaveApplication	69	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 20:03:49.923+05:30
396	2	LEAVE_APPROVED	LeaveApplication	69	\N	{"days": 0.5}	2026-11-24 20:03:49.959+05:30
397	10	LEAVE_APPLIED	LeaveApplication	70	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 20:03:49.984+05:30
398	2	LEAVE_APPROVED	LeaveApplication	70	\N	{"days": 1}	2026-11-24 20:03:50.012+05:30
399	10	LEAVE_APPLIED	LeaveApplication	71	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 20:03:50.037+05:30
400	2	LEAVE_APPROVED	LeaveApplication	71	\N	{"days": 1}	2026-11-24 20:03:50.066+05:30
401	11	LEAVE_APPLIED	LeaveApplication	72	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 20:03:50.231+05:30
402	2	LEAVE_APPROVED	LeaveApplication	72	\N	{"days": 1}	2026-11-24 20:03:50.265+05:30
403	11	LEAVE_APPLIED	LeaveApplication	73	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 20:03:50.321+05:30
404	10	LEAVE_APPLIED	LeaveApplication	74	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 20:03:50.364+05:30
405	10	LEAVE_APPLIED	LeaveApplication	75	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 20:03:50.397+05:30
406	2	LEAVE_APPROVED	LeaveApplication	75	\N	{"days": 1}	2026-11-24 20:03:50.43+05:30
407	10	LEAVE_APPLIED	LeaveApplication	76	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 20:03:50.478+05:30
408	2	LEAVE_APPROVED	LeaveApplication	76	\N	{"days": 2}	2026-11-24 20:03:50.507+05:30
409	10	LEAVE_APPLIED	LeaveApplication	77	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 20:03:50.54+05:30
534	2	LEAVE_APPROVED	LeaveApplication	133	\N	{"days": 1}	2026-11-25 06:50:03.071+05:30
410	10	LEAVE_APPLIED	LeaveApplication	78	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-24 20:03:50.612+05:30
411	10	LEAVE_APPLIED	LeaveApplication	79	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-24 20:03:50.646+05:30
412	2	LEAVE_APPROVED	LeaveApplication	79	\N	{"days": 1}	2026-11-24 20:03:50.68+05:30
413	11	LEAVE_APPLIED	LeaveApplication	80	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:03:50.709+05:30
414	10	LEAVE_MANAGER_APPROVED	LeaveApplication	80	\N	{}	2026-11-24 20:03:50.721+05:30
415	2	LEAVE_APPROVED	LeaveApplication	80	\N	{"days": 1}	2026-11-24 20:03:50.774+05:30
416	10	LEAVE_APPLIED	LeaveApplication	81	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:03:50.842+05:30
417	\N	TOKEN_REFRESHED	Session	65	::1	{"previousSessionId": "63"}	2026-11-24 20:11:06.595+05:30
418	\N	TOKEN_REFRESHED	Session	66	::1	{"previousSessionId": "64"}	2026-11-24 20:15:29.103+05:30
419	10	LEAVE_APPLIED	LeaveApplication	82	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 20:16:17.449+05:30
420	2	LEAVE_APPROVED	LeaveApplication	82	\N	{"days": 2}	2026-11-24 20:16:17.57+05:30
421	2	LEAVE_CANCELLED	LeaveApplication	82	\N	{}	2026-11-24 20:16:17.73+05:30
422	10	LEAVE_APPLIED	LeaveApplication	83	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:16:17.828+05:30
423	2	LEAVE_REJECTED	LeaveApplication	83	\N	{}	2026-11-24 20:16:17.865+05:30
424	10	LEAVE_APPLIED	LeaveApplication	84	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:17.949+05:30
425	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	84	\N	{"file": "cert.pdf"}	2026-11-24 20:16:17.988+05:30
426	2	LEAVE_APPROVED	LeaveApplication	84	\N	{"days": 1}	2026-11-24 20:16:18.069+05:30
427	10	LEAVE_APPLIED	LeaveApplication	85	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:16:18.144+05:30
428	2	LEAVE_APPROVED	LeaveApplication	85	\N	{"days": 1}	2026-11-24 20:16:18.212+05:30
440	11	LEAVE_APPLIED	LeaveApplication	90	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:19.043+05:30
451	10	LEAVE_APPLIED	LeaveApplication	94	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 20:16:19.442+05:30
452	2	LEAVE_APPROVED	LeaveApplication	94	\N	{"days": 1}	2026-11-24 20:16:19.481+05:30
429	11	LEAVE_APPLIED	LeaveApplication	86	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:18.396+05:30
436	2	LEAVE_APPROVED	LeaveApplication	88	\N	{"days": 1}	2026-11-24 20:16:18.776+05:30
442	2	LEAVE_APPROVED	LeaveApplication	90	\N	{"days": 1}	2026-11-24 20:16:19.088+05:30
430	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	86	\N	{"file": "cert.pdf"}	2026-11-24 20:16:18.425+05:30
431	2	LEAVE_APPROVED	LeaveApplication	86	\N	{"days": 1}	2026-11-24 20:16:18.472+05:30
449	10	LEAVE_APPLIED	LeaveApplication	93	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 20:16:19.373+05:30
455	11	LEAVE_APPLIED	LeaveApplication	96	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 20:16:19.706+05:30
456	2	LEAVE_APPROVED	LeaveApplication	96	\N	{"days": 1}	2026-11-24 20:16:19.742+05:30
461	10	LEAVE_APPLIED	LeaveApplication	100	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 20:16:19.969+05:30
462	2	LEAVE_APPROVED	LeaveApplication	100	\N	{"days": 2}	2026-11-24 20:16:20.003+05:30
432	11	LEAVE_APPLIED	LeaveApplication	87	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:18.552+05:30
443	11	LEAVE_APPLIED	LeaveApplication	91	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:19.123+05:30
433	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	87	\N	{"file": "cert.pdf"}	2026-11-24 20:16:18.581+05:30
434	2	LEAVE_APPROVED	LeaveApplication	87	\N	{"days": 1}	2026-11-24 20:16:18.638+05:30
435	11	LEAVE_APPLIED	LeaveApplication	88	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:16:18.741+05:30
437	11	LEAVE_APPLIED	LeaveApplication	89	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:18.902+05:30
438	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	89	\N	{"file": "cert.pdf"}	2026-11-24 20:16:18.927+05:30
439	2	LEAVE_APPROVED	LeaveApplication	89	\N	{"days": 1}	2026-11-24 20:16:18.963+05:30
441	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	90	\N	{"file": "cert.pdf"}	2026-11-24 20:16:19.054+05:30
444	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	91	\N	{"file": "cert.pdf"}	2026-11-24 20:16:19.135+05:30
450	2	LEAVE_APPROVED	LeaveApplication	93	\N	{"days": 0.5}	2026-11-24 20:16:19.41+05:30
453	10	LEAVE_APPLIED	LeaveApplication	95	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 20:16:19.508+05:30
454	2	LEAVE_APPROVED	LeaveApplication	95	\N	{"days": 1}	2026-11-24 20:16:19.539+05:30
457	11	LEAVE_APPLIED	LeaveApplication	97	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 20:16:19.8+05:30
458	10	LEAVE_APPLIED	LeaveApplication	98	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 20:16:19.844+05:30
459	10	LEAVE_APPLIED	LeaveApplication	99	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 20:16:19.879+05:30
460	2	LEAVE_APPROVED	LeaveApplication	99	\N	{"days": 1}	2026-11-24 20:16:19.919+05:30
445	2	LEAVE_APPROVED	LeaveApplication	91	\N	{"days": 1}	2026-11-24 20:16:19.174+05:30
447	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	92	\N	{"file": "cert.pdf"}	2026-11-24 20:16:19.264+05:30
463	10	LEAVE_APPLIED	LeaveApplication	101	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 20:16:20.033+05:30
464	10	LEAVE_APPLIED	LeaveApplication	102	\N	{"days": 5, "type": "BRV", "sandwich": 0}	2026-11-24 20:16:20.065+05:30
446	11	LEAVE_APPLIED	LeaveApplication	92	\N	{"days": 1, "type": "ML-UNPAID", "sandwich": 0}	2026-11-24 20:16:19.249+05:30
448	2	LEAVE_APPROVED	LeaveApplication	92	\N	{"days": 1}	2026-11-24 20:16:19.297+05:30
465	10	LEAVE_APPLIED	LeaveApplication	103	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-24 20:16:32.864+05:30
466	2	LEAVE_APPROVED	LeaveApplication	103	\N	{"days": 2}	2026-11-24 20:16:33.007+05:30
467	2	LEAVE_CANCELLED	LeaveApplication	103	\N	{}	2026-11-24 20:16:33.158+05:30
468	10	LEAVE_APPLIED	LeaveApplication	104	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:16:33.281+05:30
469	2	LEAVE_REJECTED	LeaveApplication	104	\N	{}	2026-11-24 20:16:33.318+05:30
470	10	LEAVE_APPLIED	LeaveApplication	105	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:33.427+05:30
471	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	105	\N	{"file": "cert.pdf"}	2026-11-24 20:16:33.467+05:30
472	2	LEAVE_APPROVED	LeaveApplication	105	\N	{"days": 1}	2026-11-24 20:16:33.545+05:30
473	10	LEAVE_APPLIED	LeaveApplication	106	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:16:33.59+05:30
474	2	LEAVE_APPROVED	LeaveApplication	106	\N	{"days": 1}	2026-11-24 20:16:33.655+05:30
475	11	LEAVE_APPLIED	LeaveApplication	107	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:33.886+05:30
476	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	107	\N	{"file": "cert.pdf"}	2026-11-24 20:16:33.922+05:30
477	2	LEAVE_APPROVED	LeaveApplication	107	\N	{"days": 1}	2026-11-24 20:16:33.978+05:30
478	11	LEAVE_APPLIED	LeaveApplication	108	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-24 20:16:34.076+05:30
479	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	108	\N	{"file": "cert.pdf"}	2026-11-24 20:16:34.093+05:30
480	2	LEAVE_APPROVED	LeaveApplication	108	\N	{"days": 1}	2026-11-24 20:16:34.144+05:30
481	11	LEAVE_APPLIED	LeaveApplication	109	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-24 20:16:34.246+05:30
482	2	LEAVE_APPROVED	LeaveApplication	109	\N	{"days": 1}	2026-11-24 20:16:34.297+05:30
483	11	LEAVE_APPLIED	LeaveApplication	110	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:34.409+05:30
484	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	110	\N	{"file": "cert.pdf"}	2026-11-24 20:16:34.439+05:30
485	2	LEAVE_APPROVED	LeaveApplication	110	\N	{"days": 1}	2026-11-24 20:16:34.471+05:30
486	11	LEAVE_APPLIED	LeaveApplication	111	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:34.548+05:30
487	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	111	\N	{"file": "cert.pdf"}	2026-11-24 20:16:34.562+05:30
488	2	LEAVE_APPROVED	LeaveApplication	111	\N	{"days": 1}	2026-11-24 20:16:34.594+05:30
489	11	LEAVE_APPLIED	LeaveApplication	112	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-24 20:16:34.63+05:30
490	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	112	\N	{"file": "cert.pdf"}	2026-11-24 20:16:34.642+05:30
491	2	LEAVE_APPROVED	LeaveApplication	112	\N	{"days": 1}	2026-11-24 20:16:34.677+05:30
492	11	LEAVE_APPLIED	LeaveApplication	113	\N	{"days": 1, "type": "ML-UNPAID", "sandwich": 0}	2026-11-24 20:16:34.757+05:30
493	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	113	\N	{"file": "cert.pdf"}	2026-11-24 20:16:34.769+05:30
494	2	LEAVE_APPROVED	LeaveApplication	113	\N	{"days": 1}	2026-11-24 20:16:34.8+05:30
495	10	LEAVE_APPLIED	LeaveApplication	114	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-24 20:16:34.872+05:30
496	2	LEAVE_APPROVED	LeaveApplication	114	\N	{"days": 0.5}	2026-11-24 20:16:34.902+05:30
497	10	LEAVE_APPLIED	LeaveApplication	115	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-24 20:16:34.928+05:30
498	2	LEAVE_APPROVED	LeaveApplication	115	\N	{"days": 1}	2026-11-24 20:16:34.959+05:30
499	10	LEAVE_APPLIED	LeaveApplication	116	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-24 20:16:34.985+05:30
500	2	LEAVE_APPROVED	LeaveApplication	116	\N	{"days": 1}	2026-11-24 20:16:35.014+05:30
501	11	LEAVE_APPLIED	LeaveApplication	117	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-24 20:16:35.181+05:30
502	2	LEAVE_APPROVED	LeaveApplication	117	\N	{"days": 1}	2026-11-24 20:16:35.216+05:30
503	11	LEAVE_APPLIED	LeaveApplication	118	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-24 20:16:35.273+05:30
504	10	LEAVE_APPLIED	LeaveApplication	119	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-24 20:16:35.319+05:30
743	1	BRANCH_DELETED	Branch	23	::1	{}	2026-11-23 18:40:55.382+05:30
505	10	LEAVE_APPLIED	LeaveApplication	120	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-24 20:16:35.352+05:30
506	2	LEAVE_APPROVED	LeaveApplication	120	\N	{"days": 1}	2026-11-24 20:16:35.39+05:30
507	10	LEAVE_APPLIED	LeaveApplication	121	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-24 20:16:35.439+05:30
508	2	LEAVE_APPROVED	LeaveApplication	121	\N	{"days": 2}	2026-11-24 20:16:35.467+05:30
509	10	LEAVE_APPLIED	LeaveApplication	122	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-24 20:16:35.498+05:30
510	10	LEAVE_APPLIED	LeaveApplication	123	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-24 20:16:35.571+05:30
511	10	LEAVE_APPLIED	LeaveApplication	124	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-24 20:16:35.605+05:30
512	2	LEAVE_APPROVED	LeaveApplication	124	\N	{"days": 1}	2026-11-24 20:16:35.638+05:30
513	11	LEAVE_APPLIED	LeaveApplication	125	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:16:35.668+05:30
514	10	LEAVE_MANAGER_APPROVED	LeaveApplication	125	\N	{}	2026-11-24 20:16:35.691+05:30
515	2	LEAVE_APPROVED	LeaveApplication	125	\N	{"days": 1}	2026-11-24 20:16:35.747+05:30
516	10	LEAVE_APPLIED	LeaveApplication	126	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-24 20:16:35.814+05:30
517	10	LEAVE_APPLIED	LeaveApplication	127	\N	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-25 06:50:01.176+05:30
518	2	LEAVE_APPROVED	LeaveApplication	127	\N	{"days": 2}	2026-11-25 06:50:01.433+05:30
519	2	LEAVE_CANCELLED	LeaveApplication	127	\N	{}	2026-11-25 06:50:01.684+05:30
520	10	LEAVE_APPLIED	LeaveApplication	128	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 06:50:01.811+05:30
521	2	LEAVE_REJECTED	LeaveApplication	128	\N	{}	2026-11-25 06:50:01.853+05:30
522	10	LEAVE_APPLIED	LeaveApplication	129	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-25 06:50:02.002+05:30
523	10	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	129	\N	{"file": "cert.pdf"}	2026-11-25 06:50:02.057+05:30
524	2	LEAVE_APPROVED	LeaveApplication	129	\N	{"days": 1}	2026-11-25 06:50:02.184+05:30
525	10	LEAVE_APPLIED	LeaveApplication	130	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-25 06:50:02.246+05:30
526	2	LEAVE_APPROVED	LeaveApplication	130	\N	{"days": 1}	2026-11-25 06:50:02.336+05:30
527	11	LEAVE_APPLIED	LeaveApplication	131	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-25 06:50:02.655+05:30
528	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	131	\N	{"file": "cert.pdf"}	2026-11-25 06:50:02.687+05:30
529	2	LEAVE_APPROVED	LeaveApplication	131	\N	{"days": 1}	2026-11-25 06:50:02.735+05:30
530	11	LEAVE_APPLIED	LeaveApplication	132	\N	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-25 06:50:02.821+05:30
531	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	132	\N	{"file": "cert.pdf"}	2026-11-25 06:50:02.842+05:30
532	2	LEAVE_APPROVED	LeaveApplication	132	\N	{"days": 1}	2026-11-25 06:50:02.89+05:30
533	11	LEAVE_APPLIED	LeaveApplication	133	\N	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-11-25 06:50:03.012+05:30
535	11	LEAVE_APPLIED	LeaveApplication	134	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-25 06:50:03.195+05:30
537	2	LEAVE_APPROVED	LeaveApplication	134	\N	{"days": 1}	2026-11-25 06:50:03.258+05:30
547	10	LEAVE_APPLIED	LeaveApplication	138	\N	{"days": 0.5, "type": "HDL", "sandwich": 0}	2026-11-25 06:50:03.785+05:30
548	2	LEAVE_APPROVED	LeaveApplication	138	\N	{"days": 0.5}	2026-11-25 06:50:03.833+05:30
561	10	LEAVE_APPLIED	LeaveApplication	146	\N	{"days": 1, "type": "UMRAH", "sandwich": 0}	2026-11-25 06:50:04.619+05:30
536	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	134	\N	{"file": "cert.pdf"}	2026-11-25 06:50:03.213+05:30
542	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	136	\N	{"file": "cert.pdf"}	2026-11-25 06:50:03.484+05:30
559	10	LEAVE_APPLIED	LeaveApplication	145	\N	{"days": 2, "type": "HAJJ", "sandwich": 0}	2026-11-25 06:50:04.537+05:30
560	2	LEAVE_APPROVED	LeaveApplication	145	\N	{"days": 2}	2026-11-25 06:50:04.58+05:30
538	11	LEAVE_APPLIED	LeaveApplication	135	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-25 06:50:03.378+05:30
539	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	135	\N	{"file": "cert.pdf"}	2026-11-25 06:50:03.397+05:30
540	2	LEAVE_APPROVED	LeaveApplication	135	\N	{"days": 1}	2026-11-25 06:50:03.434+05:30
546	2	LEAVE_APPROVED	LeaveApplication	137	\N	{"days": 1}	2026-11-25 06:50:03.668+05:30
549	10	LEAVE_APPLIED	LeaveApplication	139	\N	{"days": 1, "type": "LOP", "sandwich": 0}	2026-11-25 06:50:03.874+05:30
550	2	LEAVE_APPROVED	LeaveApplication	139	\N	{"days": 1}	2026-11-25 06:50:03.91+05:30
553	11	LEAVE_APPLIED	LeaveApplication	141	\N	{"days": 1, "type": "MAT", "sandwich": 0}	2026-11-25 06:50:04.229+05:30
554	2	LEAVE_APPROVED	LeaveApplication	141	\N	{"days": 1}	2026-11-25 06:50:04.274+05:30
565	11	LEAVE_APPLIED	LeaveApplication	149	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 06:50:04.871+05:30
567	2	LEAVE_APPROVED	LeaveApplication	149	\N	{"days": 1}	2026-11-25 06:50:05.071+05:30
568	10	LEAVE_APPLIED	LeaveApplication	150	\N	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 06:50:05.262+05:30
541	11	LEAVE_APPLIED	LeaveApplication	136	\N	{"days": 1, "type": "ML-HALF", "sandwich": 0}	2026-11-25 06:50:03.471+05:30
543	2	LEAVE_APPROVED	LeaveApplication	136	\N	{"days": 1}	2026-11-25 06:50:03.518+05:30
544	11	LEAVE_APPLIED	LeaveApplication	137	\N	{"days": 1, "type": "ML-UNPAID", "sandwich": 0}	2026-11-25 06:50:03.607+05:30
555	11	LEAVE_APPLIED	LeaveApplication	142	\N	{"days": 1, "type": "MAT-SICK-PAID", "sandwich": 0}	2026-11-25 06:50:04.358+05:30
562	10	LEAVE_APPLIED	LeaveApplication	147	\N	{"days": 2, "type": "BRV", "sandwich": 0}	2026-11-25 06:50:04.701+05:30
563	10	LEAVE_APPLIED	LeaveApplication	148	\N	{"days": 1, "type": "COMPOFF", "sandwich": 0}	2026-11-25 06:50:04.753+05:30
564	2	LEAVE_APPROVED	LeaveApplication	148	\N	{"days": 1}	2026-11-25 06:50:04.805+05:30
545	11	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	137	\N	{"file": "cert.pdf"}	2026-11-25 06:50:03.635+05:30
551	10	LEAVE_APPLIED	LeaveApplication	140	\N	{"days": 1, "type": "EL", "sandwich": 0}	2026-11-25 06:50:03.937+05:30
552	2	LEAVE_APPROVED	LeaveApplication	140	\N	{"days": 1}	2026-11-25 06:50:03.975+05:30
556	10	LEAVE_APPLIED	LeaveApplication	143	\N	{"days": 1, "type": "PAR", "sandwich": 0}	2026-11-25 06:50:04.417+05:30
744	1	BRANCH_DELETED	Branch	18	::1	{}	2026-11-23 18:40:57.523+05:30
557	10	LEAVE_APPLIED	LeaveApplication	144	\N	{"days": 1, "type": "STUDY", "sandwich": 0}	2026-11-25 06:50:04.455+05:30
558	2	LEAVE_APPROVED	LeaveApplication	144	\N	{"days": 1}	2026-11-25 06:50:04.496+05:30
566	10	LEAVE_MANAGER_APPROVED	LeaveApplication	149	\N	{}	2026-11-25 06:50:04.899+05:30
569	2	LOGIN_FAILED	User	2	::1	{"reason": "invalid_password"}	2026-11-25 06:51:31.354+05:30
570	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "67", "mustChangePassword": false}	2026-11-25 07:00:11.896+05:30
571	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "68", "mustChangePassword": false}	2026-11-25 07:01:23.58+05:30
572	2	LOGOUT	Session	68	::1	{}	2026-11-25 07:01:39.377+05:30
573	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "69", "mustChangePassword": false}	2026-11-25 07:02:15.997+05:30
574	10	LOGOUT	Session	69	::1	{}	2026-11-25 07:04:26.55+05:30
575	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "70", "mustChangePassword": false}	2026-11-25 07:04:36.225+05:30
576	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "71", "mustChangePassword": false}	2026-11-25 07:07:41.382+05:30
577	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "72", "mustChangePassword": false}	2026-11-25 07:07:42.466+05:30
578	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "73", "mustChangePassword": false}	2026-11-25 07:07:43.553+05:30
579	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "74", "mustChangePassword": false}	2026-11-25 07:07:51.559+05:30
580	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "75", "mustChangePassword": false}	2026-11-25 07:07:52.09+05:30
581	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "76", "mustChangePassword": false}	2026-11-25 07:07:52.567+05:30
582	8	LEAVE_APPLIED	LeaveApplication	151	::1	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-25 07:08:05.132+05:30
583	10	LEAVE_MANAGER_APPROVED	LeaveApplication	151	::1	{}	2026-11-25 07:08:05.521+05:30
584	2	LEAVE_APPROVED	LeaveApplication	151	::1	{"days": 2}	2026-11-25 07:08:05.901+05:30
585	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "77", "mustChangePassword": false}	2026-11-25 07:08:43.377+05:30
586	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "78", "mustChangePassword": false}	2026-11-25 07:08:43.737+05:30
587	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "79", "mustChangePassword": false}	2026-11-25 07:08:44.05+05:30
588	8	LEAVE_APPLIED	LeaveApplication	152	::1	{"days": 2, "type": "AL", "sandwich": 0}	2026-11-25 07:08:44.425+05:30
589	10	LEAVE_MANAGER_APPROVED	LeaveApplication	152	::1	{}	2026-11-25 07:08:44.7+05:30
590	2	LEAVE_APPROVED	LeaveApplication	152	::1	{"days": 2}	2026-11-25 07:08:44.943+05:30
591	8	LEAVE_APPLIED	LeaveApplication	153	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 07:08:45.17+05:30
592	8	LEAVE_EDITED	LeaveApplication	153	::1	{"days": 1, "type": "AL"}	2026-11-25 07:08:45.242+05:30
593	8	LEAVE_EDITED	LeaveApplication	153	::1	{"days": 2, "type": "AL"}	2026-11-25 07:08:45.293+05:30
594	8	LEAVE_APPLIED	LeaveApplication	154	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 07:08:45.377+05:30
595	10	LEAVE_REJECTED	LeaveApplication	154	::1	{}	2026-11-25 07:08:45.48+05:30
596	8	LEAVE_APPLIED	LeaveApplication	155	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 07:08:45.588+05:30
597	8	LEAVE_CANCELLED	LeaveApplication	155	::1	{}	2026-11-25 07:08:45.626+05:30
598	8	LEAVE_APPLIED	LeaveApplication	156	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 07:08:45.673+05:30
599	2	LEAVE_APPROVED	LeaveApplication	156	::1	{"days": 1}	2026-11-25 07:08:45.718+05:30
600	8	LEAVE_APPLIED	LeaveApplication	157	::1	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-25 07:08:45.877+05:30
601	8	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	157	::1	{"file": "cert.pdf"}	2026-11-25 07:08:45.94+05:30
602	8	LEAVE_DOCUMENT_REMOVED	LeaveApplication	157	::1	{"fileId": 36}	2026-11-25 07:08:46.015+05:30
603	8	LEAVE_CANCELLED	LeaveApplication	152	::1	{}	2026-11-25 07:08:46.182+05:30
604	8	LEAVE_CANCELLED	LeaveApplication	153	::1	{}	2026-11-25 07:08:46.246+05:30
605	8	LEAVE_CANCELLED	LeaveApplication	156	::1	{}	2026-11-25 07:08:46.334+05:30
606	8	LEAVE_CANCELLED	LeaveApplication	157	::1	{}	2026-11-25 07:08:46.406+05:30
607	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "80", "mustChangePassword": false}	2026-11-25 07:09:08.848+05:30
608	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "81", "mustChangePassword": false}	2026-11-25 07:09:09.208+05:30
609	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "82", "mustChangePassword": false}	2026-11-25 07:09:09.559+05:30
610	8	LEAVE_CANCELLED	LeaveApplication	151	::1	{}	2026-11-25 07:09:09.803+05:30
611	8	LEAVE_APPLIED	LeaveApplication	158	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-11-25 07:09:10.11+05:30
612	10	LEAVE_MANAGER_APPROVED	LeaveApplication	158	::1	{}	2026-11-25 07:09:10.196+05:30
613	8	LEAVE_APPLIED	LeaveApplication	159	::1	{"days": 1, "type": "ML-CERT", "sandwich": 0}	2026-11-25 07:09:10.277+05:30
614	8	LEAVE_DOCUMENT_ATTACHED	LeaveApplication	159	::1	{"file": "certificate.pdf"}	2026-11-25 07:09:10.331+05:30
615	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "83", "mustChangePassword": false}	2026-11-25 07:09:19.05+05:30
616	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "84", "mustChangePassword": false}	2026-11-25 07:10:08.901+05:30
617	2	LEAVE_APPROVED	LeaveApplication	158	::1	{"days": 1}	2026-11-25 07:10:27.356+05:30
618	2	LOGOUT	Session	83	::1	{}	2026-11-25 07:11:20.626+05:30
619	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "85", "mustChangePassword": false}	2026-11-25 07:11:26.853+05:30
620	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "86", "mustChangePassword": false}	2026-11-25 07:13:14.99+05:30
621	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "87", "mustChangePassword": false}	2026-11-25 07:13:59.09+05:30
622	8	LEAVE_CANCELLED	LeaveApplication	158	::1	{}	2026-11-25 07:13:59.279+05:30
623	8	LEAVE_CANCELLED	LeaveApplication	159	::1	{}	2026-11-25 07:13:59.311+05:30
624	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "88", "mustChangePassword": false}	2026-11-25 07:14:11.066+05:30
625	\N	TOKEN_REFRESHED	Session	89	::1	{"previousSessionId": "67"}	2026-11-25 07:16:13.237+05:30
626	\N	TOKEN_REFRESHED	Session	90	::1	{"previousSessionId": "85"}	2026-11-25 07:27:31.483+05:30
627	\N	TOKEN_REFRESHED	Session	91	::1	{"previousSessionId": "89"}	2026-11-25 07:32:13.22+05:30
628	\N	TOKEN_REFRESHED	Session	92	::1	{"previousSessionId": "90"}	2026-11-25 07:43:31.485+05:30
629	\N	TOKEN_REFRESHED	Session	93	::1	{"previousSessionId": "91"}	2026-11-25 07:48:13.217+05:30
630	\N	TOKEN_REFRESHED	Session	94	::1	{"previousSessionId": "92"}	2026-11-25 07:59:31.482+05:30
631	\N	TOKEN_REFRESHED	Session	95	::1	{"previousSessionId": "93"}	2026-11-25 08:04:13.224+05:30
632	\N	TOKEN_REFRESHED	Session	96	::1	{"previousSessionId": "94"}	2026-11-25 08:15:31.518+05:30
633	\N	TOKEN_REFRESHED	Session	97	::1	{"previousSessionId": "95"}	2026-11-25 08:20:13.274+05:30
634	\N	TOKEN_REFRESHED	Session	98	::1	{"previousSessionId": "96"}	2026-11-25 08:31:32.165+05:30
635	\N	TOKEN_REFRESHED	Session	99	::1	{"previousSessionId": "97"}	2026-11-25 08:36:13.161+05:30
636	\N	TOKEN_REFRESHED	Session	100	::1	{"previousSessionId": "70"}	2026-11-25 08:42:31.334+05:30
637	\N	TOKEN_REFRESHED	Session	101	::1	{"previousSessionId": "98"}	2026-11-25 08:47:32.246+05:30
638	\N	TOKEN_REFRESHED	Session	102	::1	{"previousSessionId": "99"}	2026-11-25 08:52:13.211+05:30
639	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "103", "mustChangePassword": false}	2026-11-25 12:34:42.616+05:30
640	\N	TOKEN_REFRESHED	Session	104	::1	{"previousSessionId": "103"}	2026-11-25 12:50:43.314+05:30
641	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "105", "mustChangePassword": false}	2026-11-25 12:55:40.817+05:30
642	\N	TOKEN_REFRESHED	Session	106	::1	{"previousSessionId": "104"}	2026-11-25 13:06:43.263+05:30
643	\N	TOKEN_REFRESHED	Session	107	::1	{"previousSessionId": "105"}	2026-11-25 13:11:41.402+05:30
644	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "108", "mustChangePassword": false}	2026-11-27 11:11:30.314+05:30
645	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "109", "mustChangePassword": false}	2026-11-27 12:32:22.623+05:30
646	\N	TOKEN_REFRESHED	Session	110	::1	{"previousSessionId": "109"}	2026-11-27 12:48:23.784+05:30
647	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "111", "mustChangePassword": false}	2026-11-27 12:58:00.259+05:30
648	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "112", "mustChangePassword": false}	2026-11-27 12:58:51.43+05:30
649	1	USER_UPDATED	User	5	::1	{}	2026-11-27 12:58:51.821+05:30
650	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-11-27 12:58:51.857+05:30
651	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "113", "mustChangePassword": false}	2026-11-27 12:58:51.866+05:30
652	1	USER_UPDATED	User	5	::1	{}	2026-11-27 12:58:51.936+05:30
653	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "114", "mustChangePassword": false}	2026-11-27 12:59:03.884+05:30
654	1	USER_UPDATED	User	5	::1	{}	2026-11-27 12:59:04.303+05:30
655	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-11-27 12:59:30.016+05:30
656	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "115", "mustChangePassword": false}	2026-11-27 12:59:30.027+05:30
657	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "116", "mustChangePassword": false}	2026-11-27 12:59:40.097+05:30
658	1	USER_UPDATED	User	5	::1	{}	2026-11-27 12:59:40.128+05:30
785	\N	TOKEN_REFRESHED	Session	163	::1	{"previousSessionId": "162"}	2026-12-02 17:01:24.909+05:30
803	\N	TOKEN_REFRESHED	Session	178	::1	{"previousSessionId": "177"}	2026-12-03 14:44:49.13+05:30
830	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "193", "mustChangePassword": false}	2026-12-03 17:29:08.424+05:30
846	\N	TOKEN_REFRESHED	Session	201	::1	{"previousSessionId": "200"}	2026-12-07 16:16:33.109+05:30
850	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["employeeCategory", "employmentType", "employmentStatus", "dateOfJoining", "confirmationDate", "reportingManager"], "section": "employment"}	2026-12-07 16:24:40.083+05:30
851	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["loginEnabled", "username", "accessRole", "loginStatus"], "section": "access"}	2026-12-07 16:26:13.472+05:30
852	1	USER_CREATED	User	7	::1	{"profileId": 3, "userTypeId": 5, "passwordGenerated": true}	2026-12-07 16:26:20.64+05:30
1	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "1", "mustChangePassword": false}	2026-11-30 17:44:03.785+05:30
2	\N	TOKEN_REFRESHED	Session	2	127.0.0.1	{"previousSessionId": "1"}	2026-11-30 17:44:04.691+05:30
3	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "3", "mustChangePassword": false}	2026-11-30 18:02:14.521+05:30
16	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-11-30 19:25:59.902+05:30
17	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "11", "mustChangePassword": false}	2026-11-30 19:26:00.966+05:30
23	1	DEV_QUICK_LOGIN	User	1	127.0.0.1	{}	2026-12-01 10:49:44.354+05:30
24	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "15", "mustChangePassword": false}	2026-12-01 10:49:44.451+05:30
25	\N	TOKEN_REFRESHED	Session	16	127.0.0.1	{"previousSessionId": "15"}	2026-12-01 10:49:45.261+05:30
27	1	LOGOUT	Session	16	127.0.0.1	{}	2026-12-01 10:50:52.682+05:30
28	2	DEV_QUICK_LOGIN	User	2	127.0.0.1	{}	2026-12-01 10:58:47.299+05:30
29	2	LOGIN_SUCCESS	User	2	127.0.0.1	{"sessionId": "17", "mustChangePassword": false}	2026-12-01 10:58:47.405+05:30
31	\N	TOKEN_REFRESHED	Session	19	127.0.0.1	{"previousSessionId": "18"}	2026-12-01 11:30:48.812+05:30
33	\N	TOKEN_REFRESHED	Session	21	127.0.0.1	{"previousSessionId": "20"}	2026-12-01 13:25:32.264+05:30
35	\N	TOKEN_REFRESHED	Session	23	127.0.0.1	{"previousSessionId": "22"}	2026-12-01 13:40:48.906+05:30
39	1	DEV_QUICK_LOGIN	User	1	127.0.0.1	{}	2026-12-01 16:22:49.895+05:30
40	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "27", "mustChangePassword": false}	2026-12-01 16:22:49.989+05:30
41	\N	TOKEN_REFRESHED	Session	28	127.0.0.1	{"previousSessionId": "27"}	2026-12-01 16:22:50.859+05:30
45	\N	TOKEN_REFRESHED	Session	30	127.0.0.1	{"previousSessionId": "29"}	2026-12-01 16:39:41.959+05:30
46	\N	TOKEN_REFRESHED	Session	31	127.0.0.1	{"previousSessionId": "30"}	2026-12-01 16:55:41.917+05:30
75	2	DOCUMENT_CREATED	Document	2	127.0.0.1	{"profileId": 8, "documentTypeId": 7}	2026-12-01 18:58:03.58+05:30
77	2	LOGOUT	Session	119	127.0.0.1	{}	2026-12-01 18:59:08.42+05:30
78	8	DEV_QUICK_LOGIN	User	4	127.0.0.1	{}	2026-12-01 18:59:12.117+05:30
79	8	LOGIN_SUCCESS	User	4	127.0.0.1	{"sessionId": "124", "mustChangePassword": false}	2026-12-01 18:59:12.181+05:30
80	8	LOGOUT	Session	124	127.0.0.1	{}	2026-12-01 18:59:20.79+05:30
81	1	DEV_QUICK_LOGIN	User	1	127.0.0.1	{}	2026-12-01 18:59:23.141+05:30
82	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "125", "mustChangePassword": false}	2026-12-01 18:59:23.213+05:30
83	1	LOGOUT	Session	118	::1	{}	2026-12-01 18:59:23.746+05:30
84	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-01 18:59:29.684+05:30
85	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "126", "mustChangePassword": false}	2026-12-01 18:59:30.606+05:30
86	1	DOCUMENT_CREATED	Document	3	127.0.0.1	{"profileId": 8, "documentTypeId": 12}	2026-12-01 19:01:19.329+05:30
105	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-02 10:58:58.994+05:30
106	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "145", "mustChangePassword": false}	2026-12-02 10:59:00.215+05:30
114	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-02 14:52:07.718+05:30
115	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "153", "mustChangePassword": false}	2026-12-02 14:52:09.002+05:30
786	\N	TOKEN_REFRESHED	Session	164	::1	{"previousSessionId": "163"}	2026-12-02 17:17:25.066+05:30
787	\N	TOKEN_REFRESHED	Session	165	::1	{"previousSessionId": "164"}	2026-12-02 17:33:24.828+05:30
788	\N	TOKEN_REFRESHED	Session	166	::1	{"previousSessionId": "165"}	2026-12-02 17:49:25.458+05:30
804	\N	TOKEN_REFRESHED	Session	179	::1	{"previousSessionId": "178"}	2026-12-03 15:01:09.52+05:30
848	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "202", "mustChangePassword": false}	2026-12-07 16:17:52.12+05:30
857	\N	TOKEN_REFRESHED	Session	205	::1	{"previousSessionId": "204"}	2026-12-07 16:50:01.157+05:30
4	\N	TOKEN_REFRESHED	Session	4	127.0.0.1	{"previousSessionId": "3"}	2026-11-30 18:02:15.693+05:30
6	\N	TOKEN_REFRESHED	Session	6	127.0.0.1	{"previousSessionId": "5"}	2026-11-30 18:20:17.625+05:30
7	\N	TOKEN_REFRESHED	Session	7	127.0.0.1	{"previousSessionId": "6"}	2026-11-30 18:22:17.594+05:30
8	\N	TOKEN_REFRESHED	Session	8	127.0.0.1	{"previousSessionId": "7"}	2026-11-30 18:38:17.589+05:30
13	1	USER_UPDATED	User	5	127.0.0.1	{}	2026-11-30 18:55:32.881+05:30
14	1	USER_UPDATED	User	4	127.0.0.1	{}	2026-11-30 18:55:35.834+05:30
15	1	LOGOUT	Session	10	127.0.0.1	{}	2026-11-30 18:57:05.775+05:30
18	8	LOGOUT	Session	11	::1	{}	2026-11-30 19:26:14.507+05:30
19	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "12", "mustChangePassword": false}	2026-11-30 19:26:43.292+05:30
22	1	LOGOUT	Session	14	::1	{}	2026-11-30 19:35:15.395+05:30
26	1	branding.updated	application_branding	1	127.0.0.1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-12-01 10:50:46.474+05:30
30	\N	TOKEN_REFRESHED	Session	18	127.0.0.1	{"previousSessionId": "17"}	2026-12-01 11:14:49.25+05:30
32	\N	TOKEN_REFRESHED	Session	20	127.0.0.1	{"previousSessionId": "19"}	2026-12-01 11:46:48.95+05:30
34	\N	TOKEN_REFRESHED	Session	22	127.0.0.1	{"previousSessionId": "21"}	2026-12-01 13:25:32.94+05:30
37	\N	TOKEN_REFRESHED	Session	25	127.0.0.1	{"previousSessionId": "24"}	2026-12-01 14:12:48.961+05:30
42	1	LOGOUT	Session	28	127.0.0.1	{}	2026-12-01 16:23:29.162+05:30
43	2	DEV_QUICK_LOGIN	User	2	127.0.0.1	{}	2026-12-01 16:23:40.538+05:30
44	2	LOGIN_SUCCESS	User	2	127.0.0.1	{"sessionId": "29", "mustChangePassword": false}	2026-12-01 16:23:40.615+05:30
87	\N	TOKEN_REFRESHED	Session	127	127.0.0.1	{"previousSessionId": "121"}	2026-12-01 19:11:39.616+05:30
107	\N	TOKEN_REFRESHED	Session	146	::1	{"previousSessionId": "145"}	2026-12-02 11:16:05.556+05:30
108	\N	TOKEN_REFRESHED	Session	147	::1	{"previousSessionId": "146"}	2026-12-02 11:31:39.357+05:30
109	\N	TOKEN_REFRESHED	Session	148	::1	{"previousSessionId": "147"}	2026-12-02 11:47:08.674+05:30
116	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-02 15:04:15.733+05:30
117	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "154", "mustChangePassword": false}	2026-12-02 15:04:17.319+05:30
789	\N	TOKEN_REFRESHED	Session	167	::1	{"previousSessionId": "166"}	2026-12-02 18:04:52.287+05:30
805	\N	TOKEN_REFRESHED	Session	180	::1	{"previousSessionId": "179"}	2026-12-03 15:17:09.225+05:30
853	3	LOGIN_SUCCESS	User	7	::1	{"sessionId": "203", "mustChangePassword": true}	2026-12-07 16:26:58.02+05:30
854	3	PASSWORD_CHANGED	User	7	::1	{}	2026-12-07 16:27:40.309+05:30
5	\N	TOKEN_REFRESHED	Session	5	127.0.0.1	{"previousSessionId": "4"}	2026-11-30 18:18:17.61+05:30
9	\N	TOKEN_REFRESHED	Session	9	127.0.0.1	{"previousSessionId": "8"}	2026-11-30 18:40:17.717+05:30
10	\N	TOKEN_REFRESHED	Session	10	127.0.0.1	{"previousSessionId": "9"}	2026-11-30 18:42:17.594+05:30
12	1	USER_UPDATED	User	2	127.0.0.1	{}	2026-11-30 18:55:29.754+05:30
20	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "13", "mustChangePassword": false}	2026-11-30 19:29:43.409+05:30
21	\N	TOKEN_REFRESHED	Session	14	::1	{"previousSessionId": "13"}	2026-11-30 19:29:47.608+05:30
36	\N	TOKEN_REFRESHED	Session	24	127.0.0.1	{"previousSessionId": "23"}	2026-12-01 13:56:48.991+05:30
47	\N	TOKEN_REFRESHED	Session	32	127.0.0.1	{"previousSessionId": "31"}	2026-12-01 17:11:42.547+05:30
93	\N	TOKEN_REFRESHED	Session	133	127.0.0.1	{"previousSessionId": "132"}	2026-12-01 20:03:31.452+05:30
94	\N	TOKEN_REFRESHED	Session	134	127.0.0.1	{"previousSessionId": "133"}	2026-12-01 20:19:31.625+05:30
95	\N	TOKEN_REFRESHED	Session	135	127.0.0.1	{"previousSessionId": "134"}	2026-12-01 20:35:31.491+05:30
110	\N	TOKEN_REFRESHED	Session	149	::1	{"previousSessionId": "148"}	2026-12-02 12:03:40.853+05:30
111	\N	TOKEN_REFRESHED	Session	150	::1	{"previousSessionId": "149"}	2026-12-02 12:19:57.922+05:30
118	\N	TOKEN_REFRESHED	Session	155	::1	{"previousSessionId": "153"}	2026-12-02 15:09:03.729+05:30
790	\N	TOKEN_REFRESHED	Session	168	::1	{"previousSessionId": "154"}	2026-12-02 18:05:20.39+05:30
791	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-02 18:06:07.757+05:30
792	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "169", "mustChangePassword": false}	2026-12-02 18:06:08.885+05:30
806	1	EMPLOYEE_CREATED	Employee	1	::1	{"profileId": 2, "employeeCode": "EA-315"}	2026-12-03 15:20:01.909+05:30
807	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 15:20:56.396+05:30
808	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 15:21:26.145+05:30
809	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 15:22:08.823+05:30
810	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 15:22:12.585+05:30
811	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 15:22:25.939+05:30
812	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-03 15:22:32.704+05:30
813	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "181", "mustChangePassword": false}	2026-12-03 15:22:33.83+05:30
858	\N	TOKEN_REFRESHED	Session	206	::1	{"previousSessionId": "205"}	2026-12-07 17:05:59.468+05:30
860	\N	TOKEN_REFRESHED	Session	208	::1	{"previousSessionId": "207"}	2026-12-07 17:37:59.634+05:30
862	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 17:50:33.495+05:30
863	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "210", "mustChangePassword": false}	2026-12-08 17:50:34.604+05:30
11	1	USER_UPDATED	User	1	127.0.0.1	{}	2026-11-30 18:55:11.397+05:30
38	\N	TOKEN_REFRESHED	Session	26	127.0.0.1	{"previousSessionId": "25"}	2026-12-01 14:28:48.953+05:30
48	\N	TOKEN_REFRESHED	Session	33	127.0.0.1	{"previousSessionId": "32"}	2026-12-01 17:27:42.48+05:30
49	\N	TOKEN_REFRESHED	Session	34	127.0.0.1	{"previousSessionId": "33"}	2026-12-01 17:43:42.467+05:30
51	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-01 18:03:44.291+05:30
52	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "36", "mustChangePassword": false}	2026-12-01 18:03:45.473+05:30
96	\N	TOKEN_REFRESHED	Session	136	127.0.0.1	{"previousSessionId": "135"}	2026-12-01 20:51:31.615+05:30
97	\N	TOKEN_REFRESHED	Session	137	127.0.0.1	{"previousSessionId": "136"}	2026-12-01 21:07:31.483+05:30
98	\N	TOKEN_REFRESHED	Session	138	127.0.0.1	{"previousSessionId": "137"}	2026-12-01 21:23:31.511+05:30
112	\N	TOKEN_REFRESHED	Session	151	::1	{"previousSessionId": "150"}	2026-12-02 12:36:04.886+05:30
814	\N	TOKEN_REFRESHED	Session	182	::1	{"previousSessionId": "181"}	2026-12-03 15:38:45.113+05:30
816	2	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["username", "accessRole", "loginStatus", "loginEnabled"], "section": "access"}	2026-12-03 15:56:36.632+05:30
818	2	LOGOUT	Session	184	::1	{}	2026-12-03 16:16:16.551+05:30
819	1	LOGIN_FAILED	User	1	::1	{"reason": "no_site_access"}	2026-12-03 16:16:24.987+05:30
820	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-03 16:23:59.62+05:30
821	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "185", "mustChangePassword": false}	2026-12-03 16:24:00.655+05:30
859	\N	TOKEN_REFRESHED	Session	207	::1	{"previousSessionId": "206"}	2026-12-07 17:22:00.452+05:30
864	\N	TOKEN_REFRESHED	Session	211	::1	{"previousSessionId": "210"}	2026-12-08 18:06:44.142+05:30
868	\N	TOKEN_REFRESHED	Session	213	::1	{"previousSessionId": "212"}	2026-12-08 18:32:56.743+05:30
869	\N	TOKEN_REFRESHED	Session	214	::1	{"previousSessionId": "213"}	2026-12-08 18:48:57.202+05:30
50	\N	TOKEN_REFRESHED	Session	35	127.0.0.1	{"previousSessionId": "34"}	2026-12-01 17:59:42.462+05:30
53	\N	TOKEN_REFRESHED	Session	37	127.0.0.1	{"previousSessionId": "35"}	2026-12-01 18:15:42.346+05:30
55	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-01 18:28:05.188+05:30
56	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "39", "mustChangePassword": false}	2026-12-01 18:28:06.109+05:30
99	\N	TOKEN_REFRESHED	Session	139	127.0.0.1	{"previousSessionId": "138"}	2026-12-01 21:39:31.456+05:30
113	\N	TOKEN_REFRESHED	Session	152	::1	{"previousSessionId": "151"}	2026-12-02 12:53:41.839+05:30
815	\N	TOKEN_REFRESHED	Session	183	::1	{"previousSessionId": "182"}	2026-12-03 15:54:01.606+05:30
861	\N	TOKEN_REFRESHED	Session	209	::1	{"previousSessionId": "208"}	2026-12-07 17:53:59.265+05:30
865	1	LOGOUT	Session	211	::1	{}	2026-12-08 18:16:52.578+05:30
866	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 18:16:57.402+05:30
867	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "212", "mustChangePassword": false}	2026-12-08 18:16:58.439+05:30
54	\N	TOKEN_REFRESHED	Session	38	::1	{"previousSessionId": "36"}	2026-12-01 18:20:33.568+05:30
59	1	LOGOUT	Session	117	::1	{}	2026-12-01 18:46:45.979+05:30
100	\N	TOKEN_REFRESHED	Session	140	127.0.0.1	{"previousSessionId": "139"}	2026-12-01 21:55:31.463+05:30
103	\N	TOKEN_REFRESHED	Session	143	127.0.0.1	{"previousSessionId": "142"}	2026-12-01 22:43:34.542+05:30
659	1	HOLIDAY_CALENDAR_CREATED	HolidayCalendar	1	\N	{"by": "import"}	2026-11-22 18:23:35.378+05:30
660	1	HOLIDAY_CALENDAR_CREATED	HolidayCalendar	2	\N	{"by": "import"}	2026-11-22 18:23:35.396+05:30
661	1	HOLIDAY_CALENDAR_CREATED	HolidayCalendar	3	\N	{"by": "import"}	2026-11-22 18:23:35.403+05:30
662	1	HOLIDAY_CALENDAR_CREATED	HolidayCalendar	4	\N	{"by": "import"}	2026-11-22 18:23:35.42+05:30
663	1	HOLIDAYS_IMPORTED	HolidayCalendar	0	\N	{"failed": 0, "imported": 24, "calendars": 4}	2026-11-22 18:23:35.432+05:30
664	1	EMPLOYEE_CREATED	Employee	1	\N	{"profileId": 2, "employeeCode": "EA-315"}	2026-11-22 18:32:48.921+05:30
665	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["presentAddress", "permanentAddress", "firstName", "lastName", "dateOfBirth", "gender", "maritalStatus", "nationality", "personalMobile", "personalEmail", "officialEmail", "sameAsPresent"], "section": "personal"}	2026-11-22 18:32:48.955+05:30
666	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["employmentType", "employmentStatus", "dateOfJoining", "confirmationDate"], "section": "employment"}	2026-11-22 18:32:48.978+05:30
667	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["legalEntityCountry", "branch", "payrollSite", "department", "designation"], "section": "organization"}	2026-11-22 18:32:49.006+05:30
668	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["shift"], "section": "attendance"}	2026-11-22 18:32:49.026+05:30
669	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["bankName", "iban", "emiratesIdNumber", "labourCardNumber"], "section": "bank"}	2026-11-22 18:32:49.046+05:30
670	1	employee_profile.section_saved	employee	1		{"custom": [], "fields": ["documents"], "section": "documents"}	2026-11-22 18:32:49.066+05:30
671	1	USER_CREATED	User	2	\N	{"profileId": 2, "userTypeId": 4, "passwordGenerated": true}	2026-11-22 18:32:49.321+05:30
672	1	EMPLOYEE_CREATED	Employee	2	\N	{"profileId": 3, "employeeCode": "EA-316"}	2026-11-22 18:33:37.43+05:30
673	1	EMPLOYEE_CREATED	Employee	3	\N	{"profileId": 4, "employeeCode": "EA-317"}	2026-11-22 18:33:37.445+05:30
674	1	EMPLOYEE_CREATED	Employee	4	\N	{"profileId": 6, "employeeCode": "ED-568"}	2026-11-22 18:37:03.803+05:30
675	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["presentAddress", "permanentAddress", "firstName", "lastName", "dateOfBirth", "gender", "maritalStatus", "nationality", "bloodGroup", "personalMobile", "personalEmail", "officialEmail", "sameAsPresent"], "section": "personal"}	2026-11-22 18:37:03.838+05:30
676	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["employmentType", "employmentStatus", "dateOfJoining", "confirmationDate"], "section": "employment"}	2026-11-22 18:37:03.856+05:30
677	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["legalEntityCountry", "branch", "payrollSite", "department", "designation"], "section": "organization"}	2026-11-22 18:37:03.879+05:30
678	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["shift"], "section": "attendance"}	2026-11-22 18:37:03.903+05:30
679	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["bankName", "iban", "emiratesIdNumber", "labourCardNumber"], "section": "bank"}	2026-11-22 18:37:03.912+05:30
680	1	employee_profile.section_saved	employee	4		{"custom": [], "fields": ["documents"], "section": "documents"}	2026-11-22 18:37:03.921+05:30
681	1	USER_CREATED	User	3	\N	{"profileId": 6, "userTypeId": 1, "passwordGenerated": false}	2026-11-22 18:37:04.176+05:30
682	1	ADMIN_PASSWORD_RESET	User	2	\N	{"passwordGenerated": false}	2026-11-22 18:37:06.036+05:30
683	1	EMPLOYEE_CREATED	Employee	5	\N	{"profileId": 7, "employeeCode": "ED-714"}	2026-11-22 18:40:00.409+05:30
684	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["firstName", "lastName", "dateOfBirth", "gender", "maritalStatus", "nationality", "personalMobile", "sameAsPresent"], "section": "personal"}	2026-11-22 18:40:00.443+05:30
685	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["employmentType", "employmentStatus", "employeeCategory", "dateOfJoining", "confirmationDate"], "section": "employment"}	2026-11-22 18:40:00.461+05:30
686	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["legalEntityCountry", "branch", "payrollSite", "department", "designation"], "section": "organization"}	2026-11-22 18:40:00.484+05:30
687	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["shift"], "section": "attendance"}	2026-11-22 18:40:00.507+05:30
688	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["emiratesIdNumber"], "section": "bank"}	2026-11-22 18:40:00.517+05:30
689	1	employee_profile.section_saved	employee	5		{"custom": [], "fields": ["documents"], "section": "documents"}	2026-11-22 18:40:00.537+05:30
690	1	EMPLOYEE_CREATED	Employee	6	\N	{"profileId": 8, "employeeCode": "ED-681"}	2026-11-22 18:41:30.427+05:30
691	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": ["firstName", "lastName", "dateOfBirth", "gender", "maritalStatus", "nationality", "personalMobile", "sameAsPresent"], "section": "personal"}	2026-11-22 18:41:30.469+05:30
692	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": ["employmentType", "employmentStatus", "employeeCategory", "dateOfJoining", "confirmationDate"], "section": "employment"}	2026-11-22 18:41:30.493+05:30
693	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": ["legalEntityCountry", "branch", "payrollSite", "department", "designation"], "section": "organization"}	2026-11-22 18:41:30.526+05:30
694	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": ["shift"], "section": "attendance"}	2026-11-22 18:41:30.551+05:30
695	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": [], "section": "bank"}	2026-11-22 18:41:30.562+05:30
696	1	employee_profile.section_saved	employee	6		{"custom": [], "fields": ["documents"], "section": "documents"}	2026-11-22 18:41:30.578+05:30
697	1	USER_CREATED	User	4	\N	{"profileId": 8, "userTypeId": 1, "passwordGenerated": false}	2026-11-22 18:41:30.829+05:30
698	1	LOGIN_FAILED	User	1	::1	{"reason": "invalid_password"}	2026-11-23 18:16:30.873+05:30
699	1	LOGIN_FAILED	User	1	::1	{"reason": "invalid_password"}	2026-11-23 18:16:52.804+05:30
57	\N	TOKEN_REFRESHED	Session	40	127.0.0.1	{"previousSessionId": "37"}	2026-12-01 18:31:42.543+05:30
58	\N	TOKEN_REFRESHED	Session	117	::1	{"previousSessionId": "39"}	2026-12-01 18:43:24.21+05:30
60	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-01 18:46:50.071+05:30
61	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "118", "mustChangePassword": false}	2026-12-01 18:46:51.227+05:30
69	10	DEV_QUICK_LOGIN	User	5	127.0.0.1	{}	2026-12-01 18:56:55.862+05:30
70	10	LOGIN_SUCCESS	User	5	127.0.0.1	{"sessionId": "122", "mustChangePassword": false}	2026-12-01 18:56:55.94+05:30
76	2	DOCUMENT_CREATED	Document	1	127.0.0.1	{"profileId": 8, "documentTypeId": 7}	2026-12-01 18:58:03.582+05:30
101	\N	TOKEN_REFRESHED	Session	141	127.0.0.1	{"previousSessionId": "140"}	2026-12-01 22:11:31.62+05:30
102	\N	TOKEN_REFRESHED	Session	142	127.0.0.1	{"previousSessionId": "141"}	2026-12-01 22:27:31.467+05:30
700	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "1", "mustChangePassword": true}	2026-11-23 18:17:18.937+05:30
701	1	PASSWORD_CHANGED	User	1	::1	{}	2026-11-23 18:17:50.147+05:30
702	1	PARAMETER_DELETED	Master	220	::1	{"name": "Full Time", "type": "Contract Type"}	2026-11-23 18:20:33.577+05:30
703	1	PARAMETER_DELETED	Master	63	::1	{"name": "Employee", "type": "Contract Type"}	2026-11-23 18:20:36.508+05:30
704	1	PARAMETER_DELETED	Master	221	::1	{"name": "Part Time", "type": "Contract Type"}	2026-11-23 18:20:39.151+05:30
705	1	PARAMETER_DELETED	Master	64	::1	{"name": "Manager", "type": "Contract Type"}	2026-11-23 18:20:41.349+05:30
706	1	PARAMETER_DELETED	Master	222	::1	{"name": "Contract", "type": "Contract Type"}	2026-11-23 18:20:43.829+05:30
707	1	PARAMETER_DELETED	Master	65	::1	{"name": "HR Admin", "type": "Contract Type"}	2026-11-23 18:20:45.804+05:30
708	1	PARAMETER_DELETED	Master	66	::1	{"name": "Payroll Admin", "type": "Contract Type"}	2026-11-23 18:20:48.812+05:30
709	1	PARAMETER_DELETED	Master	223	::1	{"name": "Internship", "type": "Contract Type"}	2026-11-23 18:20:51.191+05:30
710	1	PARAMETER_DELETED	Master	67	::1	{"name": "System Admin", "type": "Contract Type"}	2026-11-23 18:20:54.13+05:30
711	1	PARAMETER_DELETED	Master	55	::1	{"name": "None", "type": "BloodGroup"}	2026-11-23 18:20:59.81+05:30
712	1	PARAMETER_DELETED	Master	56	::1	{"name": "1.25x", "type": "BloodGroup"}	2026-11-23 18:21:03.878+05:30
713	1	PARAMETER_DELETED	Master	57	::1	{"name": "1.5x", "type": "BloodGroup"}	2026-11-23 18:21:07.95+05:30
714	1	PARAMETER_DELETED	Master	58	::1	{"name": "2x", "type": "BloodGroup"}	2026-11-23 18:21:11.421+05:30
715	1	PARAMETER_DELETED	Master	25	::1	{"name": "Parent", "type": "Data Type"}	2026-11-23 18:21:52.425+05:30
716	1	PARAMETER_DELETED	Master	26	::1	{"name": "Spouse", "type": "Data Type"}	2026-11-23 18:21:55.217+05:30
717	1	PARAMETER_DELETED	Master	27	::1	{"name": "Sibling", "type": "Data Type"}	2026-11-23 18:21:58.221+05:30
718	1	PARAMETER_DELETED	Master	28	::1	{"name": "Child", "type": "Data Type"}	2026-11-23 18:22:05.388+05:30
719	1	PARAMETER_DELETED	Master	29	::1	{"name": "Friend", "type": "Data Type"}	2026-11-23 18:22:08.848+05:30
720	1	PARAMETER_DELETED	Master	30	::1	{"name": "Other", "type": "Data Type"}	2026-11-23 18:22:19.815+05:30
721	1	PARAMETER_DELETED	Master	34	::1	{"name": "Management", "type": "Date Range"}	2026-11-23 18:22:29.852+05:30
722	1	PARAMETER_DELETED	Master	33	::1	{"name": "Staff", "type": "Date Range"}	2026-11-23 18:22:32.445+05:30
723	1	PARAMETER_DELETED	Master	35	::1	{"name": "Worker", "type": "Date Range"}	2026-11-23 18:22:36.236+05:30
724	1	SHIFT_DELETED	Master	4	::1	{"name": "Evening"}	2026-11-23 18:23:01.51+05:30
725	1	SHIFT_DELETED	Master	2	::1	{"name": "General"}	2026-11-23 18:23:05.333+05:30
726	1	SHIFT_DELETED	Master	3	::1	{"name": "Morning"}	2026-11-23 18:23:09.279+05:30
727	1	SHIFT_DELETED	Master	5	::1	{"name": "Night"}	2026-11-23 18:23:15.177+05:30
728	1	ATTENDANCE_POLICY_CREATED	AttendanceConfig	4	::1	{}	2026-11-23 18:27:14.697+05:30
729	1	ATTENDANCE_POLICY_ASSIGNED	AttendanceConfig	5	::1	{}	2026-11-23 18:27:18.625+05:30
730	1	ATTENDANCE_POLICY_ASSIGNED	AttendanceConfig	6	::1	{}	2026-11-23 18:27:23.419+05:30
731	1	ATTENDANCE_POLICY_ASSIGNED	AttendanceConfig	7	::1	{}	2026-11-23 18:27:31.431+05:30
732	1	system_configuration.updated	system_configuration	36	::1	{"to": "Emove", "from": null, "name": "Company Name"}	2026-11-23 18:28:23.305+05:30
733	1	system_configuration.updated	system_configuration	37	::1	{"to": "Emove UAE", "from": null, "name": "Legal Name"}	2026-11-23 18:28:23.316+05:30
734	1	branding.updated	application_branding	1	::1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-11-23 18:31:53.297+05:30
735	\N	TOKEN_REFRESHED	Session	2	::1	{"previousSessionId": "1"}	2026-11-23 18:32:37.044+05:30
736	1	LEAVE_SETTINGS_UPDATED	LeaveSettings	1	::1	{"sandwichEnabled": true}	2026-11-23 18:33:03.358+05:30
737	1	LEAVE_POLICY_UPDATED	LeavePolicy	1	::1	{"rulesLocked": false}	2026-11-23 18:39:16.656+05:30
738	1	BRANCH_DELETED	Branch	24	::1	{}	2026-11-23 18:40:40.973+05:30
739	1	BRANCH_DELETED	Branch	22	::1	{}	2026-11-23 18:40:43.531+05:30
740	1	BRANCH_DELETED	Branch	17	::1	{}	2026-11-23 18:40:46.131+05:30
741	1	BRANCH_DELETED	Branch	16	::1	{}	2026-11-23 18:40:48.317+05:30
745	\N	TOKEN_REFRESHED	Session	3	::1	{"previousSessionId": "2"}	2026-11-23 18:48:26.415+05:30
746	1	PARAMETER_DELETED	Master	42	::1	{"name": "1 month", "type": "Dependant Relation"}	2026-11-23 18:50:07.281+05:30
747	1	PARAMETER_DELETED	Master	43	::1	{"name": "2 months", "type": "Dependant Relation"}	2026-11-23 18:50:11.059+05:30
748	1	PARAMETER_DELETED	Master	44	::1	{"name": "3 months", "type": "Dependant Relation"}	2026-11-23 18:50:13.932+05:30
749	1	PARAMETER_DELETED	Master	59	::1	{"name": "Beginner", "type": "Employee Status"}	2026-11-23 18:50:32.389+05:30
750	1	PARAMETER_DELETED	Master	60	::1	{"name": "Intermediate", "type": "Employee Status"}	2026-11-23 18:50:36.509+05:30
751	1	PARAMETER_DELETED	Master	61	::1	{"name": "Advanced", "type": "Employee Status"}	2026-11-23 18:50:39.79+05:30
752	1	PARAMETER_DELETED	Master	62	::1	{"name": "Expert", "type": "Employee Status"}	2026-11-23 18:50:45.427+05:30
753	1	PARAMETER_DELETED	Master	89	::1	{"name": "Head of Household", "type": "W-4 Filing Status"}	2026-11-23 18:51:32.527+05:30
754	1	PARAMETER_DELETED	Master	50	::1	{"name": "Automatic", "type": "Visa Type"}	2026-11-23 18:51:53.359+05:30
755	1	PARAMETER_DELETED	Master	51	::1	{"name": "Manual", "type": "Visa Type"}	2026-11-23 18:51:58.669+05:30
756	1	PARAMETER_DELETED	Master	2	::1	{"name": "Resignation", "type": "User Status"}	2026-11-23 18:52:52.735+05:30
757	1	PARAMETER_DELETED	Master	3	::1	{"name": "Termination", "type": "User Status"}	2026-11-23 18:52:55.484+05:30
62	\N	TOKEN_REFRESHED	Session	119	127.0.0.1	{"previousSessionId": "40"}	2026-12-01 18:47:42.283+05:30
63	1	DEV_QUICK_LOGIN	User	1	127.0.0.1	{}	2026-12-01 18:47:43.524+05:30
64	1	LOGIN_SUCCESS	User	1	127.0.0.1	{"sessionId": "120", "mustChangePassword": false}	2026-12-01 18:47:43.579+05:30
65	1	LEAVE_ACCRUAL_RUN	LeaveCredit	2026-12-01	\N	{"skipped": 0, "credited": 93}	2026-12-01 18:52:15.683+05:30
71	10	LEAVE_MANAGER_APPROVED	LeaveApplication	1	127.0.0.1	{}	2026-12-01 18:57:06.862+05:30
72	1	LOGOUT	Session	120	127.0.0.1	{}	2026-12-01 18:57:19.27+05:30
73	2	DEV_QUICK_LOGIN	User	2	127.0.0.1	{}	2026-12-01 18:57:27.184+05:30
74	2	LOGIN_SUCCESS	User	2	127.0.0.1	{"sessionId": "123", "mustChangePassword": false}	2026-12-01 18:57:27.235+05:30
104	\N	TOKEN_REFRESHED	Session	144	127.0.0.1	{"previousSessionId": "143"}	2026-12-01 22:59:31.49+05:30
758	1	PARAMETER_DELETED	Master	4	::1	{"name": "Retirement", "type": "User Status"}	2026-11-23 18:52:58.921+05:30
759	1	PARAMETER_DELETED	Master	5	::1	{"name": "End of contract", "type": "User Status"}	2026-11-23 18:53:01.354+05:30
760	1	PARAMETER_DELETED	Master	6	::1	{"name": "Absconding", "type": "User Status"}	2026-11-23 18:53:04.636+05:30
761	1	PARAMETER_DELETED	Master	7	::1	{"name": "Other", "type": "User Status"}	2026-11-23 18:53:08.371+05:30
762	1	PARAMETER_DELETED	Master	37	::1	{"name": "On Notice", "type": "Source of hire"}	2026-11-23 18:53:49.282+05:30
763	1	PARAMETER_DELETED	Master	134	::1	{"name": "Web", "type": "Source of hire"}	2026-11-23 18:53:56.421+05:30
764	1	PARAMETER_DELETED	Master	38	::1	{"name": "Inactive", "type": "Source of hire"}	2026-11-23 18:54:18.244+05:30
765	1	PARAMETER_DELETED	Master	91	::1	{"name": "CA", "type": "Passport Type"}	2026-11-23 18:55:30.513+05:30
766	1	PARAMETER_DELETED	Master	90	::1	{"name": "None (TX)", "type": "Passport Type"}	2026-11-23 18:55:33.221+05:30
767	1	PARAMETER_DELETED	Master	92	::1	{"name": "NY", "type": "Passport Type"}	2026-11-23 18:55:36.924+05:30
768	1	PARAMETER_UPDATED	Master	118	::1	{"changes": {"isVisible": true}}	2026-11-23 18:55:39.314+05:30
769	1	PARAMETER_UPDATED	Master	119	::1	{"changes": {"isVisible": true}}	2026-11-23 18:55:40.274+05:30
770	1	PARAMETER_DELETED	Master	69	::1	{"name": "Locked", "type": "Marital Status"}	2026-11-23 18:56:14.904+05:30
771	1	PARAMETER_DELETED	Master	70	::1	{"name": "Disabled", "type": "Marital Status"}	2026-11-23 18:56:27.225+05:30
772	1	PARAMETER_DELETED	Master	8	::1	{"name": "Sales", "type": "Log Type"}	2026-11-23 18:56:49.751+05:30
773	1	PARAMETER_DELETED	Master	10	::1	{"name": "Stores", "type": "Log Type"}	2026-11-23 18:57:39.757+05:30
774	1	PARAMETER_DELETED	Master	12	::1	{"name": "Admin", "type": "Log Type"}	2026-11-23 18:57:43.99+05:30
775	1	PARAMETER_DELETED	Master	15	::1	{"name": "Safety & Procurement", "type": "Log Type"}	2026-11-23 18:57:49.525+05:30
776	1	PARAMETER_DELETED	Master	11	::1	{"name": "Finance", "type": "Log Type"}	2026-11-23 18:57:54.84+05:30
817	\N	TOKEN_REFRESHED	Session	184	::1	{"previousSessionId": "183"}	2026-12-03 16:10:10.824+05:30
822	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-03 16:28:24.703+05:30
823	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "186", "mustChangePassword": false}	2026-12-03 16:28:25.739+05:30
66	8	DEV_QUICK_LOGIN	User	4	127.0.0.1	{}	2026-12-01 18:55:50.623+05:30
67	8	LOGIN_SUCCESS	User	4	127.0.0.1	{"sessionId": "121", "mustChangePassword": false}	2026-12-01 18:55:50.701+05:30
68	8	LEAVE_APPLIED	LeaveApplication	1	127.0.0.1	{"days": 1, "type": "ML-NOCERT", "sandwich": 0}	2026-12-01 18:56:39.629+05:30
88	\N	TOKEN_REFRESHED	Session	128	127.0.0.1	{"previousSessionId": "123"}	2026-12-01 19:13:28.769+05:30
89	\N	TOKEN_REFRESHED	Session	129	127.0.0.1	{"previousSessionId": "122"}	2026-12-01 19:14:42.548+05:30
90	\N	TOKEN_REFRESHED	Session	130	127.0.0.1	{"previousSessionId": "125"}	2026-12-01 19:15:31.438+05:30
91	\N	TOKEN_REFRESHED	Session	131	127.0.0.1	{"previousSessionId": "130"}	2026-12-01 19:31:31.499+05:30
92	\N	TOKEN_REFRESHED	Session	132	127.0.0.1	{"previousSessionId": "131"}	2026-12-01 19:47:31.536+05:30
824	\N	TOKEN_REFRESHED	Session	187	::1	{"previousSessionId": "185"}	2026-12-03 16:39:18.727+05:30
870	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 18:09:10.797+05:30
871	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "215", "mustChangePassword": false}	2026-12-08 18:09:10.815+05:30
872	\N	TOKEN_REFRESHED	Session	216	::1	{"previousSessionId": "215"}	2026-12-08 18:25:37.179+05:30
873	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 18:29:31.785+05:30
874	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "217", "mustChangePassword": false}	2026-12-08 18:29:31.839+05:30
875	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 18:29:47.866+05:30
876	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "218", "mustChangePassword": false}	2026-12-08 18:29:47.883+05:30
877	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 18:29:48.775+05:30
878	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "219", "mustChangePassword": false}	2026-12-08 18:29:48.802+05:30
879	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 18:29:49.165+05:30
880	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "220", "mustChangePassword": false}	2026-12-08 18:29:49.173+05:30
881	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 18:29:49.388+05:30
882	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "221", "mustChangePassword": false}	2026-12-08 18:29:49.394+05:30
883	1	LOGOUT	Session	217	::1	{}	2026-12-08 18:31:40.312+05:30
884	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 18:31:47.769+05:30
885	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "222", "mustChangePassword": false}	2026-12-08 18:31:47.783+05:30
886	8	LOGOUT	Session	222	::1	{}	2026-12-08 18:31:51.861+05:30
887	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 18:32:00.926+05:30
888	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "223", "mustChangePassword": false}	2026-12-08 18:32:00.944+05:30
889	\N	TOKEN_REFRESHED	Session	224	::1	{"previousSessionId": "216"}	2026-12-08 18:43:44.378+05:30
890	\N	TOKEN_REFRESHED	Session	225	::1	{"previousSessionId": "224"}	2026-12-08 18:59:58.802+05:30
891	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:08:25.105+05:30
892	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "226", "mustChangePassword": false}	2026-12-08 19:08:25.119+05:30
893	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:13:11.181+05:30
894	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "227", "mustChangePassword": false}	2026-12-08 19:13:11.193+05:30
895	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:13:46.743+05:30
896	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "228", "mustChangePassword": false}	2026-12-08 19:13:46.764+05:30
897	\N	TOKEN_REFRESHED	Session	229	::1	{"previousSessionId": "225"}	2026-12-08 19:17:15.968+05:30
898	1	LOGOUT	Session	227	::1	{}	2026-12-08 19:17:18.737+05:30
899	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 19:17:22.725+05:30
900	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "230", "mustChangePassword": false}	2026-12-08 19:17:22.747+05:30
901	8	LOGOUT	Session	230	::1	{}	2026-12-08 19:17:46.745+05:30
902	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:17:50.248+05:30
903	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "231", "mustChangePassword": false}	2026-12-08 19:17:50.259+05:30
904	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:19:14.75+05:30
905	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "232", "mustChangePassword": false}	2026-12-08 19:19:14.755+05:30
906	1	branding.updated	application_branding	1	::1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-12-08 19:19:26.798+05:30
907	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 19:20:04.829+05:30
908	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "233", "mustChangePassword": false}	2026-12-08 19:20:04.834+05:30
909	8	LEAVE_APPLIED	LeaveApplication	160	::1	{"days": 3, "type": "AL", "sandwich": 0}	2026-12-08 19:20:04.961+05:30
910	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 19:20:04.978+05:30
911	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "234", "mustChangePassword": false}	2026-12-08 19:20:04.983+05:30
912	10	LEAVE_APPLIED	LeaveApplication	161	::1	{"days": 2, "type": "AL", "sandwich": 0}	2026-12-08 19:20:05.075+05:30
913	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 19:20:05.088+05:30
914	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "235", "mustChangePassword": false}	2026-12-08 19:20:05.095+05:30
915	2	LEAVE_APPLIED	LeaveApplication	162	::1	{"days": 1, "type": "AL", "sandwich": 0}	2026-12-08 19:20:05.136+05:30
916	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:29:47.861+05:30
917	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "236", "mustChangePassword": false}	2026-12-08 19:29:47.887+05:30
918	\N	TOKEN_REFRESHED	Session	237	::1	{"previousSessionId": "231"}	2026-12-08 19:33:48.418+05:30
919	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 19:35:50.002+05:30
920	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "238", "mustChangePassword": false}	2026-12-08 19:35:50.006+05:30
921	\N	TOKEN_REFRESHED	Session	239	::1	{"previousSessionId": "237"}	2026-12-08 19:49:14.732+05:30
922	\N	TOKEN_REFRESHED	Session	240	::1	{"previousSessionId": "238"}	2026-12-08 19:51:07.825+05:30
923	\N	TOKEN_REFRESHED	Session	241	::1	{"previousSessionId": "239"}	2026-12-08 20:04:46.6+05:30
924	1	LOGOUT	Session	241	::1	{}	2026-12-08 20:04:50.38+05:30
925	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 20:04:57.151+05:30
926	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "242", "mustChangePassword": false}	2026-12-08 20:04:57.154+05:30
927	\N	TOKEN_REFRESHED	Session	243	::1	{"previousSessionId": "242"}	2026-12-08 20:05:14.741+05:30
928	1	LOGOUT	Session	240	::1	{}	2026-12-08 20:05:16.122+05:30
929	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 20:05:17.973+05:30
930	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "244", "mustChangePassword": false}	2026-12-08 20:05:17.985+05:30
931	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:09:16.823+05:30
932	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "245", "mustChangePassword": false}	2026-12-08 20:09:16.83+05:30
933	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:09:35.867+05:30
934	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "246", "mustChangePassword": false}	2026-12-08 20:09:35.874+05:30
935	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "personalEmail", "sameAsPresent", "personalMobile", "bloodGroup", "religion", "languages", "officialMobile", "officialEmail", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:09:36.078+05:30
936	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:09:36.16+05:30
937	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["bankName", "bankBranch", "accountHolder", "iban", "swiftCode"], "section": "bank"}	2026-12-08 20:09:36.194+05:30
938	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:09:36.225+05:30
939	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["skills"], "section": "education"}	2026-12-08 20:09:36.251+05:30
940	2	DEPENDANT_CREATED	Dependant	1	::1	{"profileId": 13, "employeeId": 6}	2026-12-08 20:09:36.286+05:30
941	2	DEPENDANT_CREATED	Dependant	2	::1	{"profileId": 14, "employeeId": 6}	2026-12-08 20:09:36.295+05:30
942	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:09:42.02+05:30
943	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "247", "mustChangePassword": false}	2026-12-08 20:09:42.024+05:30
944	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "religion", "firstName", "languages", "bloodGroup", "dateOfBirth", "nationality", "emergencyName", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "officialMobile", "personalMobile", "emergencyNumber"], "section": "personal"}	2026-12-08 20:09:42.116+05:30
945	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:09:42.136+05:30
946	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:09:42.158+05:30
947	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["iban", "bankName", "swiftCode", "bankBranch", "accountHolder"], "section": "bank"}	2026-12-08 20:09:42.171+05:30
948	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:09:42.182+05:30
949	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["skills"], "section": "education"}	2026-12-08 20:09:42.197+05:30
950	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:13:00.23+05:30
951	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "248", "mustChangePassword": false}	2026-12-08 20:13:00.24+05:30
952	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "religion", "firstName", "languages", "bloodGroup", "dateOfBirth", "nationality", "emergencyName", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "officialMobile", "personalMobile", "emergencyNumber"], "section": "personal"}	2026-12-08 20:13:00.435+05:30
953	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "workLocation", "legalEntityCountry"], "section": "organization"}	2026-12-08 20:13:00.465+05:30
954	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:13:00.503+05:30
955	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["iban", "bankName", "swiftCode", "bankBranch", "accountHolder"], "section": "bank"}	2026-12-08 20:13:00.528+05:30
956	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:13:00.556+05:30
957	8	LOGOUT	Session	244	::1	{}	2026-12-08 20:13:07.959+05:30
958	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 20:13:10.812+05:30
959	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "249", "mustChangePassword": false}	2026-12-08 20:13:10.82+05:30
960	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:13:31.064+05:30
961	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "250", "mustChangePassword": false}	2026-12-08 20:13:31.072+05:30
962	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "religion", "firstName", "languages", "bloodGroup", "dateOfBirth", "nationality", "emergencyName", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "officialMobile", "personalMobile", "emergencyNumber"], "section": "personal"}	2026-12-08 20:13:31.281+05:30
963	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "workLocation", "legalEntityCountry"], "section": "organization"}	2026-12-08 20:13:31.322+05:30
964	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:13:31.37+05:30
965	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["iban", "bankName", "swiftCode", "bankBranch", "accountHolder"], "section": "bank"}	2026-12-08 20:13:31.398+05:30
966	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:13:31.413+05:30
967	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:13:42.813+05:30
968	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "251", "mustChangePassword": false}	2026-12-08 20:13:42.82+05:30
969	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "religion", "firstName", "languages", "bloodGroup", "dateOfBirth", "nationality", "emergencyName", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "officialMobile", "personalMobile", "emergencyNumber"], "section": "personal"}	2026-12-08 20:13:43.031+05:30
970	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "workLocation", "legalEntityCountry"], "section": "organization"}	2026-12-08 20:13:43.067+05:30
971	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:13:43.105+05:30
972	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["iban", "bankName", "swiftCode", "bankBranch", "accountHolder"], "section": "bank"}	2026-12-08 20:13:43.133+05:30
973	2	employee_profile.section_saved	employee	6	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:13:43.159+05:30
974	10	LOGOUT	Session	249	::1	{}	2026-12-08 20:14:25.795+05:30
975	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 20:14:28.641+05:30
976	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "252", "mustChangePassword": false}	2026-12-08 20:14:28.649+05:30
977	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 20:14:47.53+05:30
978	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "253", "mustChangePassword": false}	2026-12-08 20:14:47.538+05:30
979	1	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["presentAddress", "permanentAddress", "gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "personalMobile", "bloodGroup", "languages", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:47.644+05:30
980	1	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:47.677+05:30
981	1	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["iban", "bankName", "emiratesIdNumber", "labourCardNumber", "bankBranch", "accountHolder", "swiftCode"], "section": "bank"}	2026-12-08 20:14:47.692+05:30
982	1	DEPENDANT_CREATED	Dependant	3	::1	{"profileId": 15, "employeeId": 1}	2026-12-08 20:14:47.709+05:30
983	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "bloodGroup", "languages", "personalMobile", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:47.747+05:30
984	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["weeklyOff", "shift", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:47.786+05:30
985	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["bankName", "bankBranch", "accountHolder"], "section": "bank"}	2026-12-08 20:14:47.811+05:30
986	1	employee_profile.section_saved	employee	4	::1	{"custom": [], "fields": ["presentAddress", "permanentAddress", "gender", "lastName", "firstName", "bloodGroup", "dateOfBirth", "nationality", "maritalStatus", "officialEmail", "personalEmail", "sameAsPresent", "personalMobile", "languages", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:47.871+05:30
987	1	employee_profile.section_saved	employee	4	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:47.904+05:30
988	1	employee_profile.section_saved	employee	4	::1	{"custom": [], "fields": ["iban", "bankName", "emiratesIdNumber", "labourCardNumber", "bankBranch", "accountHolder", "swiftCode"], "section": "bank"}	2026-12-08 20:14:47.917+05:30
992	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["emiratesIdNumber", "bankName", "bankBranch", "accountHolder", "iban", "swiftCode"], "section": "bank"}	2026-12-08 20:14:48.016+05:30
1000	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["weeklyOff", "shift", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:48.245+05:30
1003	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "bloodGroup", "languages", "personalMobile", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:48.326+05:30
1014	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:53.854+05:30
989	1	DEPENDANT_CREATED	Dependant	4	::1	{"profileId": 16, "employeeId": 4}	2026-12-08 20:14:47.933+05:30
990	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "sameAsPresent", "personalMobile", "bloodGroup", "languages", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:47.966+05:30
1008	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 20:14:53.61+05:30
1009	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "254", "mustChangePassword": false}	2026-12-08 20:14:53.613+05:30
1011	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["workLocation", "legalEntityCountry", "department", "designation"], "section": "organization"}	2026-12-08 20:14:53.752+05:30
1013	1	employee_profile.section_saved	employee	4	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:53.812+05:30
1015	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:53.89+05:30
991	1	employee_profile.section_saved	employee	5	::1	{"custom": [], "fields": ["shift", "weeklyOff", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:48.005+05:30
993	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "firstName", "middleName", "nationality", "officialEmail", "personalEmail", "dateOfBirth", "maritalStatus", "bloodGroup", "languages", "personalMobile", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:48.055+05:30
994	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["weeklyOff", "shift", "otAmountOverride"], "section": "attendance"}	2026-12-08 20:14:48.092+05:30
996	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:14:48.126+05:30
1006	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:14:48.375+05:30
1007	1	DEPENDANT_CREATED	Dependant	6	::1	{"profileId": 18, "employeeId": 9}	2026-12-08 20:14:48.39+05:30
1010	1	employee_profile.section_saved	employee	1	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:53.705+05:30
1012	1	employee_profile.section_saved	employee	2	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:14:53.772+05:30
1016	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:14:58.079+05:30
1017	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "255", "mustChangePassword": false}	2026-12-08 20:14:58.082+05:30
1018	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 20:14:58.12+05:30
1019	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "256", "mustChangePassword": false}	2026-12-08 20:14:58.123+05:30
995	1	employee_profile.section_saved	employee	7	::1	{"custom": [], "fields": ["bankName", "bankBranch", "accountHolder", "iban", "swiftCode"], "section": "bank"}	2026-12-08 20:14:48.111+05:30
997	1	DEPENDANT_CREATED	Dependant	5	::1	{"profileId": 17, "employeeId": 7}	2026-12-08 20:14:48.149+05:30
1002	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["documents"], "section": "documents"}	2026-12-08 20:14:48.284+05:30
1004	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:48.343+05:30
998	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["presentAddress", "gender", "lastName", "firstName", "dateOfBirth", "nationality", "maritalStatus", "bloodGroup", "languages", "personalMobile", "officialMobile", "emergencyName", "emergencyNumber"], "section": "personal"}	2026-12-08 20:14:48.203+05:30
999	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["branch", "department", "designation", "payrollSite", "legalEntityCountry", "workLocation"], "section": "organization"}	2026-12-08 20:14:48.221+05:30
1001	1	employee_profile.section_saved	employee	8	::1	{"custom": [], "fields": ["bankName", "bankBranch", "accountHolder", "iban", "swiftCode"], "section": "bank"}	2026-12-08 20:14:48.263+05:30
1005	1	employee_profile.section_saved	employee	9	::1	{"custom": [], "fields": ["bankName", "bankBranch", "accountHolder", "iban", "swiftCode"], "section": "bank"}	2026-12-08 20:14:48.36+05:30
1020	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 20:19:57.202+05:30
1021	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "257", "mustChangePassword": false}	2026-12-08 20:19:57.218+05:30
1022	1	DEPENDANT_CREATED	Dependant	7	::1	{"profileId": 19, "employeeId": 6}	2026-12-08 20:19:57.333+05:30
1023	1	DEPENDANT_CREATED	Dependant	8	::1	{"profileId": 20, "employeeId": 6}	2026-12-08 20:19:57.346+05:30
1024	\N	TOKEN_REFRESHED	Session	258	::1	{"previousSessionId": "243"}	2026-12-08 20:21:56.625+05:30
1025	8	LOGOUT	Session	252	::1	{}	2026-12-08 20:28:46.132+05:30
1026	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 20:28:49.354+05:30
1027	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "259", "mustChangePassword": false}	2026-12-08 20:28:49.368+05:30
1028	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:32:42.036+05:30
1029	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "260", "mustChangePassword": false}	2026-12-08 20:32:42.043+05:30
1030	8	LOGOUT	Session	258	::1	{}	2026-12-08 20:32:45.84+05:30
1031	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 20:32:52.248+05:30
1032	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "261", "mustChangePassword": false}	2026-12-08 20:32:52.26+05:30
1033	\N	TOKEN_REFRESHED	Session	262	::1	{"previousSessionId": "259"}	2026-12-08 20:46:40.178+05:30
1034	\N	TOKEN_REFRESHED	Session	263	::1	{"previousSessionId": "261"}	2026-12-08 20:53:41.79+05:30
1035	\N	TOKEN_REFRESHED	Session	264	::1	{"previousSessionId": "262"}	2026-12-08 21:02:46.111+05:30
1036	1	branding.updated	application_branding	1	::1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-12-08 21:03:00.07+05:30
1037	1	branding.updated	application_branding	1	::1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-12-08 21:03:22.012+05:30
1038	1	LOGOUT	Session	264	::1	{}	2026-12-08 21:04:08.687+05:30
1039	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 21:04:11.209+05:30
1040	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "265", "mustChangePassword": false}	2026-12-08 21:04:11.226+05:30
1041	8	LOGOUT	Session	265	::1	{}	2026-12-08 21:04:30.379+05:30
1042	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:04:32.288+05:30
1043	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "266", "mustChangePassword": false}	2026-12-08 21:04:32.303+05:30
1044	10	LOGOUT	Session	266	::1	{}	2026-12-08 21:04:33.972+05:30
1045	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 21:04:35.91+05:30
1046	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "267", "mustChangePassword": false}	2026-12-08 21:04:35.913+05:30
1047	2	LOGOUT	Session	267	::1	{}	2026-12-08 21:04:38.75+05:30
1048	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 21:04:40.294+05:30
1049	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "268", "mustChangePassword": false}	2026-12-08 21:04:40.304+05:30
1050	8	LOGOUT	Session	268	::1	{}	2026-12-08 21:04:45.304+05:30
1051	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:04:47.494+05:30
1052	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "269", "mustChangePassword": false}	2026-12-08 21:04:47.505+05:30
1053	10	LOGOUT	Session	269	::1	{}	2026-12-08 21:07:43.916+05:30
1054	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 21:07:45.328+05:30
1055	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "270", "mustChangePassword": false}	2026-12-08 21:07:45.347+05:30
1056	1	branding.updated	application_branding	1	::1	{"changed": ["appName", "primaryColor", "secondaryColor", "accentColor", "loginBrandingText", "footerText"]}	2026-12-08 21:07:53.787+05:30
1057	\N	TOKEN_REFRESHED	Session	271	::1	{"previousSessionId": "263"}	2026-12-08 21:14:53.575+05:30
1058	1	LOGOUT	Session	270	::1	{}	2026-12-08 21:17:42.52+05:30
1059	2	DEV_QUICK_LOGIN	User	2	::1	{}	2026-12-08 21:17:44.522+05:30
1060	2	LOGIN_SUCCESS	User	2	::1	{"sessionId": "272", "mustChangePassword": false}	2026-12-08 21:17:44.538+05:30
1061	2	LOGOUT	Session	272	::1	{}	2026-12-08 21:17:46.459+05:30
1062	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:17:50.351+05:30
1063	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "273", "mustChangePassword": false}	2026-12-08 21:17:50.363+05:30
1064	10	LOGOUT	Session	273	::1	{}	2026-12-08 21:18:00.911+05:30
1065	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 21:18:03.927+05:30
1066	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "274", "mustChangePassword": false}	2026-12-08 21:18:03.939+05:30
1067	1	LOGOUT	Session	274	::1	{}	2026-12-08 21:18:50.488+05:30
1068	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:18:52.18+05:30
1069	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "275", "mustChangePassword": false}	2026-12-08 21:18:52.185+05:30
1070	2	LOGOUT	Session	271	::1	{}	2026-12-08 21:19:42.885+05:30
1071	10	LOGOUT	Session	275	::1	{}	2026-12-08 21:19:47.688+05:30
1072	8	DEV_QUICK_LOGIN	User	4	::1	{}	2026-12-08 21:19:49.234+05:30
1073	8	LOGIN_SUCCESS	User	4	::1	{"sessionId": "276", "mustChangePassword": false}	2026-12-08 21:19:49.246+05:30
1074	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:19:50.9+05:30
1075	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "277", "mustChangePassword": false}	2026-12-08 21:19:50.91+05:30
1076	8	LOGOUT	Session	276	::1	{}	2026-12-08 21:22:22.927+05:30
1077	10	DEV_QUICK_LOGIN	User	5	::1	{}	2026-12-08 21:22:25.33+05:30
1078	10	LOGIN_SUCCESS	User	5	::1	{"sessionId": "278", "mustChangePassword": false}	2026-12-08 21:22:25.346+05:30
1079	10	LOGOUT	Session	278	::1	{}	2026-12-08 21:22:59.801+05:30
1080	1	DEV_QUICK_LOGIN	User	1	::1	{}	2026-12-08 21:23:31.026+05:30
1081	1	LOGIN_SUCCESS	User	1	::1	{"sessionId": "279", "mustChangePassword": false}	2026-12-08 21:23:31.035+05:30
\.


--
-- Data for Name: branches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.branches (id, code, name, "countryCode", timezone, address, city, phone, email, "isActive", "sortOrder", "createdAt", "updatedAt", "employeeCodePrefix") FROM stdin;
25	IND	India	IN	\N	\N	\N	\N	\N	t	3	2026-11-22 23:52:48.214+05:30	2026-11-22 23:52:48.214+05:30	\N
26	NEP	Nepal	NP	\N	\N	Kathmandu	\N	\N	t	4	2026-11-22 23:52:48.214+05:30	2026-11-22 23:52:48.214+05:30	\N
20	AUH	Abudhabi	AE	\N	\N	Abu Dhabi	\N	\N	t	2	2026-11-22 23:51:39.603+05:30	2026-11-22 23:52:48.214+05:30	EA-
19	DXB	Dubai Head Office	AE	\N	\N	Dubai	\N	\N	t	1	2026-11-22 23:51:39.603+05:30	2026-11-24 06:31:38.761+05:30	EA-
\.


--
-- Data for Name: countries; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.countries (id, "isoCode", name, "currencyCode", "defaultTimezone", "defaultLanguage", "dateFormat", "isActive", "createdAt", "updatedAt") FROM stdin;
1	AE	United Arab Emirates	AED	Asia/Dubai	en	DD/MM/YYYY	t	2026-11-22 23:52:48.214+05:30	2026-11-22 23:52:48.214+05:30
2	IN	India	INR	Asia/Kolkata	en	DD/MM/YYYY	t	2026-11-22 23:52:48.214+05:30	2026-11-22 23:52:48.214+05:30
3	NP	Nepal	NPR	Asia/Kathmandu	en	DD/MM/YYYY	t	2026-11-22 23:52:48.214+05:30	2026-11-22 23:52:48.214+05:30
\.


--
-- Data for Name: custom_field_definitions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.custom_field_definitions (id, code, label, "tabKey", "sectionName", "fieldType", options, "countryCode", "isRequired", "isSensitive", "helpText", "isActive", "displayOrder", "createdByProfileId", "createdAt", placeholder) FROM stdin;
\.


--
-- Data for Name: custom_field_values; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.custom_field_values (id, "employeeId", "definitionId", value, "updatedAt") FROM stdin;
\.


--
-- Data for Name: dependants; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.dependants (id, "dependantProfileId", "employeeProfileId", "relationTypeId") FROM stdin;
1	13	8	142
2	14	8	144
3	15	2	145
4	16	6	145
5	17	10	145
6	18	12	145
7	19	8	145
8	20	8	145
\.


--
-- Data for Name: document_files; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.document_files (id, "documentId", "fileId", "fieldId", "isCurrent", "uploadedById", "createdAt") FROM stdin;
\.


--
-- Data for Name: document_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.document_types (id, name, "isActive", "hasExpiry", "countryCodes", "allowMultiple") FROM stdin;
2	Passport	t	t	{}	t
3	Work Permit	t	t	{AE}	t
4	Emirates Id	t	t	{AE}	t
5	Health Insurance	t	t	{AE}	t
6	Trade License	t	t	{AE}	t
7	Driving License	t	t	{}	t
8	NOL	t	f	{AE}	t
9	Visa	t	t	{AE}	t
10	Traffic Fine	t	f	{AE}	t
11	Warning Letter	t	f	{}	t
12	Accident Document	t	f	{AE}	t
\.


--
-- Data for Name: documents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.documents (id, "documentTypeId", "profileId", "issueDate", "expiryDate", "identityNoEnc", "identityNoHash", "documentTitle", remarks, "isActive", "isSelf", "companyId", "createdAt", "createdById", "updatedAt") FROM stdin;
1	7	8	2026-12-01	2036-10-15	PLAINTEXT:test	1c8b7b95691079a6e0007433bceb7bc0646fc1ede6bf8b532765f1755e859076	DD	test	t	t	\N	2026-12-01 18:58:03.506+05:30	2	2026-12-01 18:58:03.506+05:30
2	7	8	2026-12-01	2036-10-15	PLAINTEXT:test	1c8b7b95691079a6e0007433bceb7bc0646fc1ede6bf8b532765f1755e859076	DD	test	t	t	\N	2026-12-01 18:58:03.51+05:30	2	2026-12-01 18:58:03.51+05:30
3	12	8	\N	\N	PLAINTEXT:dfg	cfaf5f25bc0ac5c7c0bdb35d6966b62148fcbe50bd51bcbf636758194d0987fd	test	dfg	t	t	\N	2026-12-01 19:01:19.252+05:30	1	2026-12-01 19:01:19.252+05:30
\.


--
-- Data for Name: employee_code_sequences; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_code_sequences ("parameterId", "lastNumber") FROM stdin;
\.


--
-- Data for Name: employee_highlights; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_highlights (id, "employeeId", kind, title, detail, tag, "eventDate", current, target, "createdAt") FROM stdin;
91	1	CAREER	Group HR Manager	Joined	Dubai	2019-08-01	\N	\N	2026-12-09 01:44:47.717+05:30
92	1	CAREER	Group HR Manager	Confirmed	Current role	2019-11-01	\N	\N	2026-12-09 01:44:47.718+05:30
93	1	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:47.719+05:30
94	1	AWARD	Perfect attendance	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:47.72+05:30
95	1	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:47.721+05:30
96	1	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:47.722+05:30
97	1	GOAL	Training hours	\N	\N	\N	20	40	2026-12-09 01:44:47.722+05:30
98	1	GOAL	Yearly objectives	\N	\N	\N	55	100	2026-12-09 01:44:47.723+05:30
99	1	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:47.723+05:30
100	1	ASSET	Staff access card	Issued 2019	\N	2019-08-01	\N	\N	2026-12-09 01:44:47.723+05:30
101	2	CAREER	Pro	Joined	Dubai	2022-01-02	\N	\N	2026-12-09 01:44:47.84+05:30
102	2	CAREER	Pro	Confirmed	Current role	2022-04-01	\N	\N	2026-12-09 01:44:47.84+05:30
103	2	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:47.841+05:30
104	2	AWARD	Best idea	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:47.841+05:30
105	2	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:47.841+05:30
106	2	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:47.842+05:30
107	2	GOAL	Training hours	\N	\N	\N	22	40	2026-12-09 01:44:47.842+05:30
108	2	GOAL	Yearly objectives	\N	\N	\N	60	100	2026-12-09 01:44:47.842+05:30
109	2	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:47.843+05:30
110	2	ASSET	Staff access card	Issued 2022	\N	2022-01-02	\N	\N	2026-12-09 01:44:47.843+05:30
111	4	CAREER	Administrative officer	Joined	Dubai	2024-05-01	\N	\N	2026-12-09 01:44:47.94+05:30
112	4	CAREER	Administrative officer	Confirmed	Current role	2024-08-01	\N	\N	2026-12-09 01:44:47.941+05:30
113	4	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:47.941+05:30
114	4	AWARD	Perfect attendance	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:47.942+05:30
115	4	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:47.942+05:30
116	4	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:47.942+05:30
117	4	GOAL	Training hours	\N	\N	\N	24	40	2026-12-09 01:44:47.943+05:30
118	4	GOAL	Yearly objectives	\N	\N	\N	65	100	2026-12-09 01:44:47.943+05:30
119	4	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:47.943+05:30
120	4	ASSET	Staff access card	Issued 2024	\N	2024-05-01	\N	\N	2026-12-09 01:44:47.944+05:30
121	5	CAREER	Carpenter	Joined	Dubai	2026-04-25	\N	\N	2026-12-09 01:44:48.027+05:30
122	5	CAREER	Carpenter	Confirmed	Current role	2026-07-01	\N	\N	2026-12-09 01:44:48.028+05:30
123	5	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:48.028+05:30
124	5	AWARD	Best idea	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:48.028+05:30
125	5	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:48.029+05:30
126	5	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:48.029+05:30
127	5	GOAL	Training hours	\N	\N	\N	26	40	2026-12-09 01:44:48.029+05:30
128	5	GOAL	Yearly objectives	\N	\N	\N	70	100	2026-12-09 01:44:48.03+05:30
129	5	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:48.03+05:30
130	5	ASSET	Staff access card	Issued 2026	\N	2026-04-25	\N	\N	2026-12-09 01:44:48.03+05:30
131	7	CAREER	Operations Manager	Joined	Dubai	2017-07-29	\N	\N	2026-12-09 01:44:48.156+05:30
132	7	CAREER	Operations Manager	Confirmed	Current role	2017-10-01	\N	\N	2026-12-09 01:44:48.156+05:30
133	7	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:48.157+05:30
134	7	AWARD	Perfect attendance	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:48.157+05:30
135	7	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:48.158+05:30
136	7	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:48.158+05:30
137	7	GOAL	Training hours	\N	\N	\N	28	40	2026-12-09 01:44:48.159+05:30
138	7	GOAL	Yearly objectives	\N	\N	\N	75	100	2026-12-09 01:44:48.159+05:30
139	7	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:48.16+05:30
140	7	ASSET	Staff access card	Issued 2017	\N	2017-07-29	\N	\N	2026-12-09 01:44:48.16+05:30
141	8	CAREER	Packer	Joined	Dubai	2023-09-18	\N	\N	2026-12-09 01:44:48.297+05:30
142	8	CAREER	Packer	Confirmed	Current role	2023-12-01	\N	\N	2026-12-09 01:44:48.297+05:30
143	8	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:48.297+05:30
144	8	AWARD	Best idea	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:48.298+05:30
145	8	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:48.298+05:30
146	8	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:48.298+05:30
147	8	GOAL	Training hours	\N	\N	\N	30	40	2026-12-09 01:44:48.299+05:30
148	8	GOAL	Yearly objectives	\N	\N	\N	80	100	2026-12-09 01:44:48.299+05:30
149	8	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:48.299+05:30
150	8	ASSET	Staff access card	Issued 2023	\N	2023-09-18	\N	\N	2026-12-09 01:44:48.3+05:30
151	9	CAREER	HR Assistant	Joined	Dubai	2026-03-09	\N	\N	2026-12-09 01:44:48.396+05:30
152	9	CAREER	HR Assistant	Confirmed	Current role	2026-06-01	\N	\N	2026-12-09 01:44:48.396+05:30
153	9	AWARD	Team player	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:44:48.397+05:30
154	9	AWARD	Perfect attendance	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:44:48.397+05:30
155	9	KUDOS	Priya Nair	Always ready to help the team.	\N	2026-10-12	\N	\N	2026-12-09 01:44:48.397+05:30
156	9	KUDOS	Omar Ali	Reliable and quick to respond.	\N	2026-11-18	\N	\N	2026-12-09 01:44:48.398+05:30
157	9	GOAL	Training hours	\N	\N	\N	32	40	2026-12-09 01:44:48.398+05:30
158	9	GOAL	Yearly objectives	\N	\N	\N	85	100	2026-12-09 01:44:48.398+05:30
159	9	TRAINING	Workplace safety	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:44:48.399+05:30
160	9	ASSET	Staff access card	Issued 2026	\N	2026-03-09	\N	\N	2026-12-09 01:44:48.399+05:30
73	6	CAREER	IT Support Engineer	Joined	Dubai	2026-01-05	\N	\N	2026-12-09 01:43:43.184+05:30
74	6	CAREER	Systems Administrator	Confirmed	Probation cleared	2026-03-01	\N	\N	2026-12-09 01:43:43.185+05:30
75	6	CAREER	Senior Systems Engineer	Promotion	Grade G3	2026-05-01	\N	\N	2026-12-09 01:43:43.186+05:30
76	6	CAREER	Moved to Dubai Head Office	Transfer	Branch change	2026-07-01	\N	\N	2026-12-09 01:43:43.186+05:30
77	6	CAREER	IT Manager	Promotion	Current role	2026-10-01	\N	\N	2026-12-09 01:43:43.187+05:30
78	6	AWARD	Perfect attendance	Q1 2026	\N	2026-03-31	\N	\N	2026-12-09 01:43:43.187+05:30
79	6	AWARD	Best idea	Q2 2026	\N	2026-06-30	\N	\N	2026-12-09 01:43:43.188+05:30
80	6	AWARD	Team player	Q3 2026	\N	2026-09-30	\N	\N	2026-12-09 01:43:43.188+05:30
81	6	AWARD	Star performer	Nov 2026	\N	2026-11-30	\N	\N	2026-12-09 01:43:43.188+05:30
82	6	KUDOS	Sujay CM	Got the office network back in an hour.	\N	2026-11-20	\N	\N	2026-12-09 01:43:43.189+05:30
83	6	KUDOS	Saritha Devi	Very patient with new joiners.	\N	2026-10-12	\N	\N	2026-12-09 01:43:43.19+05:30
84	6	KUDOS	Priya Nair	Made the laptop rollout painless.	\N	2026-09-03	\N	\N	2026-12-09 01:43:43.19+05:30
85	6	GOAL	Close support tickets	\N	\N	\N	90	120	2026-12-09 01:43:43.19+05:30
86	6	GOAL	Cloud migration	\N	\N	\N	60	100	2026-12-09 01:43:43.191+05:30
87	6	GOAL	Training hours	\N	\N	\N	28	40	2026-12-09 01:43:43.191+05:30
88	6	TRAINING	Cyber security awareness	Certificate · Mar 2026	\N	2026-03-10	\N	\N	2026-12-09 01:43:43.191+05:30
89	6	TRAINING	Cloud fundamentals	In progress	\N	2026-11-01	\N	\N	2026-12-09 01:43:43.192+05:30
90	6	ASSET	Laptop · Dell Latitude	Issued Jan 2026	\N	2026-01-05	\N	\N	2026-12-09 01:43:43.192+05:30
\.


--
-- Data for Name: employee_holiday_calendars; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_holiday_calendars (id, "employeeId", "calendarId", "effectiveFrom", "effectiveTo") FROM stdin;
\.


--
-- Data for Name: employee_profile_sections; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_profile_sections (id, "employeeId", "sectionKey", data, "updatedByProfileId", "updatedAt") FROM stdin;
6	1	documents	{"documents": [{"documentType": "Passport", "documentNumber": "T8174756"}, {"documentType": "Emirates ID", "documentNumber": "78419783716214"}, {"documentType": "Visa", "documentNumber": "78419783716214"}]}	1	2026-11-22 18:32:49.064+05:30
12	4	documents	{"documents": [{"documentType": "Passport", "documentNumber": "L1393276"}, {"documentType": "Emirates ID", "documentNumber": "784199354628168"}, {"documentType": "Visa", "documentNumber": "784199354628168"}]}	1	2026-11-22 18:37:03.92+05:30
18	5	documents	{"documents": [{"documentType": "Passport", "documentNumber": "C3134406"}, {"documentType": "Emirates ID", "documentNumber": "784200615535935"}, {"documentType": "Visa", "documentNumber": "201/2026/2534073"}]}	1	2026-11-22 18:40:00.536+05:30
2	1	employment	{"dateOfJoining": "2019-08-01", "rejoiningDate": "2026-01-01", "employmentType": "Permanent", "confirmationDate": "2019-08-01", "employeeCategory": "White Collar", "employmentStatus": "Active"}	1	2026-11-22 19:37:18.966+05:30
8	4	employment	{"dateOfJoining": "2024-05-01", "rejoiningDate": "2026-01-01", "employmentType": "Permanent", "confirmationDate": "2024-05-01", "employeeCategory": "White Collar", "employmentStatus": "Active"}	1	2026-11-22 19:37:18.981+05:30
14	5	employment	{"dateOfJoining": "2026-04-25", "rejoiningDate": "2026-04-25", "employmentType": "Permanent", "confirmationDate": "2026-04-25", "employeeCategory": "Blue Collar", "employmentStatus": "Active"}	1	2026-11-22 19:37:18.984+05:30
25	7	employment	{"dateOfJoining": "2017-07-29", "rejoiningDate": "2026-01-01", "employmentType": "Permanent", "confirmationDate": "2017-07-29", "employeeCategory": "White Collar", "employmentStatus": "Active"}	1	2026-11-24 07:21:53.236+05:30
20	6	employment	{"dateOfJoining": "2026-01-05", "rejoiningDate": "2026-01-05", "employmentType": "Permanent", "confirmationDate": "2026-01-05", "employeeCategory": "White Collar", "employmentStatus": "Active", "reportingManager": "7"}	1	2026-11-24 07:23:08.168+05:30
29	7	access	{"username": "EA-316", "accessRole": "Manager", "loginStatus": "Active", "loginEnabled": "Yes"}	1	2026-11-24 08:41:19.13+05:30
37	8	employment	{"dateOfJoining": "2023-09-18", "rejoiningDate": "2023-09-18", "employmentType": "Permanent", "confirmationDate": "2023-09-18", "employeeCategory": "Blue Collar", "employmentStatus": "Active", "reportingManager": "7"}	1	2026-11-24 13:01:45.038+05:30
40	9	employment	{"dateOfJoining": "2026-03-09", "rejoiningDate": "2026-09-03", "employmentType": "Permanent", "confirmationDate": "2026-03-09", "employeeCategory": "White Collar", "employmentStatus": "Active", "reportingManager": "1"}	1	2026-11-24 13:07:17.684+05:30
42	9	attendance	{"shift": "9", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-11-24 13:08:43.318+05:30
43	9	access	{"username": "EA-318", "accessRole": "HRAdmin", "loginStatus": "Active", "loginEnabled": "Yes"}	1	2026-11-24 13:09:33.032+05:30
46	6	access	{"username": "ED-681", "accessRole": "Executive", "loginStatus": "Active", "loginEnabled": "Yes"}	1	2026-11-24 19:52:14.028+05:30
4	1	attendance	{"shift": "9", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:47.672+05:30
21	6	organization	{"branch": "19", "department": "IT", "designation": "IT MANAGER", "payrollSite": "19", "workLocation": "Head office, 3rd floor", "legalEntityCountry": "AE"}	2	2026-12-08 20:13:43.065+05:30
5	1	bank	{"iban": "PLAINTEXT:AE200260001015787228001", "bankName": "ENBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Saritha Devi Rajagopalan", "emiratesIdNumber": "PLAINTEXT:78419783716214", "labourCardNumber": "123404115"}	1	2026-12-08 20:14:47.691+05:30
7	4	personal	{"gender": "Male", "lastName": "Anandhan", "firstName": "Vishnu", "languages": ["English", "Hindi"], "bloodGroup": "O+", "dateOfBirth": "1993-09-25", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Single", "officialEmail": "hrcoordinator@emoversuae.com", "personalEmail": "hrcoordinator@emoversuae.com", "sameAsPresent": "No", "officialMobile": "+971 50 000 0203", "personalMobile": "0565835884", "presentAddress": ["", "", "", "Alquoz", "", ""], "emergencyNumber": "+971 50 000 0303", "permanentAddress": ["", "", "", "Kumbil House, Perakam Post, Guruvayoor, 680506", "", ""]}	1	2026-12-08 20:14:47.867+05:30
10	4	attendance	{"shift": "11", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:47.895+05:30
11	4	bank	{"iban": "PLAINTEXT:AE430030012547350910001", "bankName": "ADCB", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Vishnu Anandhan", "emiratesIdNumber": "PLAINTEXT:784199354628168", "labourCardNumber": "114235311"}	1	2026-12-08 20:14:47.916+05:30
16	5	attendance	{"shift": "10", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:48+05:30
17	5	bank	{"iban": "v1:v1:rTjN17N7v/6NnFfgGRJpog==:rICYM+oJycW0+vtGyDVfJg==:c/3Z3ZNgSOsAPZcJ0NwKHl8eE97rj9g=", "bankName": "Emirates NBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Abdul Samad", "emiratesIdNumber": "PLAINTEXT:784200615535935"}	1	2026-12-08 20:14:48.015+05:30
36	8	personal	{"gender": "Female", "lastName": "Sunar", "firstName": "Binu", "languages": ["English", "Hindi"], "bloodGroup": "B+", "dateOfBirth": "2002-03-24", "nationality": "Nepali", "emergencyName": "Sample Contact", "maritalStatus": "Single", "officialMobile": "+971 50 000 0206", "personalMobile": "+971 50 000 0106", "presentAddress": ["Dubai", "Dubai", "Al Barsha", "Sample Street", "Building 6", "00000"], "emergencyNumber": "+971 50 000 0306"}	1	2026-12-08 20:14:48.202+05:30
38	8	organization	{"branch": "20", "department": "Operations", "designation": "Packer", "payrollSite": "19", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:48.219+05:30
41	9	organization	{"branch": "20", "department": "HR", "designation": "HR Assistant", "payrollSite": "20", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:48.341+05:30
3	1	organization	{"branch": "20", "department": "HR", "designation": "Group HR Manager", "payrollSite": "20", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:53.704+05:30
9	4	organization	{"branch": "19", "department": "HR", "designation": "Administrative officer", "payrollSite": "19", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:53.811+05:30
15	5	organization	{"branch": "19", "department": "Operations", "designation": "Carpenter", "payrollSite": "19", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:53.853+05:30
26	7	organization	{"branch": "19", "department": "Operations", "designation": "Operations Manager", "payrollSite": "19", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:53.888+05:30
35	1	access	{"username": "EA-272", "accessRole": "Manager", "loginStatus": "Active", "loginEnabled": "Yes"}	2	2026-12-03 15:56:36.271+05:30
48	2	employment	{"dateOfJoining": "2022-01-03", "employmentType": "Permanent", "confirmationDate": "2022-01-03", "employeeCategory": "White Collar", "employmentStatus": "Active", "reportingManager": "1"}	1	2026-12-07 16:24:39.469+05:30
49	2	access	{"username": "EA-320", "accessRole": "PRO", "loginStatus": "Active", "loginEnabled": "Yes"}	1	2026-12-07 16:26:13.166+05:30
91	5	education	{"skills": [{"skill": "Carpenter", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:48.022+05:30
19	6	personal	{"gender": "Male", "lastName": "REMABHAI", "religion": "Hindu", "firstName": "ARUN PADMAKUMAR", "languages": ["English", "Hindi", "Malayalam"], "bloodGroup": "B+", "dateOfBirth": "1990-08-12", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Married", "officialEmail": "arun.sample@example.com", "personalEmail": "mohsin.sayed@emqube.com", "sameAsPresent": "No", "officialMobile": "+971 50 000 0681", "personalMobile": "0123456789", "presentAddress": ["Dubai", "Dubai", "Al Barsha", "Sample Street", "Building 12", "00000"], "emergencyNumber": "+971 50 000 2210"}	2	2026-12-08 20:13:43.029+05:30
22	6	attendance	{"shift": "11", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	2	2026-12-08 20:13:43.099+05:30
23	6	bank	{"iban": "v1:v1:q+MTmC3Cf9g+2JqKVQKhgQ==:UzfF+9dDWVIHc67XFU/oog==:qkR1sStK5ultbOTMba9RNFyC0HyzUAI=", "bankName": "Emirates NBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "ARUN PADMAKUMAR REMABHAI"}	2	2026-12-08 20:13:43.132+05:30
24	6	documents	{"documents": [{"issueDate": "2017-01-24", "expiryDate": "2027-01-23", "documentType": "Passport", "documentNumber": "W0090587"}, {"issueDate": "2026-01-05", "expiryDate": "2028-01-04", "documentType": "Visa", "documentNumber": "SAMPLE-9034"}, {"issueDate": "2026-01-05", "expiryDate": "2028-01-04", "documentType": "Emirates ID", "documentNumber": "SAMPLE-1176"}]}	2	2026-12-08 20:13:43.158+05:30
27	7	personal	{"gender": "Male", "lastName": "MURALEEDHARAN", "firstName": "Sujay CM", "languages": ["English", "Hindi"], "bloodGroup": "A+", "middleName": "CHANDRIKA", "dateOfBirth": "1989-05-14", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Married", "officialEmail": "shradha@emqube.com", "personalEmail": "pradnya@emqube.com", "officialMobile": "+971 50 000 0205", "personalMobile": "+971 50 000 0105", "presentAddress": ["Dubai", "Dubai", "Al Barsha", "Sample Street", "Building 5", "00000"], "emergencyNumber": "+971 50 000 0305"}	1	2026-12-08 20:14:48.053+05:30
54	6	education	{"skills": [{"skill": "Network administration", "proficiency": "Expert"}, {"skill": "Cloud infrastructure", "proficiency": "Advanced"}, {"skill": "Team leadership", "proficiency": "Intermediate"}]}	2	2026-12-08 20:09:42.196+05:30
1	1	personal	{"gender": "Female", "lastName": "Rajagopalan", "firstName": "Saritha Devi", "languages": ["English", "Hindi"], "bloodGroup": "A+", "dateOfBirth": "1978-05-15", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Married", "officialEmail": "saritha@emoversuae.com", "personalEmail": "saritha@emoversuae.com", "sameAsPresent": "No", "officialMobile": "+971 50 000 0201", "personalMobile": "0509831390", "presentAddress": ["", "", "", "MBZ-24, Villa no: 14, Mussaffa", "", ""], "emergencyNumber": "+971 50 000 0301", "permanentAddress": ["", "", "", "Udayagiri, Mannoor P.O Anchal", "", ""]}	1	2026-12-08 20:14:47.642+05:30
79	1	education	{"skills": [{"skill": "Group HR Manager", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:47.697+05:30
93	7	attendance	{"shift": "9", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:48.082+05:30
94	7	bank	{"iban": "v1:v1:CIr9bV5LjPas5vt7JOvKnA==:BpuYyWbVqp3Zg87ecZWKDw==:ghRRPU2OeNgi2NuxqWU/aBEzrB+n99s=", "bankName": "Emirates NBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Sujay CM MURALEEDHARAN"}	1	2026-12-08 20:14:48.11+05:30
95	7	documents	{"documents": [{"issueDate": "2026-01-01", "expiryDate": "2028-05-10", "documentType": "Passport", "documentNumber": "SAMPLE-0500"}, {"issueDate": "2026-01-01", "expiryDate": "2028-05-11", "documentType": "Visa", "documentNumber": "SAMPLE-0511"}, {"issueDate": "2026-01-01", "expiryDate": "2028-05-12", "documentType": "Emirates ID", "documentNumber": "SAMPLE-0522"}]}	1	2026-12-08 20:14:48.125+05:30
96	7	education	{"skills": [{"skill": "Operations Manager", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:48.131+05:30
47	2	personal	{"gender": "Male", "lastName": "Mohsin", "firstName": "Sayed", "languages": ["English", "Hindi"], "bloodGroup": "B+", "dateOfBirth": "2026-04-27", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Married", "officialMobile": "+971 50 000 0202", "personalMobile": "+971 50 000 0102", "emergencyNumber": "+971 50 000 0302"}	1	2026-12-08 20:14:47.745+05:30
81	2	attendance	{"shift": "9", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:47.776+05:30
82	2	bank	{"bankName": "Emirates NBD", "bankBranch": "Al Barsha", "accountHolder": "Mohsin Sayed"}	1	2026-12-08 20:14:47.81+05:30
83	2	education	{"skills": [{"skill": "Pro", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:47.83+05:30
87	4	education	{"skills": [{"skill": "Administrative officer", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:47.923+05:30
13	5	personal	{"gender": "Male", "lastName": "Samad", "firstName": "Abdul", "languages": ["English", "Hindi"], "bloodGroup": "AB+", "dateOfBirth": "2026-03-30", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Single", "sameAsPresent": "No", "officialMobile": "+971 50 000 0204", "personalMobile": "12345667", "presentAddress": ["Dubai", "Dubai", "Al Barsha", "Sample Street", "Building 4", "00000"], "emergencyNumber": "+971 50 000 0304"}	1	2026-12-08 20:14:47.963+05:30
99	8	attendance	{"shift": "9", "weeklyOff": "Saturday, Sunday", "otAmountOverride": null}	1	2026-12-08 20:14:48.238+05:30
100	8	bank	{"iban": "v1:v1:6Jf3gZd4Nc+Ytj0OlcMVow==:aVvGx+iL6oQ2c+AtOiZJ8w==:mob7xqHwVPU/ST5sxO11aH1I6T5wFh0=", "bankName": "Emirates NBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Binu Sunar"}	1	2026-12-08 20:14:48.26+05:30
102	8	education	{"skills": [{"skill": "Packer", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:48.29+05:30
101	8	documents	{"documents": [{"issueDate": "2026-01-01", "expiryDate": "2028-06-10", "documentType": "Passport", "documentNumber": "SAMPLE-0600"}, {"issueDate": "2026-01-01", "expiryDate": "2028-06-11", "documentType": "Visa", "documentNumber": "SAMPLE-0611"}, {"issueDate": "2026-01-01", "expiryDate": "2028-06-12", "documentType": "Emirates ID", "documentNumber": "SAMPLE-0622"}]}	1	2026-12-08 20:14:48.282+05:30
39	9	personal	{"gender": "Female", "lastName": "Chaturvedi", "firstName": "Ekta Magan ", "languages": ["English", "Hindi"], "bloodGroup": "O+", "dateOfBirth": "1989-01-08", "nationality": "Indian", "emergencyName": "Sample Contact", "maritalStatus": "Married", "officialMobile": "+971 50 000 0207", "personalMobile": "+971 50 000 0107", "presentAddress": ["Dubai", "Dubai", "Al Barsha", "Sample Street", "Building 7", "00000"], "emergencyNumber": "+971 50 000 0307"}	1	2026-12-08 20:14:48.325+05:30
105	9	bank	{"iban": "v1:v1:TnC2T60DiDfIBycTI6RcVw==:zyzghmXPS4mfOrWuWW+39Q==:Nex2tDUuk6afLkIUkyzO8LJI+lpwVcU=", "bankName": "Emirates NBD", "swiftCode": "EBILAEAD", "bankBranch": "Al Barsha", "accountHolder": "Ekta Magan Chaturvedi"}	1	2026-12-08 20:14:48.358+05:30
106	9	documents	{"documents": [{"issueDate": "2026-01-01", "expiryDate": "2028-07-10", "documentType": "Passport", "documentNumber": "SAMPLE-0700"}, {"issueDate": "2026-01-01", "expiryDate": "2028-07-11", "documentType": "Visa", "documentNumber": "SAMPLE-0711"}, {"issueDate": "2026-01-01", "expiryDate": "2028-07-12", "documentType": "Emirates ID", "documentNumber": "SAMPLE-0722"}]}	1	2026-12-08 20:14:48.374+05:30
107	9	education	{"skills": [{"skill": "HR Assistant", "proficiency": "Advanced"}, {"skill": "Teamwork", "proficiency": "Expert"}, {"skill": "Microsoft Office", "proficiency": "Intermediate"}]}	\N	2026-12-09 01:44:48.38+05:30
110	2	organization	{"department": "HR", "designation": "Pro", "workLocation": "Head office", "legalEntityCountry": "AE"}	1	2026-12-08 20:14:53.751+05:30
111	2	documents	{"documents": [{"issueDate": "2026-01-01", "expiryDate": "2028-02-10", "documentType": "Passport", "documentNumber": "SAMPLE-0200"}, {"issueDate": "2026-01-01", "expiryDate": "2028-02-11", "documentType": "Visa", "documentNumber": "SAMPLE-0211"}, {"issueDate": "2026-01-01", "expiryDate": "2028-02-12", "documentType": "Emirates ID", "documentNumber": "SAMPLE-0222"}]}	1	2026-12-08 20:14:53.771+05:30
\.


--
-- Data for Name: employee_roster_patterns; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_roster_patterns (id, "employeeId", "patternId", "effectiveFrom", "effectiveTo", "anchorDate") FROM stdin;
\.


--
-- Data for Name: employee_weekly_offs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_weekly_offs (id, "employeeId", "templateId", "effectiveFrom", "effectiveTo", "createdAt") FROM stdin;
1	9	2	2026-11-24	\N	2026-11-24 13:08:43.37+05:30
2	6	2	2026-12-08	\N	2026-12-08 20:09:36.157+05:30
3	1	2	2026-12-08	\N	2026-12-08 20:14:47.675+05:30
4	2	2	2026-12-08	\N	2026-12-08 20:14:47.779+05:30
5	4	2	2026-12-08	\N	2026-12-08 20:14:47.9+05:30
6	5	2	2026-12-08	\N	2026-12-08 20:14:48.003+05:30
7	7	2	2026-12-08	\N	2026-12-08 20:14:48.09+05:30
8	8	2	2026-12-08	\N	2026-12-08 20:14:48.243+05:30
\.


--
-- Data for Name: employee_work_schedules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employee_work_schedules (id, "employeeId", "workScheduleId", "effectiveFrom", "effectiveTo") FROM stdin;
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.employees (id, "profileId", "employeeCode", "reportingToId", "sourceOfHireId", "locationId", "siteId", "employeeStatusId", "employeeTypeId", "contractTypeId", "workPhone", extension, "workEmail", "dateOfJoining", "dateOfConfirmation", "personIdNumberEnc", "personIdNumberHash", designation, "shiftId", "isActive", "exitUploadId", "isWPSProcessing", "isSalaryProcessing", "isAttendanceProcessing", "companyMobileNo", "companyLandNo", "payrollSiteId", "isAllowedAdvanceLeave", "branchId") FROM stdin;
10	1	EA-319	\N	\N	\N	\N	\N	138	\N	\N	\N	\N	2018-06-02 05:30:00+05:30	\N	\N	\N	Sales Account Manager	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	20
6	8	ED-681	7	\N	\N	\N	\N	138	170	\N	\N	\N	2026-01-05 00:00:00+05:30	2026-01-05 00:00:00+05:30	\N	\N	IT MANAGER	11	t	\N	\N	\N	\N	\N	\N	\N	\N	19
2	3	EA-320	1	\N	\N	\N	\N	138	\N	\N	\N	\N	2022-01-02 05:30:00+05:30	\N	\N	\N	Pro	9	t	\N	\N	\N	\N	\N	\N	\N	\N	19
8	11	EA-317	7	\N	\N	\N	\N	138	\N	\N	\N	\N	2023-09-18 00:00:00+05:30	\N	\N	\N	Packer	9	t	\N	\N	\N	\N	\N	\N	\N	\N	20
9	12	EA-318	1	\N	\N	\N	\N	138	\N	\N	\N	\N	2026-03-09 00:00:00+05:30	\N	\N	\N	HR Assistant	9	t	\N	\N	\N	\N	\N	\N	\N	\N	20
1	2	EA-315	\N	\N	\N	\N	\N	138	169	\N	\N	saritha@emoversuae.com	2019-08-01 00:00:00+05:30	2019-08-01 00:00:00+05:30	PLAINTEXT:10015057820722	8a68c0c55ac36b749e4575ffaada0deabe95d29e5f7151cba42d60582686653e	Group HR Manager	9	t	\N	\N	\N	\N	\N	\N	\N	\N	20
4	6	ED-568	\N	\N	\N	\N	\N	138	170	\N	\N	hrcoordinator@emoversuae.com	2024-05-01 00:00:00+05:30	2024-05-01 00:00:00+05:30	PLAINTEXT:10025099365770	2f910606d5aacd70b9ae7577c9456890ce81ab874a00704403c18f52a98d2b0c	Administrative officer	11	t	\N	\N	\N	\N	\N	\N	\N	\N	19
5	7	ED-714	\N	\N	\N	\N	\N	138	170	\N	\N	\N	2026-04-25 00:00:00+05:30	2026-04-25 00:00:00+05:30	PLAINTEXT:10030060687461	c74dc5da3e3c6fd34955446074b98193ed056d1c2987af146040291721d47be2	Carpenter	10	t	\N	\N	\N	\N	\N	\N	\N	\N	19
7	10	EA-316	\N	\N	\N	\N	\N	138	\N	\N	\N	\N	2017-07-29 00:00:00+05:30	\N	\N	\N	Operations Manager	9	t	\N	\N	\N	\N	\N	\N	\N	\N	19
\.


--
-- Data for Name: expiry_alert_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.expiry_alert_logs (id, "documentId", "alertWindow", "sentAt", recipients, "runId") FROM stdin;
\.


--
-- Data for Name: form_entities; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.form_entities (id, name, key, "legacyTableName", "legacyPrimaryKey", "displayOrder", "isActive") FROM stdin;
\.


--
-- Data for Name: form_fields; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.form_fields (id, "entityId", "fieldName", "displayName", "dataTypeId", "isMandatory", "validationRegex", "isForeignKey", "foreignEntityId", "displayOrder", "isGridVisible", "documentTypeId", config) FROM stdin;
\.


--
-- Data for Name: holiday_calendars; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.holiday_calendars (id, name, scope, "countryCode", "branchId", "isActive", "createdAt", "updatedAt", "siteId") FROM stdin;
1	Branch · Nepal holidays	BRANCH	\N	26	t	2026-11-22 18:23:35.374+05:30	2026-11-22 18:23:35.374+05:30	\N
2	Branch · India holidays	BRANCH	\N	25	t	2026-11-22 18:23:35.395+05:30	2026-11-22 18:23:35.395+05:30	\N
3	Branch · Dubai Head Office holidays	BRANCH	\N	19	t	2026-11-22 18:23:35.402+05:30	2026-11-22 18:23:35.402+05:30	\N
4	Branch · Abudhabi holidays	BRANCH	\N	20	t	2026-11-22 18:23:35.419+05:30	2026-11-22 18:23:35.419+05:30	\N
\.


--
-- Data for Name: holidays; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.holidays (id, "calendarId", date, name, "holidayType", "endDate") FROM stdin;
1	1	2026-10-21	Dussehra	PUBLIC	\N
2	1	2026-10-20	Dussehra	PUBLIC	\N
3	2	2026-10-20	Dussehra	PUBLIC	\N
4	2	2026-05-28	Eid Holidays	PUBLIC	\N
5	3	2026-08-28	Mawlid Holiday	PUBLIC	\N
6	3	2026-06-15	Islamic New Year	PUBLIC	\N
7	3	2026-05-29	Eid Holidays	PUBLIC	\N
8	3	2026-05-28	Eid Holidays	PUBLIC	\N
9	3	2026-05-27	Eid Holidays	PUBLIC	\N
10	3	2026-05-26	Eid Holidays	PUBLIC	\N
11	3	2026-03-21	Eid Holidays	PUBLIC	\N
12	3	2026-03-20	Eid Holidays	PUBLIC	\N
13	3	2026-03-19	Eid Holidays	PUBLIC	\N
14	3	2026-01-01	New Year	PUBLIC	\N
15	4	2026-08-28	Mawlid Holiday	PUBLIC	\N
16	4	2026-06-15	Islamic New Year	PUBLIC	\N
17	4	2026-05-29	Eid Holidays	PUBLIC	\N
18	4	2026-05-28	Eid Holidays	PUBLIC	\N
19	4	2026-05-27	Eid Holidays	PUBLIC	\N
20	4	2026-05-26	Eid Holidays	PUBLIC	\N
21	4	2026-03-21	Eid Holidays	PUBLIC	\N
22	4	2026-03-20	Eid Holidays	PUBLIC	\N
23	4	2026-03-19	Eid Holidays	PUBLIC	\N
24	4	2026-01-01	New Year	PUBLIC	\N
\.


--
-- Data for Name: languages; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.languages (id, name, "isActive") FROM stdin;
2	English	t
3	Arabic	t
4	Hindi	t
5	Urdu	t
6	Malayalam	t
7	Tamil	t
8	Telugu	t
9	Kannada	t
10	Marathi	t
11	Bengali	t
12	Punjabi	t
13	Gujarati	t
14	Tagalog	t
15	Nepali	t
16	Sinhala	t
17	French	t
18	Persian	t
19	Pashto	t
20	Russian	t
21	Spanish	t
\.


--
-- Data for Name: leave_allocations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_allocations (id, "applicationId", "creditId", days) FROM stdin;
1	4	194	1.00
2	1	16	1.00
\.


--
-- Data for Name: leave_applications; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_applications (id, "employeeId", "leaveTypeId", "fromDate", "toDate", "halfDayPart", "requestedDays", "sandwichDays", "totalDays", status, reason, calculation, "decidedById", "decidedAt", "decisionNote", "createdAt", "eventDate", "attachmentFileId", variant, "managerDecidedById", "managerDecidedAt", "managerNote") FROM stdin;
3	6	7	2026-11-24	2026-11-24	\N	1.00	0.00	1.00	CANCELLED	\N	[{"date": "2026-11-24", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-24 08:26:15.219+05:30	\N	2026-11-24 08:26:07.184+05:30	\N	2	\N	\N	\N	\N
4	6	7	2026-11-25	2026-11-25	\N	1.00	0.00	1.00	APPROVED	\N	[{"date": "2026-11-25", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	10	2026-11-24 09:44:10.925+05:30	\N	2026-11-24 08:35:15.494+05:30	\N	3	\N	\N	\N	\N
158	6	6	2027-04-20	2027-04-20	\N	1.00	0.00	1.00	CANCELLED	UI check: waiting for HR	[{"date": "2027-04-20", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:13:59.271+05:30	\N	2026-11-25 07:09:10.054+05:30	\N	\N	\N	10	2026-11-25 07:09:10.181+05:30	manager ok
159	6	7	2027-04-27	2027-04-27	\N	1.00	0.00	1.00	CANCELLED	UI check: with document	[{"date": "2027-04-27", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:13:59.31+05:30	\N	2026-11-25 07:09:10.271+05:30	\N	\N	\N	\N	\N	\N
154	6	6	2027-03-15	2027-03-15	\N	1.00	0.00	1.00	REJECTED	\N	[{"date": "2027-03-15", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	10	2026-11-25 07:08:45.475+05:30	no	2026-11-25 07:08:45.373+05:30	\N	\N	\N	\N	\N	\N
155	6	6	2027-03-18	2027-03-18	\N	1.00	0.00	1.00	CANCELLED	\N	[{"date": "2027-03-18", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:08:45.624+05:30	\N	2026-11-25 07:08:45.584+05:30	\N	\N	\N	\N	\N	\N
152	6	6	2027-03-01	2027-03-02	\N	2.00	0.00	2.00	CANCELLED	flow A	[{"date": "2027-03-01", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2027-03-02", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:08:46.139+05:30	confirmed	2026-11-25 07:08:44.365+05:30	\N	\N	\N	10	2026-11-25 07:08:44.658+05:30	ok
153	6	6	2027-03-10	2027-03-11	\N	2.00	0.00	2.00	CANCELLED	\N	[{"date": "2027-03-10", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2027-03-11", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:08:46.243+05:30	\N	2026-11-25 07:08:45.129+05:30	\N	\N	\N	\N	\N	\N
156	6	6	2027-03-22	2027-03-22	\N	1.00	0.00	1.00	CANCELLED	\N	[{"date": "2027-03-22", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:08:46.329+05:30	\N	2026-11-25 07:08:45.671+05:30	\N	\N	\N	\N	\N	\N
157	6	7	2027-04-05	2027-04-05	\N	1.00	0.00	1.00	CANCELLED	\N	[{"date": "2027-04-05", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:08:46.396+05:30	\N	2026-11-25 07:08:45.835+05:30	\N	\N	\N	\N	\N	\N
151	6	6	2027-02-08	2027-02-09	\N	2.00	0.00	2.00	CANCELLED	test A	[{"date": "2027-02-08", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2027-02-09", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	8	2026-11-25 07:09:09.76+05:30	confirmed	2026-11-25 07:08:05.075+05:30	\N	\N	\N	10	2026-11-25 07:08:05.478+05:30	ok by manager
1	6	8	2026-12-01	2026-12-01	\N	1.00	0.00	1.00	APPROVED	\N	[{"date": "2026-12-01", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	1	2026-12-02 15:29:37.355+05:30	\N	2026-12-01 18:56:39.609+05:30	\N	\N	\N	10	2026-12-01 18:57:06.844+05:30	\N
160	6	6	2026-12-14	2026-12-16	\N	3.00	0.00	3.00	PENDING	SAMPLE DATA	[{"date": "2026-12-14", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2026-12-15", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2026-12-16", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	\N	\N	\N	2026-12-08 19:20:04.954+05:30	\N	\N	\N	\N	\N	\N
161	7	6	2026-12-21	2026-12-22	\N	2.00	0.00	2.00	PENDING	SAMPLE DATA	[{"date": "2026-12-21", "days": 1, "kind": "WORKING", "reason": "LEAVE"}, {"date": "2026-12-22", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	\N	\N	\N	2026-12-08 19:20:05.068+05:30	\N	\N	\N	\N	\N	\N
162	1	6	2026-12-28	2026-12-28	\N	1.00	0.00	1.00	PENDING	SAMPLE DATA	[{"date": "2026-12-28", "days": 1, "kind": "WORKING", "reason": "LEAVE"}]	\N	\N	\N	2026-12-08 19:20:05.135+05:30	\N	\N	\N	\N	\N	\N
163	8	6	2026-12-02	2026-12-02	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-11-30 00:00:00+05:30	\N	2026-11-27 00:00:00+05:30	\N	\N	\N	\N	\N	\N
164	9	6	2026-12-03	2026-12-03	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-01 00:00:00+05:30	\N	2026-11-28 00:00:00+05:30	\N	\N	\N	\N	\N	\N
165	2	6	2026-12-03	2026-12-03	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-01 00:00:00+05:30	\N	2026-11-28 00:00:00+05:30	\N	\N	\N	\N	\N	\N
166	5	6	2026-12-04	2026-12-04	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-02 00:00:00+05:30	\N	2026-11-29 00:00:00+05:30	\N	\N	\N	\N	\N	\N
167	7	6	2026-12-07	2026-12-07	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-05 00:00:00+05:30	\N	2026-12-02 00:00:00+05:30	\N	\N	\N	\N	\N	\N
168	4	6	2026-12-07	2026-12-07	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-05 00:00:00+05:30	\N	2026-12-02 00:00:00+05:30	\N	\N	\N	\N	\N	\N
169	8	6	2026-12-08	2026-12-08	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-06 00:00:00+05:30	\N	2026-12-03 00:00:00+05:30	\N	\N	\N	\N	\N	\N
170	2	6	2026-12-08	2026-12-08	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-06 00:00:00+05:30	\N	2026-12-03 00:00:00+05:30	\N	\N	\N	\N	\N	\N
171	5	6	2026-12-08	2026-12-08	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-06 00:00:00+05:30	\N	2026-12-03 00:00:00+05:30	\N	\N	\N	\N	\N	\N
172	9	6	2026-12-09	2026-12-09	\N	1.00	0.00	1.00	APPROVED	Sample leave (dashboard)	[]	\N	2026-12-07 00:00:00+05:30	\N	2026-12-04 00:00:00+05:30	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: leave_attachments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_attachments (id, "applicationId", "fileId", "createdAt") FROM stdin;
1	3	2	2026-11-24 14:14:51.41+05:30
2	4	3	2026-11-24 14:14:51.41+05:30
35	159	37	2026-11-25 07:09:10.326+05:30
\.


--
-- Data for Name: leave_credits; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_credits (id, "employeeId", "leaveTypeId", quantity, remaining, "creditedOn", "expiresOn", source, "sourceRef", note, "createdById", "createdAt") FROM stdin;
16	6	8	7.00	6.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.921+05:30
186	9	6	1.45	1.45	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-11-24 19:29:59.718+05:30
1	1	20	10.00	10.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.37+05:30
2	4	20	6.67	6.67	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.469+05:30
3	7	20	10.00	10.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.584+05:30
4	8	20	10.00	10.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.719+05:30
5	1	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.889+05:30
6	4	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:07.98+05:30
7	5	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.069+05:30
8	7	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.162+05:30
10	9	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.347+05:30
11	8	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.437+05:30
12	1	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.569+05:30
13	4	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.659+05:30
14	5	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.747+05:30
15	7	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:08.834+05:30
17	9	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.008+05:30
18	8	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.097+05:30
19	1	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.235+05:30
20	4	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.33+05:30
21	5	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.427+05:30
22	7	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.52+05:30
23	6	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.634+05:30
24	9	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.727+05:30
25	8	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.822+05:30
26	1	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:09.955+05:30
27	4	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.048+05:30
28	5	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.138+05:30
29	7	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.227+05:30
30	6	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.314+05:30
31	9	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.4+05:30
32	8	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-12-01 18:52:10.487+05:30
33	1	6	2.55	2.55	2026-01-01	2026-12-31	ACCRUAL	P:2026:2026-01	\N	1	2026-12-01 18:52:11.129+05:30
34	1	6	2.30	2.30	2026-02-01	2026-12-31	ACCRUAL	P:2026:2026-02	\N	1	2026-12-01 18:52:11.198+05:30
35	1	6	2.55	2.55	2026-03-01	2026-12-31	ACCRUAL	P:2026:2026-03	\N	1	2026-12-01 18:52:11.276+05:30
36	1	6	2.46	2.46	2026-04-01	2026-12-31	ACCRUAL	P:2026:2026-04	\N	1	2026-12-01 18:52:11.345+05:30
37	1	6	2.55	2.55	2026-05-01	2026-12-31	ACCRUAL	P:2026:2026-05	\N	1	2026-12-01 18:52:11.413+05:30
38	1	6	2.47	2.47	2026-06-01	2026-12-31	ACCRUAL	P:2026:2026-06	\N	1	2026-12-01 18:52:11.482+05:30
39	1	6	2.54	2.54	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	1	2026-12-01 18:52:11.554+05:30
40	1	6	2.55	2.55	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	1	2026-12-01 18:52:11.622+05:30
41	1	6	2.47	2.47	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-12-01 18:52:11.695+05:30
42	1	6	2.55	2.55	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-12-01 18:52:11.763+05:30
43	1	6	2.46	2.46	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:11.831+05:30
44	1	6	2.55	2.55	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:11.898+05:30
45	4	6	2.55	2.55	2026-01-01	2026-12-31	ACCRUAL	P:2026:2026-01	\N	1	2026-12-01 18:52:11.988+05:30
46	4	6	2.30	2.30	2026-02-01	2026-12-31	ACCRUAL	P:2026:2026-02	\N	1	2026-12-01 18:52:12.061+05:30
47	4	6	2.55	2.55	2026-03-01	2026-12-31	ACCRUAL	P:2026:2026-03	\N	1	2026-12-01 18:52:12.13+05:30
48	4	6	2.46	2.46	2026-04-01	2026-12-31	ACCRUAL	P:2026:2026-04	\N	1	2026-12-01 18:52:12.199+05:30
49	4	6	2.55	2.55	2026-05-01	2026-12-31	ACCRUAL	P:2026:2026-05	\N	1	2026-12-01 18:52:12.269+05:30
50	4	6	2.47	2.47	2026-06-01	2026-12-31	ACCRUAL	P:2026:2026-06	\N	1	2026-12-01 18:52:12.338+05:30
51	4	6	2.54	2.54	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	1	2026-12-01 18:52:12.409+05:30
52	4	6	2.55	2.55	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	1	2026-12-01 18:52:12.477+05:30
53	4	6	2.47	2.47	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-12-01 18:52:12.545+05:30
54	4	6	2.55	2.55	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-12-01 18:52:12.614+05:30
55	4	6	2.46	2.46	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:12.681+05:30
56	4	6	2.55	2.55	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:12.749+05:30
58	5	6	1.97	1.97	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:12.908+05:30
59	5	6	2.04	2.04	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:12.978+05:30
60	7	6	2.55	2.55	2026-01-01	2026-12-31	ACCRUAL	P:2026:2026-01	\N	1	2026-12-01 18:52:13.076+05:30
61	7	6	2.30	2.30	2026-02-01	2026-12-31	ACCRUAL	P:2026:2026-02	\N	1	2026-12-01 18:52:13.149+05:30
62	7	6	2.55	2.55	2026-03-01	2026-12-31	ACCRUAL	P:2026:2026-03	\N	1	2026-12-01 18:52:13.218+05:30
63	7	6	2.46	2.46	2026-04-01	2026-12-31	ACCRUAL	P:2026:2026-04	\N	1	2026-12-01 18:52:13.292+05:30
64	7	6	2.55	2.55	2026-05-01	2026-12-31	ACCRUAL	P:2026:2026-05	\N	1	2026-12-01 18:52:13.359+05:30
65	7	6	2.47	2.47	2026-06-01	2026-12-31	ACCRUAL	P:2026:2026-06	\N	1	2026-12-01 18:52:13.427+05:30
66	7	6	2.54	2.54	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	1	2026-12-01 18:52:13.494+05:30
67	7	6	2.55	2.55	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	1	2026-12-01 18:52:13.562+05:30
68	7	6	2.47	2.47	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-12-01 18:52:13.631+05:30
69	7	6	2.55	2.55	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-12-01 18:52:13.698+05:30
70	7	6	2.46	2.46	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:13.765+05:30
71	7	6	2.55	2.55	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:13.835+05:30
77	6	6	2.04	2.04	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:14.277+05:30
79	9	6	2.04	2.04	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-12-01 18:52:14.434+05:30
80	9	6	1.97	1.97	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:14.501+05:30
81	9	6	2.04	2.04	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:14.631+05:30
82	8	6	2.55	2.55	2026-01-01	2026-12-31	ACCRUAL	P:2026:2026-01	\N	1	2026-12-01 18:52:14.72+05:30
83	8	6	2.30	2.30	2026-02-01	2026-12-31	ACCRUAL	P:2026:2026-02	\N	1	2026-12-01 18:52:14.788+05:30
84	8	6	2.55	2.55	2026-03-01	2026-12-31	ACCRUAL	P:2026:2026-03	\N	1	2026-12-01 18:52:14.856+05:30
85	8	6	2.46	2.46	2026-04-01	2026-12-31	ACCRUAL	P:2026:2026-04	\N	1	2026-12-01 18:52:14.923+05:30
86	8	6	2.55	2.55	2026-05-01	2026-12-31	ACCRUAL	P:2026:2026-05	\N	1	2026-12-01 18:52:14.991+05:30
87	8	6	2.47	2.47	2026-06-01	2026-12-31	ACCRUAL	P:2026:2026-06	\N	1	2026-12-01 18:52:15.059+05:30
88	8	6	2.54	2.54	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	1	2026-12-01 18:52:15.127+05:30
89	8	6	2.55	2.55	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	1	2026-12-01 18:52:15.194+05:30
90	8	6	2.47	2.47	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-12-01 18:52:15.262+05:30
91	8	6	2.55	2.55	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-12-01 18:52:15.33+05:30
92	8	6	2.46	2.46	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-12-01 18:52:15.398+05:30
93	8	6	2.55	2.55	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	1	2026-12-01 18:52:15.467+05:30
194	6	7	8.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	1	2026-11-23 19:41:32.812+05:30
229	5	6	0.46	0.46	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-11-23 19:41:33.127+05:30
231	6	6	1.78	1.78	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	1	2026-11-23 19:41:33.146+05:30
232	6	6	2.03	2.03	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	1	2026-11-23 19:41:33.152+05:30
233	6	6	1.98	1.98	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	1	2026-11-23 19:41:33.158+05:30
234	6	6	2.03	2.03	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	1	2026-11-23 19:41:33.162+05:30
235	6	6	1.98	1.98	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	1	2026-11-23 19:41:33.166+05:30
236	2	20	10.00	10.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	\N	2026-12-08 21:00:00.128+05:30
242	2	7	8.00	8.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	\N	2026-12-08 21:00:00.229+05:30
250	2	8	7.00	7.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	\N	2026-12-08 21:00:00.261+05:30
258	2	9	30.00	30.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	\N	2026-12-08 21:00:00.292+05:30
266	2	10	45.00	45.00	2026-01-01	2026-12-31	ACCRUAL	P:2026	\N	\N	2026-12-08 21:00:00.317+05:30
279	2	6	2.55	2.55	2026-01-01	2026-12-31	ACCRUAL	P:2026:2026-01	\N	\N	2026-12-08 21:00:00.385+05:30
280	2	6	2.30	2.30	2026-02-01	2026-12-31	ACCRUAL	P:2026:2026-02	\N	\N	2026-12-08 21:00:00.387+05:30
281	2	6	2.55	2.55	2026-03-01	2026-12-31	ACCRUAL	P:2026:2026-03	\N	\N	2026-12-08 21:00:00.389+05:30
282	2	6	2.46	2.46	2026-04-01	2026-12-31	ACCRUAL	P:2026:2026-04	\N	\N	2026-12-08 21:00:00.391+05:30
283	2	6	2.55	2.55	2026-05-01	2026-12-31	ACCRUAL	P:2026:2026-05	\N	\N	2026-12-08 21:00:00.393+05:30
284	2	6	2.47	2.47	2026-06-01	2026-12-31	ACCRUAL	P:2026:2026-06	\N	\N	2026-12-08 21:00:00.395+05:30
285	2	6	2.54	2.54	2026-07-01	2026-12-31	ACCRUAL	P:2026:2026-07	\N	\N	2026-12-08 21:00:00.397+05:30
286	2	6	2.55	2.55	2026-08-01	2026-12-31	ACCRUAL	P:2026:2026-08	\N	\N	2026-12-08 21:00:00.399+05:30
287	2	6	2.47	2.47	2026-09-01	2026-12-31	ACCRUAL	P:2026:2026-09	\N	\N	2026-12-08 21:00:00.401+05:30
288	2	6	2.55	2.55	2026-10-01	2026-12-31	ACCRUAL	P:2026:2026-10	\N	\N	2026-12-08 21:00:00.402+05:30
289	2	6	2.46	2.46	2026-11-01	2026-12-31	ACCRUAL	P:2026:2026-11	\N	\N	2026-12-08 21:00:00.404+05:30
290	2	6	2.55	2.55	2026-12-01	2026-12-31	ACCRUAL	P:2026:2026-12	\N	\N	2026-12-08 21:00:00.405+05:30
\.


--
-- Data for Name: leave_entitlement_runs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_entitlement_runs (id, "employeeId", "leaveTypeId", "policyId", "yearStart", input, "rawDays", quantity, lines, "createdAt") FROM stdin;
8	6	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-23 19:41:32.71+05:30
5	1	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-23 19:41:32.694+05:30
6	4	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-23 19:41:32.701+05:30
7	5	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-23 19:41:32.706+05:30
12	6	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	0.0000	0.00	[{"to": "2026-01-31", "days": 0, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-02-28", "days": 0, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-03-31", "days": 0, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 0, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-08-31", "days": 0, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-09-30", "days": 0, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-10-31", "days": 0, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-11-30", "days": 0, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-12-31", "days": 0, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}]	2026-11-23 19:41:32.766+05:30
10	4	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	6.6667	6.67	[{"to": "2026-01-31", "days": 0, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-02-28", "days": 0, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-03-31", "days": 0, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0.8333, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-06-30", "days": 0.8333, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-07-31", "days": 0.8333, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-08-31", "days": 0.8333, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-09-30", "days": 0.8333, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-10-31", "days": 0.8333, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-11-30", "days": 0.8333, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-12-31", "days": 0.8333, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}]	2026-11-23 19:41:32.748+05:30
11	5	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	0.0000	0.00	[{"to": "2026-01-31", "days": 0, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-02-28", "days": 0, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-03-31", "days": 0, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 0, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-08-31", "days": 0, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-09-30", "days": 0, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-10-31", "days": 0, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-11-30", "days": 0, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-12-31", "days": 0, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}]	2026-11-23 19:41:32.762+05:30
16	6	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-23 19:41:32.809+05:30
13	1	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-23 19:41:32.776+05:30
15	5	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-23 19:41:32.802+05:30
20	6	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-23 19:41:32.85+05:30
19	5	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-23 19:41:32.843+05:30
21	1	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.861+05:30
22	4	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.87+05:30
23	5	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.878+05:30
28	6	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.924+05:30
25	1	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.896+05:30
26	4	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.906+05:30
27	5	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.916+05:30
32	6	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-23 19:41:32.944+05:30
29	1	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-23 19:41:32.935+05:30
30	4	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-23 19:41:32.939+05:30
31	5	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-23 19:41:32.941+05:30
33	1	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.949+05:30
34	4	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.952+05:30
109	8	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-24 19:29:58.657+05:30
107	7	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-24 19:29:58.652+05:30
36	6	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.958+05:30
35	5	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:32.955+05:30
40	6	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.971+05:30
37	1	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.963+05:30
38	4	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.965+05:30
39	5	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.968+05:30
44	6	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	11.8356	11.84	[{"to": "2026-01-31", "days": 0, "from": "2026-01-05", "weight": 0.07397260273972603, "counted": true, "annualDays": 0}, {"to": "2026-02-28", "days": 0, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 0}, {"to": "2026-03-31", "days": 0, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-07-04", "days": 0, "from": "2026-07-01", "weight": 0.010958904109589041, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 1.7753, "from": "2026-07-05", "weight": 0.07397260273972603, "counted": true, "annualDays": 24}, {"to": "2026-08-31", "days": 2.0384, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}, {"to": "2026-09-30", "days": 1.9726, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 24}, {"to": "2026-10-31", "days": 2.0384, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}, {"to": "2026-11-30", "days": 1.9726, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 24}, {"to": "2026-12-31", "days": 2.0384, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}]	2026-11-23 19:41:33.141+05:30
42	4	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5479, "from": "2026-01-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.3014, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5479, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.4658, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5479, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.4658, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5479, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5479, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.4658, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5479, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.4658, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5479, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}]	2026-11-23 19:41:33.045+05:30
45	1	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:33.174+05:30
117	9	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	0.0000	0.00	[{"to": "2026-01-31", "days": 0, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-02-28", "days": 0, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-03-31", "days": 0, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 0, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-08-31", "days": 0, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-09-30", "days": 0, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-10-31", "days": 0, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-11-30", "days": 0, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}, {"to": "2026-12-31", "days": 0, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 0}]	2026-11-24 19:29:59.005+05:30
114	7	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	10.0000	10.00	[{"to": "2026-01-31", "days": 0.8333, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-02-28", "days": 0.8333, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-03-31", "days": 0.8333, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-04-30", "days": 0.8333, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-05-31", "days": 0.8333, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-06-30", "days": 0.8333, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-07-31", "days": 0.8333, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-08-31", "days": 0.8333, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-09-30", "days": 0.8333, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-10-31", "days": 0.8333, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-11-30", "days": 0.8333, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-12-31", "days": 0.8333, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}]	2026-11-24 19:29:58.951+05:30
123	8	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-24 19:29:59.077+05:30
14	4	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-23 19:41:32.788+05:30
121	7	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-24 19:29:59.054+05:30
130	8	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-24 19:29:59.148+05:30
131	9	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-24 19:29:59.158+05:30
128	7	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-24 19:29:59.129+05:30
135	7	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.195+05:30
48	6	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:33.182+05:30
46	4	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:33.177+05:30
47	5	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-23 19:41:33.18+05:30
137	8	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.211+05:30
138	9	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.221+05:30
144	8	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.283+05:30
145	9	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.29+05:30
142	7	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.264+05:30
151	8	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-24 19:29:59.32+05:30
152	9	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-24 19:29:59.323+05:30
149	7	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-11-24 19:29:59.314+05:30
158	8	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.345+05:30
159	9	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.347+05:30
165	8	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.367+05:30
166	9	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.369+05:30
163	7	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.359+05:30
9	1	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	10.0000	10.00	[{"to": "2026-01-31", "days": 0.8333, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-02-28", "days": 0.8333, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-03-31", "days": 0.8333, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-04-30", "days": 0.8333, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-05-31", "days": 0.8333, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-06-30", "days": 0.8333, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-07-31", "days": 0.8333, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-08-31", "days": 0.8333, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-09-30", "days": 0.8333, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-10-31", "days": 0.8333, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-11-30", "days": 0.8333, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-12-31", "days": 0.8333, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}]	2026-11-23 19:41:32.721+05:30
124	9	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-11-24 19:29:59.087+05:30
156	7	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.34+05:30
173	9	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	7.4959	7.50	[{"to": "2026-03-31", "days": 0, "from": "2026-03-09", "weight": 0.06301369863013699, "counted": true, "annualDays": 0}, {"to": "2026-04-30", "days": 0, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 0, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-08-31", "days": 0, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-09-08", "days": 0, "from": "2026-09-01", "weight": 0.021917808219178082, "counted": true, "annualDays": 0}, {"to": "2026-09-30", "days": 1.4466, "from": "2026-09-09", "weight": 0.06027397260273973, "counted": true, "annualDays": 24}, {"to": "2026-10-31", "days": 2.0384, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}, {"to": "2026-11-30", "days": 1.9726, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 24}, {"to": "2026-12-31", "days": 2.0384, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}]	2026-11-24 19:29:59.713+05:30
170	7	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5479, "from": "2026-01-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.3014, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5479, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.4658, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5479, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.4658, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5479, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5479, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.4658, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5479, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.4658, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5479, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.554+05:30
179	8	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.752+05:30
180	9	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.755+05:30
177	7	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-11-24 19:29:59.746+05:30
4	6	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.684+05:30
182	2	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-12-08 21:00:00.099+05:30
102	8	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:58.631+05:30
103	9	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:58.634+05:30
1	1	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.654+05:30
3	5	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.681+05:30
100	7	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2017-07-29", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2017-07-29"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-24 19:29:58.624+05:30
17	1	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-23 19:41:32.821+05:30
18	4	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-11-23 19:41:32.834+05:30
2	4	17	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2024-05-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2024-05-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.676+05:30
190	2	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-12-08 21:00:00.111+05:30
110	9	19	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-03-09", "rounding": "NONE", "annualDays": 5, "slabTiming": "IMMEDIATE", "serviceStart": "2026-03-09"}	5.0000	5.00	[{"to": "2026-01-31", "days": 0.4167, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-02-28", "days": 0.4167, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-03-31", "days": 0.4167, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-04-30", "days": 0.4167, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-05-31", "days": 0.4167, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-06-30", "days": 0.4167, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-07-31", "days": 0.4167, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-08-31", "days": 0.4167, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-09-30", "days": 0.4167, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-10-31", "days": 0.4167, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-11-30", "days": 0.4167, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}, {"to": "2026-12-31", "days": 0.4167, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 5}]	2026-11-24 19:29:58.66+05:30
198	2	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	10.0000	10.00	[{"to": "2026-01-31", "days": 0.8333, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-02-28", "days": 0.8333, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-03-31", "days": 0.8333, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-04-30", "days": 0.8333, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-05-31", "days": 0.8333, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-06-30", "days": 0.8333, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-07-31", "days": 0.8333, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-08-31", "days": 0.8333, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-09-30", "days": 0.8333, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-10-31", "days": 0.8333, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-11-30", "days": 0.8333, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-12-31", "days": 0.8333, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}]	2026-12-08 21:00:00.125+05:30
116	8	20	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 10, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	10.0000	10.00	[{"to": "2026-01-31", "days": 0.8333, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-02-28", "days": 0.8333, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-03-31", "days": 0.8333, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-04-30", "days": 0.8333, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-05-31", "days": 0.8333, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-06-30", "days": 0.8333, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-07-31", "days": 0.8333, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-08-31", "days": 0.8333, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-09-30", "days": 0.8333, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-10-31", "days": 0.8333, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-11-30", "days": 0.8333, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}, {"to": "2026-12-31", "days": 0.8333, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 10}]	2026-11-24 19:29:58.997+05:30
206	2	7	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 8, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	8.0000	8.00	[{"to": "2026-01-31", "days": 0.6667, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-02-28", "days": 0.6667, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-03-31", "days": 0.6667, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-04-30", "days": 0.6667, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-05-31", "days": 0.6667, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-06-30", "days": 0.6667, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-07-31", "days": 0.6667, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-08-31", "days": 0.6667, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-09-30", "days": 0.6667, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-10-31", "days": 0.6667, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-11-30", "days": 0.6667, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}, {"to": "2026-12-31", "days": 0.6667, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 8}]	2026-12-08 21:00:00.228+05:30
214	2	8	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 7, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	7.0000	7.00	[{"to": "2026-01-31", "days": 0.5833, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-02-28", "days": 0.5833, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-03-31", "days": 0.5833, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-04-30", "days": 0.5833, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-05-31", "days": 0.5833, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-06-30", "days": 0.5833, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-07-31", "days": 0.5833, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-08-31", "days": 0.5833, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-09-30", "days": 0.5833, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-10-31", "days": 0.5833, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-11-30", "days": 0.5833, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}, {"to": "2026-12-31", "days": 0.5833, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 7}]	2026-12-08 21:00:00.26+05:30
24	6	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2026-01-05", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-01-05"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.885+05:30
222	2	9	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-12-08 21:00:00.291+05:30
230	2	10	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-12-08 21:00:00.316+05:30
238	2	15	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 15, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	15.0000	15.00	[{"to": "2026-01-31", "days": 1.25, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-02-28", "days": 1.25, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-03-31", "days": 1.25, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-04-30", "days": 1.25, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-05-31", "days": 1.25, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-06-30", "days": 1.25, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-07-31", "days": 1.25, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-08-31", "days": 1.25, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-09-30", "days": 1.25, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-10-31", "days": 1.25, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-11-30", "days": 1.25, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}, {"to": "2026-12-31", "days": 1.25, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 15}]	2026-12-08 21:00:00.338+05:30
246	2	16	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-12-08 21:00:00.349+05:30
254	2	18	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.5, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.5, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.5, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.5, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.5, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 30}]	2026-12-08 21:00:00.359+05:30
262	2	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5479, "from": "2026-01-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.3014, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5479, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.4658, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5479, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.4658, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5479, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5479, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.4658, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5479, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.4658, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5479, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}]	2026-12-08 21:00:00.383+05:30
172	8	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2023-09-18", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2023-09-18"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5479, "from": "2026-01-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.3014, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5479, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.4658, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5479, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.4658, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5479, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5479, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.4658, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5479, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.4658, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5479, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}]	2026-11-24 19:29:59.654+05:30
41	1	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2019-08-01", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2019-08-01"}	30.0000	30.00	[{"to": "2026-01-31", "days": 2.5479, "from": "2026-01-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-02-28", "days": 2.3014, "from": "2026-02-01", "weight": 0.07671232876712329, "counted": true, "annualDays": 30}, {"to": "2026-03-31", "days": 2.5479, "from": "2026-03-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-04-30", "days": 2.4658, "from": "2026-04-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-05-31", "days": 2.5479, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-06-30", "days": 2.4658, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-07-31", "days": 2.5479, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-08-31", "days": 2.5479, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-09-30", "days": 2.4658, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-10-31", "days": 2.5479, "from": "2026-10-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}, {"to": "2026-11-30", "days": 2.4658, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 30}, {"to": "2026-12-31", "days": 2.5479, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 30}]	2026-11-23 19:41:32.985+05:30
43	5	6	1	2026-01-01	{"tie": "UP", "slabs": [{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}], "method": "EXACT_DAYS", "formula": "workdays * annualDays / yearDays", "maxDays": null, "minDays": null, "joinDate": "2026-04-25", "rounding": "NONE", "annualDays": 30, "slabTiming": "IMMEDIATE", "serviceStart": "2026-04-25"}	4.4712	4.47	[{"to": "2026-04-30", "days": 0, "from": "2026-04-25", "weight": 0.01643835616438356, "counted": true, "annualDays": 0}, {"to": "2026-05-31", "days": 0, "from": "2026-05-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-06-30", "days": 0, "from": "2026-06-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-07-31", "days": 0, "from": "2026-07-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-08-31", "days": 0, "from": "2026-08-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 0}, {"to": "2026-09-30", "days": 0, "from": "2026-09-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 0}, {"to": "2026-10-24", "days": 0, "from": "2026-10-01", "weight": 0.06575342465753424, "counted": true, "annualDays": 0}, {"to": "2026-10-31", "days": 0.4603, "from": "2026-10-25", "weight": 0.019178082191780823, "counted": true, "annualDays": 24}, {"to": "2026-11-30", "days": 1.9726, "from": "2026-11-01", "weight": 0.0821917808219178, "counted": true, "annualDays": 24}, {"to": "2026-12-31", "days": 2.0384, "from": "2026-12-01", "weight": 0.08493150684931507, "counted": true, "annualDays": 24}]	2026-11-23 19:41:33.122+05:30
270	2	14	1	2026-01-01	{"tie": "UP", "slabs": [], "method": "NONE", "formula": null, "maxDays": null, "minDays": null, "joinDate": "2022-01-02", "rounding": "NONE", "annualDays": 45, "slabTiming": "IMMEDIATE", "serviceStart": "2022-01-02"}	45.0000	45.00	[{"to": "2026-01-31", "days": 3.75, "from": "2026-01-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-02-28", "days": 3.75, "from": "2026-02-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-03-31", "days": 3.75, "from": "2026-03-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-04-30", "days": 3.75, "from": "2026-04-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-05-31", "days": 3.75, "from": "2026-05-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-06-30", "days": 3.75, "from": "2026-06-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-07-31", "days": 3.75, "from": "2026-07-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-08-31", "days": 3.75, "from": "2026-08-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-09-30", "days": 3.75, "from": "2026-09-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-10-31", "days": 3.75, "from": "2026-10-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-11-30", "days": 3.75, "from": "2026-11-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}, {"to": "2026-12-31", "days": 3.75, "from": "2026-12-01", "weight": 0.08333333333333333, "counted": true, "annualDays": 45}]	2026-12-08 21:00:00.536+05:30
\.


--
-- Data for Name: leave_policies; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_policies (id, name, layer, "countryCode", "branchId", "employeeTypeId", "employeeId", "effectiveFrom", "effectiveTo", priority, "isActive", note, "createdAt", "createdById") FROM stdin;
1	UAE statutory	STATUTORY	AE	\N	\N	\N	2020-01-01	\N	0	t	UAE Labour Law leave entitlements	2026-11-22 19:00:50.312+05:30	\N
\.


--
-- Data for Name: leave_policy_rules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_policy_rules (id, "policyId", "leaveTypeId", "annualDays", "creditMethod", slabs, "slabTiming", "serviceBasis", proration, "cutoffDay", rounding, "tieRule", "minDays", "maxDays", formula) FROM stdin;
67	1	14	45.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
68	1	15	15.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
69	1	16	45.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
70	1	17	30.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
57	1	18	30.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
58	1	19	5.00	NONE	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
59	1	6	30.00	MONTHLY	[{"toMonths": 6, "annualDays": 0, "fromMonths": 0}, {"toMonths": 12, "annualDays": 24, "fromMonths": 6}, {"toMonths": null, "annualDays": 30, "fromMonths": 12}]	IMMEDIATE	REJOINING_DATE	EXACT_DAYS	\N	NONE	UP	\N	\N	workdays * annualDays / yearDays
60	1	20	10.00	UPFRONT	[{"toMonths": 24, "annualDays": 0, "fromMonths": 0}, {"toMonths": null, "annualDays": 10, "fromMonths": 24}]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
63	1	7	8.00	UPFRONT	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
64	1	8	7.00	UPFRONT	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
65	1	9	30.00	UPFRONT	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
66	1	10	45.00	UPFRONT	[]	IMMEDIATE	JOINING_DATE	NONE	\N	NONE	UP	\N	\N	\N
\.


--
-- Data for Name: leave_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_settings (id, "sandwichEnabled", "sandwichWeeklyOffs", "sandwichHolidays", "sandwichRequireBothSides", "leaveYearStartMonth", "compOffEnabled", "compOffCreditDays", "compOffExpiryDays", "compOffMinWorkedMinutes", "updatedAt") FROM stdin;
1	t	t	t	t	1	t	1.00	90	0	2026-11-23 18:33:03.353+05:30
\.


--
-- Data for Name: leave_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_transactions (id, "employeeId", "leaveTypeId", kind, days, "applicationId", note, "createdById", "createdAt") FROM stdin;
288	6	8	DEBIT	-1.00	1	\N	1	2026-12-02 15:29:37.097+05:30
193	6	6	DEBIT	-2.00	151	\N	2	2026-11-25 07:08:05.893+05:30
194	6	6	DEBIT	-2.00	152	\N	2	2026-11-25 07:08:44.898+05:30
195	6	6	DEBIT	-1.00	156	\N	2	2026-11-25 07:08:45.713+05:30
196	6	6	REVERSAL	2.00	152	Leave cancelled	8	2026-11-25 07:08:46.129+05:30
197	6	6	REVERSAL	1.00	156	Leave cancelled	8	2026-11-25 07:08:46.325+05:30
198	6	6	REVERSAL	2.00	151	Leave cancelled	8	2026-11-25 07:09:09.746+05:30
199	6	6	DEBIT	-1.00	158	\N	2	2026-11-25 07:10:27.31+05:30
200	6	6	REVERSAL	1.00	158	Leave cancelled	8	2026-11-25 07:13:59.257+05:30
1	1	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-12-01 18:52:07.391+05:30
2	4	20	CREDIT	6.67	\N	Study Leave 2026	1	2026-12-01 18:52:07.488+05:30
3	7	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-12-01 18:52:07.602+05:30
4	8	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-12-01 18:52:07.736+05:30
5	1	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:07.907+05:30
6	4	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:07.998+05:30
7	5	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:08.087+05:30
8	7	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:08.181+05:30
9	6	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:08.269+05:30
10	9	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:08.365+05:30
11	8	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-12-01 18:52:08.454+05:30
12	1	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:08.587+05:30
13	4	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:08.677+05:30
14	5	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:08.764+05:30
15	7	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:08.851+05:30
16	6	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:08.938+05:30
17	9	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:09.025+05:30
18	8	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-12-01 18:52:09.115+05:30
19	1	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.254+05:30
20	4	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.348+05:30
21	5	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.449+05:30
22	7	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.554+05:30
23	6	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.651+05:30
24	9	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.745+05:30
25	8	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-12-01 18:52:09.839+05:30
26	1	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:09.973+05:30
27	4	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.067+05:30
28	5	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.155+05:30
29	7	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.245+05:30
30	6	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.331+05:30
31	9	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.417+05:30
32	8	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-12-01 18:52:10.504+05:30
33	1	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-12-01 18:52:11.147+05:30
34	1	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-12-01 18:52:11.216+05:30
35	1	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-12-01 18:52:11.293+05:30
36	1	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-12-01 18:52:11.363+05:30
37	1	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-12-01 18:52:11.431+05:30
38	1	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-12-01 18:52:11.502+05:30
39	1	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-12-01 18:52:11.572+05:30
40	1	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-12-01 18:52:11.639+05:30
41	1	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-12-01 18:52:11.712+05:30
42	1	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-12-01 18:52:11.78+05:30
43	1	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-12-01 18:52:11.848+05:30
44	1	6	CREDIT	2.55	\N	Annual Leave 2026-12	1	2026-12-01 18:52:11.915+05:30
45	4	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-12-01 18:52:12.006+05:30
46	4	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-12-01 18:52:12.079+05:30
47	4	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-12-01 18:52:12.147+05:30
48	4	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-12-01 18:52:12.218+05:30
49	4	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-12-01 18:52:12.286+05:30
50	4	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-12-01 18:52:12.358+05:30
51	4	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-12-01 18:52:12.427+05:30
52	4	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-12-01 18:52:12.494+05:30
53	4	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-12-01 18:52:12.562+05:30
54	4	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-12-01 18:52:12.631+05:30
55	4	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-12-01 18:52:12.698+05:30
56	4	6	CREDIT	2.55	\N	Annual Leave 2026-12	1	2026-12-01 18:52:12.766+05:30
57	5	6	CREDIT	0.53	\N	Annual Leave 2026-10	1	2026-12-01 18:52:12.857+05:30
58	5	6	CREDIT	1.97	\N	Annual Leave 2026-11	1	2026-12-01 18:52:12.927+05:30
59	5	6	CREDIT	2.04	\N	Annual Leave 2026-12	1	2026-12-01 18:52:12.996+05:30
60	7	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-12-01 18:52:13.093+05:30
61	7	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-12-01 18:52:13.166+05:30
62	7	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-12-01 18:52:13.238+05:30
63	7	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-12-01 18:52:13.309+05:30
64	7	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-12-01 18:52:13.376+05:30
65	7	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-12-01 18:52:13.444+05:30
66	7	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-12-01 18:52:13.511+05:30
67	7	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-12-01 18:52:13.579+05:30
68	7	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-12-01 18:52:13.648+05:30
69	7	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-12-01 18:52:13.715+05:30
70	7	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-12-01 18:52:13.783+05:30
71	7	6	CREDIT	2.55	\N	Annual Leave 2026-12	1	2026-12-01 18:52:13.853+05:30
72	6	6	CREDIT	1.84	\N	Annual Leave 2026-07	1	2026-12-01 18:52:13.948+05:30
73	6	6	CREDIT	2.04	\N	Annual Leave 2026-08	1	2026-12-01 18:52:14.018+05:30
74	6	6	CREDIT	1.97	\N	Annual Leave 2026-09	1	2026-12-01 18:52:14.091+05:30
75	6	6	CREDIT	2.04	\N	Annual Leave 2026-10	1	2026-12-01 18:52:14.158+05:30
76	6	6	CREDIT	1.97	\N	Annual Leave 2026-11	1	2026-12-01 18:52:14.227+05:30
77	6	6	CREDIT	2.04	\N	Annual Leave 2026-12	1	2026-12-01 18:52:14.294+05:30
78	9	6	CREDIT	1.51	\N	Annual Leave 2026-09	1	2026-12-01 18:52:14.384+05:30
79	9	6	CREDIT	2.04	\N	Annual Leave 2026-10	1	2026-12-01 18:52:14.451+05:30
80	9	6	CREDIT	1.97	\N	Annual Leave 2026-11	1	2026-12-01 18:52:14.518+05:30
81	9	6	CREDIT	2.04	\N	Annual Leave 2026-12	1	2026-12-01 18:52:14.648+05:30
82	8	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-12-01 18:52:14.738+05:30
83	8	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-12-01 18:52:14.805+05:30
84	8	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-12-01 18:52:14.873+05:30
85	8	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-12-01 18:52:14.94+05:30
86	8	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-12-01 18:52:15.009+05:30
87	8	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-12-01 18:52:15.077+05:30
88	8	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-12-01 18:52:15.144+05:30
89	8	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-12-01 18:52:15.212+05:30
90	8	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-12-01 18:52:15.279+05:30
91	8	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-12-01 18:52:15.347+05:30
92	8	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-12-01 18:52:15.415+05:30
93	8	6	CREDIT	2.55	\N	Annual Leave 2026-12	1	2026-12-01 18:52:15.483+05:30
247	6	6	CREDIT	1.98	\N	Annual Leave 2026-11	1	2026-11-23 19:41:33.169+05:30
201	1	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-11-23 19:41:32.735+05:30
202	4	20	CREDIT	6.67	\N	Study Leave 2026	1	2026-11-23 19:41:32.756+05:30
203	1	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-23 19:41:32.783+05:30
204	4	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-23 19:41:32.798+05:30
205	5	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-23 19:41:32.807+05:30
206	6	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-23 19:41:32.814+05:30
207	1	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-23 19:41:32.829+05:30
208	4	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-23 19:41:32.84+05:30
209	5	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-23 19:41:32.847+05:30
210	6	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-23 19:41:32.855+05:30
211	1	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-23 19:41:32.867+05:30
212	4	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-23 19:41:32.876+05:30
213	5	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-23 19:41:32.883+05:30
214	6	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-23 19:41:32.89+05:30
215	1	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-23 19:41:32.902+05:30
216	4	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-23 19:41:32.913+05:30
217	5	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-23 19:41:32.921+05:30
218	6	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-23 19:41:32.929+05:30
219	1	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-11-23 19:41:32.992+05:30
220	1	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-11-23 19:41:32.998+05:30
221	1	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-11-23 19:41:33.002+05:30
222	1	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-11-23 19:41:33.008+05:30
223	1	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-11-23 19:41:33.012+05:30
224	1	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-11-23 19:41:33.018+05:30
225	1	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-11-23 19:41:33.024+05:30
226	1	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-11-23 19:41:33.028+05:30
227	1	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-11-23 19:41:33.032+05:30
228	1	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-11-23 19:41:33.036+05:30
229	1	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-11-23 19:41:33.04+05:30
230	4	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-11-23 19:41:33.052+05:30
231	4	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-11-23 19:41:33.057+05:30
232	4	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-11-23 19:41:33.062+05:30
233	4	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-11-23 19:41:33.07+05:30
234	4	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-11-23 19:41:33.075+05:30
235	4	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-11-23 19:41:33.083+05:30
236	4	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-11-23 19:41:33.091+05:30
237	4	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-11-23 19:41:33.104+05:30
238	4	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-11-23 19:41:33.108+05:30
239	4	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-11-23 19:41:33.112+05:30
240	4	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-11-23 19:41:33.116+05:30
241	5	6	CREDIT	0.46	\N	Annual Leave 2026-10	1	2026-11-23 19:41:33.129+05:30
242	5	6	CREDIT	1.97	\N	Annual Leave 2026-11	1	2026-11-23 19:41:33.135+05:30
243	6	6	CREDIT	1.78	\N	Annual Leave 2026-07	1	2026-11-23 19:41:33.148+05:30
244	6	6	CREDIT	2.03	\N	Annual Leave 2026-08	1	2026-11-23 19:41:33.154+05:30
245	6	6	CREDIT	1.98	\N	Annual Leave 2026-09	1	2026-11-23 19:41:33.16+05:30
246	6	6	CREDIT	2.03	\N	Annual Leave 2026-10	1	2026-11-23 19:41:33.164+05:30
248	6	7	DEBIT	-1.00	4	\N	10	2026-11-24 09:44:10.906+05:30
249	7	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-11-24 19:29:58.981+05:30
250	8	20	CREDIT	10.00	\N	Study Leave 2026	1	2026-11-24 19:29:59.002+05:30
251	7	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-24 19:29:59.065+05:30
252	8	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-24 19:29:59.084+05:30
253	9	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	1	2026-11-24 19:29:59.092+05:30
254	7	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-24 19:29:59.135+05:30
255	8	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-24 19:29:59.155+05:30
256	9	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	1	2026-11-24 19:29:59.162+05:30
257	7	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-24 19:29:59.201+05:30
258	8	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-24 19:29:59.216+05:30
259	9	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	1	2026-11-24 19:29:59.228+05:30
260	7	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-24 19:29:59.27+05:30
261	8	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-24 19:29:59.287+05:30
262	9	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	1	2026-11-24 19:29:59.295+05:30
263	7	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-11-24 19:29:59.56+05:30
264	7	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-11-24 19:29:59.566+05:30
265	7	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-11-24 19:29:59.57+05:30
266	7	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-11-24 19:29:59.575+05:30
267	7	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-11-24 19:29:59.58+05:30
268	7	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-11-24 19:29:59.585+05:30
269	7	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-11-24 19:29:59.591+05:30
270	7	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-11-24 19:29:59.595+05:30
271	7	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-11-24 19:29:59.599+05:30
272	7	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-11-24 19:29:59.604+05:30
273	7	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-11-24 19:29:59.609+05:30
274	8	6	CREDIT	2.55	\N	Annual Leave 2026-01	1	2026-11-24 19:29:59.659+05:30
275	8	6	CREDIT	2.30	\N	Annual Leave 2026-02	1	2026-11-24 19:29:59.664+05:30
276	8	6	CREDIT	2.55	\N	Annual Leave 2026-03	1	2026-11-24 19:29:59.669+05:30
277	8	6	CREDIT	2.46	\N	Annual Leave 2026-04	1	2026-11-24 19:29:59.673+05:30
278	8	6	CREDIT	2.55	\N	Annual Leave 2026-05	1	2026-11-24 19:29:59.678+05:30
279	8	6	CREDIT	2.47	\N	Annual Leave 2026-06	1	2026-11-24 19:29:59.682+05:30
280	8	6	CREDIT	2.54	\N	Annual Leave 2026-07	1	2026-11-24 19:29:59.687+05:30
281	8	6	CREDIT	2.55	\N	Annual Leave 2026-08	1	2026-11-24 19:29:59.694+05:30
282	8	6	CREDIT	2.47	\N	Annual Leave 2026-09	1	2026-11-24 19:29:59.7+05:30
283	8	6	CREDIT	2.55	\N	Annual Leave 2026-10	1	2026-11-24 19:29:59.704+05:30
284	8	6	CREDIT	2.46	\N	Annual Leave 2026-11	1	2026-11-24 19:29:59.708+05:30
285	9	6	CREDIT	1.45	\N	Annual Leave 2026-09	1	2026-11-24 19:29:59.72+05:30
286	9	6	CREDIT	2.04	\N	Annual Leave 2026-10	1	2026-11-24 19:29:59.727+05:30
287	9	6	CREDIT	1.97	\N	Annual Leave 2026-11	1	2026-11-24 19:29:59.733+05:30
289	2	20	CREDIT	10.00	\N	Study Leave 2026	\N	2026-12-08 21:00:00.137+05:30
290	2	7	CREDIT	8.00	\N	Medical Leave With Certificate 2026	\N	2026-12-08 21:00:00.23+05:30
291	2	8	CREDIT	7.00	\N	Medical Leave Without Certificate 2026	\N	2026-12-08 21:00:00.263+05:30
292	2	9	CREDIT	30.00	\N	Medical Leave Half Pay 2026	\N	2026-12-08 21:00:00.293+05:30
293	2	10	CREDIT	45.00	\N	Medical Leave Unpaid 2026	\N	2026-12-08 21:00:00.318+05:30
294	2	6	CREDIT	2.55	\N	Annual Leave 2026-01	\N	2026-12-08 21:00:00.386+05:30
295	2	6	CREDIT	2.30	\N	Annual Leave 2026-02	\N	2026-12-08 21:00:00.388+05:30
296	2	6	CREDIT	2.55	\N	Annual Leave 2026-03	\N	2026-12-08 21:00:00.39+05:30
297	2	6	CREDIT	2.46	\N	Annual Leave 2026-04	\N	2026-12-08 21:00:00.392+05:30
298	2	6	CREDIT	2.55	\N	Annual Leave 2026-05	\N	2026-12-08 21:00:00.394+05:30
299	2	6	CREDIT	2.47	\N	Annual Leave 2026-06	\N	2026-12-08 21:00:00.396+05:30
300	2	6	CREDIT	2.54	\N	Annual Leave 2026-07	\N	2026-12-08 21:00:00.398+05:30
301	2	6	CREDIT	2.55	\N	Annual Leave 2026-08	\N	2026-12-08 21:00:00.4+05:30
302	2	6	CREDIT	2.47	\N	Annual Leave 2026-09	\N	2026-12-08 21:00:00.401+05:30
303	2	6	CREDIT	2.55	\N	Annual Leave 2026-10	\N	2026-12-08 21:00:00.403+05:30
304	2	6	CREDIT	2.46	\N	Annual Leave 2026-11	\N	2026-12-08 21:00:00.404+05:30
305	2	6	CREDIT	2.55	\N	Annual Leave 2026-12	\N	2026-12-08 21:00:00.406+05:30
\.


--
-- Data for Name: leave_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.leave_types (id, code, name, "isPaid", "balanceTracking", accrual, "annualDays", "allowHalfDay", "allowNegative", "requiresDocument", "documentAfterDays", "maxDaysPerRequest", "isSandwichEligible", "isCompOff", "isActive", "sortOrder", "countryCodes", "requiresApproval", "isEncashable", "excludeWeeklyOffs", "excludeHolidays", "resetBalance", "carryForwardType", "calendarStartMonth", "carryForwardRules", "genderRestriction", "maxTimesInService", "eventWindowMonths", "eventLabel", "payPercent", "unlockAfterTypeIds", variants, "variantLabel") FROM stdin;
17	MAT-SICK-PAID	Maternity Baby Sick Paid	t	t	NONE	30.00	f	f	t	0	\N	f	f	t	140	{AE}	t	f	t	t	t	NONE	1	[]	Female	\N	\N	\N	100	{}	[]	\N
19	PAR	Parental Leave	t	t	NONE	5.00	f	f	f	0	\N	f	f	t	160	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	6	Child's date of birth	100	{}	[]	\N
20	STUDY	Study Leave	t	t	NONE	10.00	f	f	f	0	\N	f	f	t	170	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	100	{}	[]	\N
21	HAJJ	Hajj Leave Unpaid	f	f	NONE	0.00	f	f	f	0	30	t	f	t	180	{AE}	t	f	t	t	f	NONE	\N	[]	\N	1	\N	\N	0	{}	[]	\N
27	AL-CF-UNPAID	Annual Leave Carried Forward (Unpaid)	f	t	NONE	0.00	f	f	f	0	\N	f	f	t	30	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	0	{}	[]	\N
7	ML-CERT	Medical Leave With Certificate	t	t	NONE	8.00	f	f	t	0	\N	f	f	t	40	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	100	{}	[]	\N
8	ML-NOCERT	Medical Leave Without Certificate	t	t	NONE	7.00	f	f	f	0	\N	f	f	t	50	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	100	{}	[]	\N
22	UMRAH	Umrah Leave Unpaid	f	f	NONE	0.00	f	f	f	0	\N	t	f	t	190	{AE}	t	f	t	t	f	NONE	\N	[]	\N	\N	\N	\N	0	{}	[]	\N
11	HDL	Half Day Leave	f	f	NONE	0.00	t	f	f	0	\N	t	f	t	80	{AE}	t	f	t	t	f	NONE	\N	[]	\N	\N	\N	\N	0	{}	[]	\N
191	BRV	Bereavement Leave	t	f	NONE	0.00	f	f	f	0	\N	f	f	t	200	{AE}	t	f	t	t	f	NONE	\N	[]	\N	\N	\N	\N	100	{}	[{"label": "Spouse", "maxDays": 5}, {"label": "Parent, child, sibling, grandchild or grandparent", "maxDays": 3}]	Relationship
25	COMPOFF	Comp Off	t	t	NONE	0.00	t	f	f	0	\N	f	t	t	210	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	100	{}	[]	\N
9	ML-HALF	Medical Leave Half Pay	t	t	NONE	30.00	f	f	t	0	\N	f	f	t	60	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	50	{7,8}	[]	\N
10	ML-UNPAID	Medical Leave Unpaid	f	t	NONE	45.00	f	f	t	0	\N	f	f	t	70	{AE}	t	f	t	t	t	NONE	1	[]	\N	\N	\N	\N	0	{9}	[]	\N
15	MAT-HALF	Maternity Half Paid	t	t	NONE	15.00	f	f	f	0	\N	f	f	t	120	{AE}	t	f	t	t	t	NONE	1	[]	Female	\N	\N	\N	50	{14}	[]	\N
16	MAT-UNPAID	Maternity Unpaid	f	t	NONE	45.00	f	f	f	0	\N	f	f	t	130	{AE}	t	f	t	t	t	NONE	1	[]	Female	\N	\N	\N	0	{15}	[]	\N
12	LOP	LOP	f	f	NONE	0.00	t	f	f	0	\N	t	f	t	90	{AE}	t	f	t	t	f	NONE	\N	[]	\N	\N	\N	\N	0	{}	[]	\N
13	EL	Emergency Leave	f	f	NONE	0.00	t	f	f	0	\N	t	f	t	100	{AE}	t	f	t	t	f	NONE	\N	[]	\N	\N	\N	\N	0	{}	[]	\N
18	MAT-SICK-UNPAID	Maternity Baby Sick Unpaid	f	t	NONE	30.00	f	f	t	0	\N	f	f	t	150	{AE}	t	f	t	t	t	NONE	1	[]	Female	\N	\N	\N	0	{17}	[]	\N
6	AL	Annual Leave	t	t	NONE	30.00	t	f	f	0	\N	f	f	t	20	{AE}	t	f	t	t	t	CARRY_FORWARD	1	[{"action": "UNPAID_LEAVE", "category": "Blue Collar", "targetLeaveTypeId": 27}, {"action": "LEAVE_SALARY", "category": "White Collar", "targetLeaveTypeId": null}]	\N	\N	\N	\N	100	{}	[]	\N
14	MAT	Maternity Paid	t	t	NONE	45.00	f	f	f	0	\N	f	f	t	110	{AE}	t	f	t	t	t	NONE	1	[]	Female	\N	\N	\N	100	{}	[]	\N
\.


--
-- Data for Name: menu_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.menu_items (id, "parentId", name, "pageUrl", "iconClass", "displayOrder", "isMainMenu", "isActive") FROM stdin;
500	\N	Dashboard	/	fa fa-home	1	t	t
510	501	Employee list	/employees	\N	1	t	t
511	501	Documents	/documents	\N	2	t	t
520	502	Mark attendance	/attendance/mark	\N	1	t	t
521	502	My attendance	/attendance/my	\N	2	t	t
522	502	Team attendance	/attendance/team	\N	3	t	t
523	502	Correction requests	/attendance/corrections	\N	4	t	t
524	502	Reports	/attendance/reports	\N	5	t	t
530	503	My leave	/leave/my	\N	1	t	t
532	503	My comp off	/leave/comp-off	\N	2	t	t
531	503	Team leave	/leave/team	\N	3	t	t
540	504	Attendance setup	/attendance-setup	\N	1	t	t
541	504	Bulk update	/bulk-update	\N	2	t	t
543	504	Masters	/masters	\N	4	t	t
544	504	Users	/users	\N	5	t	t
545	504	Menus & rights	/access-control	\N	6	t	t
546	504	Leave balances	/leave-setup	\N	7	t	t
547	504	Salary templates	/salary-templates	\N	8	t	t
548	504	Modules	/modules	\N	9	t	t
550	505	General settings	/system-settings	\N	1	t	t
551	505	Custom fields	/custom-fields	\N	2	t	t
552	505	Profile rules	/profile-rules	\N	3	t	t
501	\N	Employees	\N	fa fa-users	3	t	t
502	\N	Time & Attendance	\N	fa fa-clock-o	4	t	t
503	\N	Leave Management	\N	fa fa-calendar	5	t	t
504	\N	Administration	\N	fa fa-cogs	6	t	t
505	\N	System Settings	\N	fa fa-sliders	7	t	t
515	\N	My profile	/my-profile	fa fa-id-card	2	t	t
512	501	Document expiry	/document-expiry	\N	3	t	t
\.


--
-- Data for Name: menu_user_overrides; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.menu_user_overrides (id, "userId", "menuItemId", "isInclude", "pageUrlOverride") FROM stdin;
\.


--
-- Data for Name: menu_user_type_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.menu_user_type_permissions (id, "userTypeId", "menuItemId", "pageUrlOverride", "isCreate", "isEdit", "isDelete") FROM stdin;
1	1	500	\N	f	f	f
2	2	500	\N	f	f	f
3	3	500	\N	f	f	f
4	4	500	\N	f	f	f
5	2	510	\N	f	f	f
6	3	510	\N	f	f	f
7	4	510	\N	f	f	f
8	1	511	\N	f	f	f
9	2	511	\N	f	f	f
10	3	511	\N	f	f	f
11	4	511	\N	f	f	f
12	1	520	\N	f	f	f
13	2	520	\N	f	f	f
14	3	520	\N	f	f	f
15	4	520	\N	f	f	f
16	1	521	\N	f	f	f
17	2	521	\N	f	f	f
18	3	521	\N	f	f	f
19	4	521	\N	f	f	f
20	2	522	\N	f	f	f
21	3	522	\N	f	f	f
22	4	522	\N	f	f	f
23	2	523	\N	f	f	f
24	3	523	\N	f	f	f
25	4	523	\N	f	f	f
26	2	524	\N	f	f	f
27	3	524	\N	f	f	f
28	4	524	\N	f	f	f
29	1	530	\N	f	f	f
30	2	530	\N	f	f	f
31	3	530	\N	f	f	f
32	4	530	\N	f	f	f
33	1	532	\N	f	f	f
34	2	532	\N	f	f	f
35	3	532	\N	f	f	f
36	4	532	\N	f	f	f
37	2	531	\N	f	f	f
38	3	531	\N	f	f	f
39	4	531	\N	f	f	f
40	3	540	\N	f	f	f
41	4	540	\N	f	f	f
42	3	541	\N	f	f	f
43	4	541	\N	f	f	f
44	3	543	\N	f	f	f
45	4	543	\N	f	f	f
46	3	544	\N	f	f	f
47	4	544	\N	f	f	f
48	3	545	\N	f	f	f
49	4	545	\N	f	f	f
50	3	546	\N	f	f	f
51	4	546	\N	f	f	f
52	3	547	\N	f	f	f
53	4	547	\N	f	f	f
54	3	548	\N	f	f	f
55	3	550	\N	f	f	f
56	3	551	\N	f	f	f
57	3	552	\N	f	f	f
58	1	515	\N	f	f	f
59	2	515	\N	f	f	f
60	3	515	\N	f	f	f
61	4	515	\N	f	f	f
62	5	500	\N	f	f	f
63	5	510	\N	f	f	f
64	5	511	\N	f	f	f
65	5	515	\N	f	f	f
66	3	512	\N	f	f	f
67	4	512	\N	f	f	f
68	5	512	\N	f	f	f
\.


--
-- Data for Name: messages; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.messages (id, code, text, "shortDesc", "messageTypeId", "displayOrder") FROM stdin;
2	INVALID_CREDENTIALS	Incorrect username and/or password. Please try again or click on Forgot Password to create a new password	Invalid Login	7	1
4	OK	Data retrieved successfully	Success Message	9	2
5	UPDATED	Data Updated Successfully	Records Update successfully	9	3
6	EMAIL_EXISTS	EmailId already exists	User Setup	7	4
7	EMPLOYEE_CODE_EXISTS	Employee code already exists.	Employee code	7	5
8	EMAIL_SENT	Email send Succesfully	Email Send	9	6
9	FILE_DOWNLOADED	File downloaded Successfully	File Download	9	7
10	HOLIDAY_EXISTS	Holiday Detail Already Exist	Holiday Details	7	8
11	WEEKLY_OFF_EXISTS	WOF List Already Exist	WeekilyConfig	7	9
12	SITE_YEAR_EXISTS	Site Already Exist for this year	WeekilyConfig	7	10
19	FILE_UPLOADED	File upload successfully	File Upload	9	11
20	MANDATORY_FIELDS_MISSING	Mandatory fields are not present	File Upload	7	12
23	COLUMN_MISSING	Column is missing {{0}}	Column Missing	7	13
24	INVALID_DATA	Invalid data	Invalid data	7	14
25	MANDATORY_MISSING	Mandatory fields missing	Mandatory	7	15
28	SHIFT_EXISTS	Shift Name Already Exists	Shift Master	7	16
30	INCORRECT_PASSWORD	Incorrect password	Payroll	7	17
\.


--
-- Data for Name: module_configurations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.module_configurations (id, "moduleKey", name, "isEnabled", "isImplemented", "dependsOn", "displayOrder", "updatedByProfileId", "updatedAt") FROM stdin;
1	user-management	User Management	t	t	{}	1	\N	2026-11-23 18:11:27.974+05:30
2	employee-management	Employee Management	t	t	{user-management}	2	\N	2026-11-23 18:11:27.977+05:30
3	document-management	Document Management	t	t	{employee-management}	3	\N	2026-11-23 18:11:27.978+05:30
4	leave-management	Leave Management	t	t	{employee-management}	4	\N	2026-11-23 18:11:27.979+05:30
5	attendance-management	Attendance Management	t	t	{employee-management}	5	\N	2026-11-23 18:11:27.979+05:30
6	payroll-management	Payroll Management	f	f	{employee-management,attendance-management}	6	\N	2026-11-23 18:11:27.981+05:30
7	leave-salary	Leave Salary	f	f	{leave-management,payroll-management}	7	\N	2026-11-23 18:11:27.982+05:30
8	full-final-settlement	Full & Final Settlement	f	f	{payroll-management}	8	\N	2026-11-23 18:11:27.983+05:30
9	onboarding	Onboarding	f	f	{employee-management}	9	\N	2026-11-23 18:11:27.984+05:30
10	performance-management	Performance Management	f	f	{employee-management}	10	\N	2026-11-23 18:11:27.985+05:30
\.


--
-- Data for Name: mood_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.mood_logs (id, "employeeId", date, mood, "createdAt") FROM stdin;
1	6	2026-11-24	Happy	2026-11-24 06:29:15.969+05:30
\.


--
-- Data for Name: one_time_login_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.one_time_login_tokens (id, "userId", "tokenHash", "createdAt", "expiresAt", "usedAt", "usedIp") FROM stdin;
\.


--
-- Data for Name: overtime_configurations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.overtime_configurations (id, name, type, "fixedAmount", "weekdayMultiplier", "weekendMultiplier", "isActive", "createdByProfileId", "createdAt", "updatedAt") FROM stdin;
1	Fixed OT on weekend and Holiday	FIXED_PER_DAY	150.00	\N	\N	t	\N	2026-11-23 18:11:28.067+05:30	2026-11-23 18:11:28.067+05:30
2	Weekday OT	HOURLY	\N	1.250	\N	t	\N	2026-11-23 18:11:28.07+05:30	2026-11-23 18:11:28.07+05:30
3	Weekend Hourly	HOURLY	\N	\N	1.500	t	\N	2026-11-23 18:11:28.072+05:30	2026-11-23 18:11:28.072+05:30
4	Fixed Monthly OT	FIXED_MONTHLY	500.00	\N	\N	t	\N	2026-11-23 18:11:28.075+05:30	2026-11-23 18:11:28.075+05:30
\.


--
-- Data for Name: parameter_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.parameter_types (id, name) FROM stdin;
7	Two-Factor Authentication
16	FLSA Classification
23	W-4 Filing Status
24	Grade
25	Professional Tax State
27	Mood
28	Employee Category
29	Department
30	Employment Status
1	User Type
2	User Status
3	Log Type
4	Message Type
5	Data Type
6	Field Data Type
8	Passport Type
9	Marital Status
10	Gender
11	BloodGroup
12	Source of hire
13	Location
14	Employee Type
15	Dependant Relation
17	ExitReason
18	Date Range
19	Nationality
20	Employee Status
21	Contract Type
22	Visa Type
31	Access Role
32	Login Status
33	Attendance Processing
35	Skill Proficiency
36	Notice Period
37	Probation Period
38	Roster
39	Tax Regime
40	Bank Account Type
41	Pension Auto-Enrolment
42	Student Loan Plan
43	State Withholding
\.


--
-- Data for Name: parameters; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) FROM stdin;
9	3	Operations	2	2	t	\N
13	3	HR	6	6	t	\N
14	3	IT	7	7	t	\N
31	6	Fixed	\N	1	t	\N
32	6	Rotational	\N	2	t	\N
45	24	G3	\N	1	t	\N
46	24	G4	\N	2	t	\N
47	24	G5	\N	3	t	\N
48	24	G6	\N	4	t	\N
49	24	G7	\N	5	t	\N
71	7	Enabled	\N	1	t	\N
72	7	Disabled	\N	2	t	\N
75	25	Maharashtra	\N	1	t	\N
76	25	Karnataka	\N	2	t	\N
77	25	Tamil Nadu	\N	3	t	\N
78	25	Delhi	\N	4	t	\N
79	19	Old Regime	\N	1	t	\N
80	19	New Regime	\N	2	t	\N
87	23	Single	\N	1	t	\N
88	23	Married	\N	2	t	\N
93	16	Exempt	\N	1	t	\N
94	16	Non-exempt	\N	2	t	\N
95	27	Happy	\N	1	t	\N
96	27	OK	\N	2	t	\N
97	27	Sad	\N	3	t	\N
98	27	None	\N	4	t	\N
100	1	External	2	2	t	external
101	2	Active	1	1	t	active
102	2	Inactive	2	2	t	inactive
103	3	Login	1	1	t	login
104	4	Error	1	1	t	error
105	4	Warning	2	2	t	warning
106	4	Success	3	3	t	success
107	5	int	1	1	t	\N
108	5	range	2	2	t	\N
109	5	multiselect	3	3	t	\N
111	5	string	5	5	t	\N
173	5	Year	6	6	t	\N
174	5	Month	7	7	t	\N
112	6	string	1	1	t	\N
113	6	password	2	2	t	\N
16	6	bit	3	3	t	\N
17	6	date	4	4	t	\N
19	6	byte	5	5	t	\N
20	6	int	6	6	t	\N
23	6	upload	7	7	t	\N
114	6	singleselect	8	8	t	\N
115	6	multiselect	9	9	t	\N
116	6	Text	10	10	t	\N
117	8	Regular	1	1	t	\N
24	9	Single	1	1	t	\N
121	10	Female	1	1	t	\N
122	10	Male	2	2	t	\N
123	10	Other	3	3	t	\N
124	11	A+	1	1	t	\N
125	11	A-	2	2	t	\N
126	11	B+	3	3	t	\N
127	11	B-	4	4	t	\N
128	11	O+	5	5	t	\N
129	11	O-	6	6	t	\N
130	11	AB+	7	7	t	\N
131	11	AB-	8	8	t	\N
132	12	Direct	1	1	t	\N
133	12	Referral	2	2	t	\N
119	8	Diplomatic	3	3	t	\N
136	12	Advertisement	5	5	t	\N
137	13	Dubai	1	1	t	\N
53	13	AbuDhabi	2	2	t	\N
192	13	Nepal	3	3	t	\N
191	13	India	4	4	t	\N
138	14	Permanent	1	1	t	\N
139	14	On Contract	2	2	t	\N
140	14	Temporary	3	3	t	\N
141	14	Intern	4	4	t	\N
142	15	Wife	1	1	t	\N
143	15	Son	2	2	t	\N
118	8	Emergency	2	2	t	\N
1900	19	Afghan	100	10	t	\N
1901	19	American	101	11	t	\N
1902	19	Australian	102	12	t	\N
1903	19	Bahraini	103	13	t	\N
1904	19	Bangladeshi	104	14	t	\N
1905	19	British	105	15	t	\N
1906	19	Canadian	106	16	t	\N
1907	19	Chinese	107	17	t	\N
1908	19	Egyptian	108	18	t	\N
1909	19	Ethiopian	109	19	t	\N
1910	19	French	110	20	t	\N
1911	19	German	111	21	t	\N
1912	19	Iranian	112	22	t	\N
1913	19	Iraqi	113	23	t	\N
1914	19	Italian	114	24	t	\N
1915	19	Jordanian	115	25	t	\N
1916	19	Kenyan	116	26	t	\N
1917	19	Kuwaiti	117	27	t	\N
1918	19	Lebanese	118	28	t	\N
1919	19	Moroccan	119	29	t	\N
1920	19	Nepali	120	30	t	\N
1921	19	Nigerian	121	31	t	\N
1922	19	Omani	122	32	t	\N
1923	19	Qatari	123	33	t	\N
1924	19	Russian	124	34	t	\N
1925	19	Saudi	125	35	t	\N
1926	19	South African	126	36	t	\N
1927	19	Sri Lankan	127	37	t	\N
1928	19	Sudanese	128	38	t	\N
1929	19	Syrian	129	39	t	\N
1930	19	Tunisian	130	40	t	\N
1931	19	Ugandan	131	41	t	\N
1932	19	Yemeni	132	42	t	\N
2006	37	3 months	1	1	t	\N
157	28	White Collar	\N	2	t	\N
158	28	Blue Collar	\N	1	t	\N
159	29	Safety & Procurement	\N	8	t	\N
160	29	IT	\N	7	t	\N
161	29	HR	\N	6	t	\N
162	29	Admin	\N	5	t	\N
163	29	Finance	\N	4	t	\N
164	29	Stores	\N	3	t	\N
165	29	Operations	\N	2	t	\N
166	29	Sales	\N	1	t	\N
167	30	Active	\N	1	t	\N
168	30	On Notice	\N	2	t	\N
169	21	Unlimited Contract	\N	999	t	\N
170	21	Limited Contract	\N	999	t	\N
99	1	Internal	1	1	t	internal
110	5	singleselect	4	4	t	\N
120	9	Married	2	2	t	\N
135	12	Newspaper	4	4	t	\N
144	15	Daughter	3	3	t	\N
145	15	Parent	4	4	t	\N
146	15	Husband	5	5	t	\N
147	17	Terminated	1	1	t	\N
148	17	Resigned	2	2	t	\N
149	17	Absconded	3	3	t	\N
150	17	Other	4	4	f	\N
151	18	7 Days	7	1	t	\N
152	18	14 days	14	2	t	\N
153	18	30 Days	30	3	t	\N
154	18	60 Days	60	4	t	\N
155	18	90 Days	90	5	t	\N
156	18	More than 90 Days	91	6	t	\N
200	19	Indian	1	1	t	\N
201	19	Pakistani	2	2	t	\N
202	19	Filipino	3	3	t	\N
203	19	Emirati	4	4	t	\N
210	20	Active	1	1	t	\N
211	20	On Leave	2	2	t	\N
212	20	Suspended	3	3	t	\N
213	20	Terminated	4	4	t	\N
230	22	Employment	1	1	t	\N
231	22	Residence	2	2	t	\N
232	22	Visit	3	3	t	\N
233	22	Tourist	4	4	t	\N
1001	31	Executive	1	1	t	\N
1002	31	Manager	2	2	t	\N
1003	31	SystemAdmin	3	3	t	\N
1004	31	HRAdmin	4	4	t	\N
1011	32	Active	1	1	t	\N
1012	32	Locked	2	2	t	\N
1013	32	Disabled	3	3	t	\N
2001	33	Automatic	1	1	t	\N
2003	35	Beginner	1	1	t	\N
2004	36	1 month	1	1	t	\N
2005	36	2 months	2	2	t	\N
2007	38	Fixed	1	1	t	\N
2008	38	Rotational	2	2	t	\N
2009	39	Old Regime	1	1	t	\N
2010	39	New Regime	2	2	t	\N
2011	40	Checking	1	1	t	\N
2012	40	Savings	2	2	t	\N
2013	41	Opted in	1	1	t	\N
2014	41	Opted out	2	2	t	\N
2015	42	Plan 1	1	1	t	\N
2016	42	Plan 2	2	2	t	\N
2017	42	Plan 4	3	3	t	\N
2018	42	Plan 5	4	4	t	\N
2019	42	Postgraduate loan	5	5	t	\N
2100	43	Alabama	1	1	t	\N
2101	43	Alaska	2	2	t	\N
2102	43	Arizona	3	3	t	\N
2103	43	Arkansas	4	4	t	\N
2104	43	California	5	5	t	\N
2105	43	Colorado	6	6	t	\N
2106	43	Connecticut	7	7	t	\N
2107	43	Delaware	8	8	t	\N
2108	43	District of Columbia	9	9	t	\N
2109	43	Florida	10	10	t	\N
2110	43	Georgia	11	11	t	\N
2111	43	Hawaii	12	12	t	\N
2112	43	Idaho	13	13	t	\N
2113	43	Illinois	14	14	t	\N
2114	43	Indiana	15	15	t	\N
2115	43	Iowa	16	16	t	\N
2116	43	Kansas	17	17	t	\N
2117	43	Kentucky	18	18	t	\N
2118	43	Louisiana	19	19	t	\N
2119	43	Maine	20	20	t	\N
2120	43	Maryland	21	21	t	\N
2121	43	Massachusetts	22	22	t	\N
2122	43	Michigan	23	23	t	\N
2123	43	Minnesota	24	24	t	\N
2124	43	Mississippi	25	25	t	\N
2125	43	Missouri	26	26	t	\N
2126	43	Montana	27	27	t	\N
2127	43	Nebraska	28	28	t	\N
2128	43	Nevada	29	29	t	\N
2129	43	New Hampshire	30	30	t	\N
2130	43	New Jersey	31	31	t	\N
2131	43	New Mexico	32	32	t	\N
2132	43	New York	33	33	t	\N
2133	43	North Carolina	34	34	t	\N
2134	43	North Dakota	35	35	t	\N
2135	43	Ohio	36	36	t	\N
2136	43	Oklahoma	37	37	t	\N
2137	43	Oregon	38	38	t	\N
2138	43	Pennsylvania	39	39	t	\N
2139	43	Rhode Island	40	40	t	\N
2140	43	South Carolina	41	41	t	\N
2141	43	South Dakota	42	42	t	\N
2142	43	Tennessee	43	43	t	\N
2143	43	Texas	44	44	t	\N
2144	43	Utah	45	45	t	\N
2145	43	Vermont	46	46	t	\N
2146	43	Virginia	47	47	t	\N
2147	43	Washington	48	48	t	\N
2148	43	West Virginia	49	49	t	\N
2149	43	Wisconsin	50	50	t	\N
2150	43	Wyoming	51	51	t	\N
204	19	Other	5	999	t	\N
1933	33	Manual	\N	2	t	\N
2151	31	PRO	5	5	t	\N
2153	35	Intermediate	\N	2	t	\N
2154	35	Advanced	\N	3	t	\N
2155	35	Expert	\N	4	t	\N
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.password_reset_tokens (id, "userId", "tokenHash", "createdAt", "expiresAt", "usedAt", "requestedIp", "usedIp") FROM stdin;
\.


--
-- Data for Name: profile_field_rules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.profile_field_rules (id, "countryCode", "sectionKey", "groupTitle", "fieldKey", "isVisible", "isRequired", "updatedByProfileId", "updatedAt") FROM stdin;
1	AE	personal	Personal details	dateOfBirth	\N	f	1	2026-11-24 06:34:11.454+05:30
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.profiles (id, "userTypeId", "statusId", "customerId", name, "middleName", "lastName", email, "contactNo", "dateOfBirth", "maritalStatusId", "genderId", "motherTongueId", "bloodGroupId", "nationalityId", "visaTypeId", "photoFileId", address, "linkId", "isSiteAccess", qualification, "homeCountryAddress", "homeCountryPhoneNo", "contractTypeId", "dateOfExit", "exitReasonCode", "exitRemarks", "dateOfRejoining", "createdAt", "createdById", "updatedAt") FROM stdin;
1	\N	\N	\N	System Admin	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-22 18:21:53.743+05:30	\N	2026-11-22 18:21:53.743+05:30
7	\N	\N	\N	Abdul	\N	Samad	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-22 18:40:00.388+05:30	\N	2026-11-22 18:40:00.388+05:30
11	\N	\N	\N	Binu	\N	Sunar	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-24 13:01:44.8+05:30	\N	2026-11-24 13:01:44.8+05:30
12	\N	\N	\N	Ekta Magan	\N	Chaturvedi	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-24 13:07:17.509+05:30	\N	2026-11-24 13:09:33.565+05:30
3	\N	\N	\N	Mohsin	\N	Sayed	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-07 16:04:42.604+05:30	\N	2026-12-07 16:26:20.334+05:30
13	\N	\N	\N	Sample	\N	Spouse	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:09:36.281+05:30	\N	2026-12-08 20:09:36.281+05:30
14	\N	\N	\N	Sample	\N	Daughter	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:09:36.293+05:30	\N	2026-12-08 20:09:36.293+05:30
8	\N	\N	\N	ARUN PADMAKUMAR	\N	REMABHAI	mohsin.sayed@emqube.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-22 18:41:30.406+05:30	\N	2026-12-08 20:13:43.03+05:30
2	\N	\N	\N	Saritha Devi	\N	Rajagopalan	saritha@emoversuae.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-22 18:32:48.895+05:30	\N	2026-12-08 20:14:47.643+05:30
15	\N	\N	\N	Sample	\N	Parent	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:14:47.706+05:30	\N	2026-12-08 20:14:47.706+05:30
6	\N	\N	\N	Vishnu	\N	Anandhan	hrcoordinator@emoversuae.com	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-22 18:37:03.781+05:30	\N	2026-12-08 20:14:47.87+05:30
16	\N	\N	\N	Sample	\N	Parent	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:14:47.93+05:30	\N	2026-12-08 20:14:47.93+05:30
10	\N	\N	\N	Sujay CM	CHANDRIKA	MURALEEDHARAN	pradnya@emqube.com	\N	\N	\N	\N	\N	\N	\N	\N	4	\N	\N	t	\N	\N	\N	\N	\N	\N	\N	\N	2026-11-24 07:21:52.952+05:30	\N	2026-12-08 20:14:48.055+05:30
17	\N	\N	\N	Sample	\N	Parent	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:14:48.144+05:30	\N	2026-12-08 20:14:48.144+05:30
18	\N	\N	\N	Sample	\N	Parent	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:14:48.387+05:30	\N	2026-12-08 20:14:48.387+05:30
19	\N	\N	\N	Sample	\N	Father	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:19:57.326+05:30	\N	2026-12-08 20:19:57.326+05:30
20	\N	\N	\N	Sample	\N	Mother	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	f	\N	\N	\N	\N	\N	\N	\N	\N	2026-12-08 20:19:57.341+05:30	\N	2026-12-08 20:19:57.341+05:30
\.


--
-- Data for Name: ramadan_periods; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ramadan_periods (id, "countryCode", "startDate", "endDate") FROM stdin;
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roles (id, name, "isActive") FROM stdin;
1	Admin	t
2	Manager	t
3	Employee	t
\.


--
-- Data for Name: roster_entries; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roster_entries (id, "employeeId", date, "shiftId", "isWeeklyOff", source, "createdById", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: roster_pattern_days; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roster_pattern_days (id, "patternId", "dayIndex", "shiftId", "isWeeklyOff") FROM stdin;
\.


--
-- Data for Name: roster_patterns; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.roster_patterns (id, name, "cycleDays", "isActive", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: salary_templates; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.salary_templates (id, name, "countryCode", components, "isActive", "createdByProfileId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sessions (id, "userId", "refreshTokenHash", "issuedAt", "expiresAt", "lastUsedAt", "rotatedAt", "revokedAt", "revokedReason", "ipAddress", "userAgent", "familyId", "familyStartedAt") FROM stdin;
47	1	d014627d3e2b332d47fd894b0b0be3c70815cec8f9941603d92a40c67e8851d8	2026-11-24 12:09:24.135+05:30	2026-11-24 15:20:51.477+05:30	2026-11-24 12:24:53.12+05:30	2026-11-24 12:24:53.12+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
45	1	3dc68aa92b2cc76ad288b6b0c9a58975bd9d939c7369771e36f4501bbdc44a70	2026-11-24 11:53:23.198+05:30	2026-11-24 15:05:09.86+05:30	2026-11-24 12:09:23.932+05:30	2026-11-24 12:09:23.932+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
46	2	3fbe6e9e6e07a38ea7f9292278b6a0550654181b143b2e1b6c14800f4556c6e4	2026-11-24 11:53:37.342+05:30	2026-11-24 15:04:38.381+05:30	2026-11-24 12:09:37.85+05:30	2026-11-24 12:09:37.85+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	30c55dee-474a-4f5b-aa02-374e5bf3916f	2026-11-24 10:15:01.808+05:30
48	2	4676ad355f27de08b8f7579319d6731cd43716e38fe5f6bcec5cdf7d06df1380	2026-11-24 12:09:38.024+05:30	2026-11-24 15:15:37.785+05:30	2026-11-24 13:09:52.736+05:30	2026-11-24 13:09:52.736+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	30c55dee-474a-4f5b-aa02-374e5bf3916f	2026-11-24 10:15:01.808+05:30
79	4	18450dd761236325dc16207ea7c38db2c15411bc300bac018266377ffca809fb	2026-11-25 07:08:44.048+05:30	2026-11-25 10:08:44.048+05:30	2026-11-25 07:08:44.048+05:30	\N	\N	\N	::1	node	591cda20-b47f-40a3-a6c3-5472d9aa9be3	2026-11-25 07:08:44.048+05:30
43	5	7270e907e8eeebd35b92936efbda2799d5cfa02dca15ce1b0bb88d2bed487525	2026-11-24 11:30:37.485+05:30	2026-11-24 14:36:52+05:30	2026-11-24 11:53:05.602+05:30	2026-11-24 11:53:05.602+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2378754b-3701-4c22-b3b3-cf2ceeb0eb0c	2026-11-24 09:34:03.654+05:30
42	1	813cc11c5d1280c4eb4a7adec46cd21ebc3c484075d1e36049e577b83b69f158	2026-11-24 10:34:12.143+05:30	2026-11-24 13:40:18.025+05:30	2026-11-24 11:53:23.147+05:30	2026-11-24 11:53:23.147+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
41	2	ce6f1b08c440c15ed93b012c8b26ab6e24eaf21bfea00c68658103f55b17210c	2026-11-24 10:31:03.163+05:30	2026-11-24 13:43:03.057+05:30	2026-11-24 11:53:37.29+05:30	2026-11-24 11:53:37.29+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	30c55dee-474a-4f5b-aa02-374e5bf3916f	2026-11-24 10:15:01.808+05:30
44	5	a764f633c3fb13797c8966ab00f124540eabe325484408d02a632057f04fb376	2026-11-24 11:53:05.744+05:30	2026-11-24 14:58:51.993+05:30	2026-11-24 11:58:51.993+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	2378754b-3701-4c22-b3b3-cf2ceeb0eb0c	2026-11-24 09:34:03.654+05:30
49	1	89fea83be970d225a620e54589e3a3288b80458f38a3cf61b9c1c0e360259372	2026-11-24 12:24:53.391+05:30	2026-11-24 15:36:52.998+05:30	2026-11-24 12:40:52.923+05:30	2026-11-24 12:40:52.923+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
50	1	a69529f03867f4d7df027b6f934cb6a6e17a1dd31f194df24b23bdc6d574ec93	2026-11-24 12:40:53.134+05:30	2026-11-24 15:52:53.006+05:30	2026-11-24 12:56:52.883+05:30	2026-11-24 12:56:52.883+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
52	2	9cd64946db5de51138cf8a16cf98ffdedab56a141f03f5415d899c6d77e5d0d8	2026-11-24 13:09:52.754+05:30	2026-11-24 16:09:52.754+05:30	2026-11-24 13:09:52.754+05:30	\N	2026-11-24 13:09:57.033+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	30c55dee-474a-4f5b-aa02-374e5bf3916f	2026-11-24 10:15:01.808+05:30
51	1	8ac349e0c5dd8a7014836a6569d6f09c740ad8d558d3dfc2162210cb892f64a1	2026-11-24 12:56:53.014+05:30	2026-11-24 16:08:43.06+05:30	2026-11-24 13:12:52.943+05:30	2026-11-24 13:12:52.943+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
53	6	630e441928ed778c35de99297c7562c374dfff588dfa62064dead98f4e89d48d	2026-11-24 13:10:08.133+05:30	2026-11-24 16:23:07.999+05:30	2026-11-24 13:27:07.862+05:30	2026-11-24 13:27:07.862+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	5503eec3-ed9f-42f7-a29e-52b2eb13fea7	2026-11-24 13:10:08.133+05:30
54	1	4e3d64aeaa982b31ca3484712a674bd005f2f9534145b41aaf1a954c67bc459a	2026-11-24 13:12:53.091+05:30	2026-11-24 16:24:52.981+05:30	2026-11-24 13:28:52.873+05:30	2026-11-24 13:28:52.873+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
55	6	fe33cbd1d9fd914cbec473cd051e92767ef794e1f5c677cb39a50e049de7566f	2026-11-24 13:27:08.002+05:30	2026-11-24 16:33:07.925+05:30	2026-11-24 13:33:07.925+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	5503eec3-ed9f-42f7-a29e-52b2eb13fea7	2026-11-24 13:10:08.133+05:30
56	1	d4829e5f7712a0882f5c94a83ee1478df264a1c72746a8d0c4d1040992f06820	2026-11-24 13:28:53.009+05:30	2026-11-24 16:34:53.014+05:30	2026-11-24 13:34:53.014+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	55dd7097-0e93-4c55-b13d-de151edfce26	2026-11-24 09:30:21.177+05:30
57	1	1028e3486bb238628b5d33bf2bf397cacd65aee28b86deb5db1d8fc1021f82ee	2026-11-24 18:40:20.13+05:30	2026-11-24 21:52:20.981+05:30	2026-11-24 18:56:33.961+05:30	2026-11-24 18:56:33.961+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
58	1	cca155fb6474bfc00ade729e02554e911d0cacc75b555688614e8d8baac02d94	2026-11-24 18:56:34.001+05:30	2026-11-24 22:08:33.983+05:30	2026-11-24 19:12:33.956+05:30	2026-11-24 19:12:33.956+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
59	1	3bb6c556897451ec4922a8880c1efcf64d2afbfe47856834b70ce3f309d29feb	2026-11-24 19:12:33.996+05:30	2026-11-24 22:24:34.123+05:30	2026-11-24 19:28:20.999+05:30	2026-11-24 19:28:20.999+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
80	2	70696a0c322a23fdfc2f4f8f7d46e89d7dbe603fd20b9bc1820d24401c86cd31	2026-11-25 07:09:08.835+05:30	2026-11-25 10:09:08.835+05:30	2026-11-25 07:09:08.835+05:30	\N	\N	\N	::1	node	451b6eb7-e449-46af-9e53-f2ae9d297580	2026-11-25 07:09:08.835+05:30
60	1	34f5ea02de72e1d6445b7a58afa194fec1549973a22f5d7e0d8be30d7b772c51	2026-11-24 19:28:21.093+05:30	2026-11-24 22:39:33.107+05:30	2026-11-24 19:43:25.008+05:30	2026-11-24 19:43:25.008+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
62	4	e885aaebd3805dd6c658a378a13b729c9682c9e7c744293585bd3e3fd1dcc149	2026-11-24 19:54:37.059+05:30	2026-11-24 22:54:37.059+05:30	2026-11-24 19:54:37.059+05:30	\N	2026-11-24 19:55:16.673+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	1d43d0e8-c9f4-42b7-81d5-d34aaf12fd5e	2026-11-24 19:54:37.059+05:30
61	1	bec7b60d01fbdd744e66452b0e70345bd7c4b224b4df968f4ecb4d2843bc82b0	2026-11-24 19:43:25.116+05:30	2026-11-24 22:55:29.074+05:30	2026-11-24 19:59:29.008+05:30	2026-11-24 19:59:29.008+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
63	4	1d66c984084e782546e55a75121a2d59d8afd5702fa73b4e3d17db1965054d79	2026-11-24 19:55:37.088+05:30	2026-11-24 23:08:20.07+05:30	2026-11-24 20:11:06.483+05:30	2026-11-24 20:11:06.483+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	8f7d4125-ec13-4de4-8a12-dfe8cd291675	2026-11-24 19:55:37.088+05:30
64	1	36ea6dfa9641e524cca51da57e1a7e12f1575e443ef1f6ed588b1c1ac4b71367	2026-11-24 19:59:29.092+05:30	2026-11-24 23:11:29.072+05:30	2026-11-24 20:15:29.005+05:30	2026-11-24 20:15:29.005+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
66	1	b8a7cbd0843181d508d47d79c9fe00a36b141ae2bfa25412caf117b90aded71b	2026-11-24 20:15:29.088+05:30	2026-11-24 23:15:29.088+05:30	2026-11-24 20:15:29.088+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	9f83bd44-7e57-4326-9802-9f2a976786ab	2026-11-24 18:40:20.13+05:30
65	4	d159629cd5c75d38ccef17e15719d4c7730244b9252bddacbc437c3fc3986e79	2026-11-24 20:11:06.581+05:30	2026-11-24 23:16:20.158+05:30	2026-11-24 20:16:20.158+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	8f7d4125-ec13-4de4-8a12-dfe8cd291675	2026-11-24 19:55:37.088+05:30
68	2	5e8527999c65cd822e8864dfbe1234bb03eac45fc6804602125e563953ac118c	2026-11-25 07:01:23.563+05:30	2026-11-25 10:01:23.563+05:30	2026-11-25 07:01:23.563+05:30	\N	2026-11-25 07:01:39.327+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	801da4ef-9445-4700-beed-9781b1312321	2026-11-25 07:01:23.563+05:30
69	5	943ca4dd369570c235f893c22ba058f98c2677e2e04f90e5559808fc17742afb	2026-11-25 07:02:15.991+05:30	2026-11-25 10:02:15.991+05:30	2026-11-25 07:02:15.991+05:30	\N	2026-11-25 07:04:26.505+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	b85a85ed-a4ad-436a-8b8c-56a379417d1a	2026-11-25 07:02:15.991+05:30
71	2	e4774b0783141f0cc3111f384a2ac8913de94f6ee0c3e57f4cb606f1aad37cc2	2026-11-25 07:07:41.365+05:30	2026-11-25 10:07:41.365+05:30	2026-11-25 07:07:41.365+05:30	\N	\N	\N	::1	curl/8.21.0	8be926cf-3a3e-4c39-9cfa-57366ed0cc7c	2026-11-25 07:07:41.365+05:30
72	5	2e15168adea67ee98ed08e946f80654a6580fe98ae1ec99ad8e4cabc44023759	2026-11-25 07:07:42.461+05:30	2026-11-25 10:07:42.461+05:30	2026-11-25 07:07:42.461+05:30	\N	\N	\N	::1	curl/8.21.0	a3918581-6546-4f76-9196-c8406381ab32	2026-11-25 07:07:42.461+05:30
73	4	c61e440e93d4caf311b2ede8108df917f3019ea2a0f52fc0e7270305871374d9	2026-11-25 07:07:43.544+05:30	2026-11-25 10:07:43.544+05:30	2026-11-25 07:07:43.544+05:30	\N	\N	\N	::1	curl/8.21.0	38b8fd83-8927-4065-8533-fa994dc58038	2026-11-25 07:07:43.544+05:30
74	2	496cdabc2cf70e5c3ad914b573701db032a0fa67749ff245c13932182478a608	2026-11-25 07:07:51.557+05:30	2026-11-25 10:07:51.557+05:30	2026-11-25 07:07:51.557+05:30	\N	\N	\N	::1	curl/8.21.0	85c95ee0-58ad-488a-9834-ccb59f669bf0	2026-11-25 07:07:51.557+05:30
75	5	b0e5a9871f74c145bf3d937e93f4ff221bea787b9c69109ccacd1d179782202b	2026-11-25 07:07:52.083+05:30	2026-11-25 10:07:52.083+05:30	2026-11-25 07:07:52.083+05:30	\N	\N	\N	::1	curl/8.21.0	e456d57e-0c60-40a4-99d3-b8b36784e744	2026-11-25 07:07:52.083+05:30
76	4	91cb851f0ff93e985d7deac8e876a6a5c22d1a5d85b035049aa12879d5d8fc69	2026-11-25 07:07:52.563+05:30	2026-11-25 10:07:52.563+05:30	2026-11-25 07:07:52.563+05:30	\N	\N	\N	::1	curl/8.21.0	ac8ce4ae-14a7-42e2-9e22-ae7addcae2b1	2026-11-25 07:07:52.563+05:30
77	2	e89e03dcc8b8457149afd08fbda8d14e07e13ac0b49f5faf16a4f856589a6245	2026-11-25 07:08:43.363+05:30	2026-11-25 10:08:43.363+05:30	2026-11-25 07:08:43.363+05:30	\N	\N	\N	::1	node	930bc1a4-7282-4852-9c17-c40dc64c1828	2026-11-25 07:08:43.363+05:30
78	5	1924642388f1786b25b6f94b7efbe00d85028518c36aaf6907dc83733cdb1486	2026-11-25 07:08:43.726+05:30	2026-11-25 10:08:43.726+05:30	2026-11-25 07:08:43.726+05:30	\N	\N	\N	::1	node	681961dc-0c28-4fa4-a41c-211f43d31d9f	2026-11-25 07:08:43.726+05:30
67	1	6ffbe45b9c09492d9e01fb03e8c2a02205e7a845391fc2edb9059826b642045c	2026-11-25 07:00:11.855+05:30	2026-11-25 10:12:13.244+05:30	2026-11-25 07:16:13.043+05:30	2026-11-25 07:16:13.043+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
81	5	2e1656d9828ef5d70b2fe19c4758312dfa544ccf885c936c6dd654cd8b9c96d8	2026-11-25 07:09:09.203+05:30	2026-11-25 10:09:09.203+05:30	2026-11-25 07:09:09.203+05:30	\N	\N	\N	::1	node	14c4b9f5-c053-4724-809c-c26340aad99c	2026-11-25 07:09:09.203+05:30
82	4	6ff0d35dc120d6e2fd559d18392461bdfa98d3badea3d8e3657d32784d182934	2026-11-25 07:09:09.552+05:30	2026-11-25 10:09:09.552+05:30	2026-11-25 07:09:09.552+05:30	\N	\N	\N	::1	node	6b514aa5-436e-4569-a6da-8f111dcd45cd	2026-11-25 07:09:09.552+05:30
84	2	375c9ddb15efa6fb9aade27fccb218e5b1ce0b9c06286b40e2252525db3c055b	2026-11-25 07:10:08.884+05:30	2026-11-25 10:10:08.884+05:30	2026-11-25 07:10:08.884+05:30	\N	\N	\N	::1	node	c2cb6701-6057-48a5-a9a7-d222e18d1975	2026-11-25 07:10:08.884+05:30
83	2	980d1358a11de233ce93d7c1736cc4e6a42350e784cf61bc5b3f1e45c9725643	2026-11-25 07:09:19.047+05:30	2026-11-25 10:09:19.047+05:30	2026-11-25 07:09:19.047+05:30	\N	2026-11-25 07:11:20.594+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	3727e70a-d370-4e61-8441-d7aadf0d42a9	2026-11-25 07:09:19.047+05:30
86	4	0d2d07b1636ad3adc3b9946f7921b199529194af267d00705d448f138ab92e84	2026-11-25 07:13:14.976+05:30	2026-11-25 10:13:14.976+05:30	2026-11-25 07:13:14.976+05:30	\N	\N	\N	::1	node	69ceb87e-4e56-4b57-ab87-1138804fc657	2026-11-25 07:13:14.976+05:30
87	4	0a5579457f9779dcc76adaeb84a8cd7a9bc290187aff7f61a7bf26b6cad6b5e2	2026-11-25 07:13:59.085+05:30	2026-11-25 10:13:59.085+05:30	2026-11-25 07:13:59.085+05:30	\N	\N	\N	::1	node	e5e4820d-98bf-4960-9170-80de3ed29e63	2026-11-25 07:13:59.085+05:30
88	1	284d8bd142cf9b82c0e2af202caf9a865120ed5d03e7187508b172eb9f909d6b	2026-11-25 07:14:11.054+05:30	2026-11-25 10:14:11.054+05:30	2026-11-25 07:14:11.054+05:30	\N	\N	\N	::1	node	157a91b2-b93e-41e0-bb2f-4c470c4fe094	2026-11-25 07:14:11.054+05:30
85	4	db78a0a6f024732b6de1b2912e5abfce4e413f1c2f3241f857758e1d50d5d234	2026-11-25 07:11:26.826+05:30	2026-11-25 10:23:31.414+05:30	2026-11-25 07:27:31.304+05:30	2026-11-25 07:27:31.304+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
89	1	376095cb58831dddd71e8c460ee0079786092ef8c6fe31480c56a48379a78571	2026-11-25 07:16:13.22+05:30	2026-11-25 10:28:13.154+05:30	2026-11-25 07:32:13.035+05:30	2026-11-25 07:32:13.035+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
90	4	00b094d52a68cc869911e4aef208c8ce1d8f8ada0121761e1c96906cb2453ac5	2026-11-25 07:27:31.466+05:30	2026-11-25 10:39:31.419+05:30	2026-11-25 07:43:31.299+05:30	2026-11-25 07:43:31.299+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
91	1	386120b9bc3735eee7c55d81d4dc823aa12cb0c03ac4ce3e979aa794608d12f3	2026-11-25 07:32:13.204+05:30	2026-11-25 10:44:13.185+05:30	2026-11-25 07:48:13.038+05:30	2026-11-25 07:48:13.038+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
92	4	cc46aecef41b1ea5fccd431ffac6616f2884146d8239cc5dac901433aeddbf23	2026-11-25 07:43:31.475+05:30	2026-11-25 10:55:31.446+05:30	2026-11-25 07:59:31.297+05:30	2026-11-25 07:59:31.297+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
93	1	0e95b5b3a229f5b2f85af3af35f8afa73ab8b7412cd16ab97a8cc4c2e6745c32	2026-11-25 07:48:13.204+05:30	2026-11-25 11:00:13.267+05:30	2026-11-25 08:04:13.044+05:30	2026-11-25 08:04:13.044+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
94	4	3edaceba664d163e83cdc20b484058c1a632ee557555d3e58264a0133a454017	2026-11-25 07:59:31.468+05:30	2026-11-25 11:11:31.532+05:30	2026-11-25 08:15:31.334+05:30	2026-11-25 08:15:31.334+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
95	1	c86fa4de941f7bc5191dcb0fe0f3ecef6e60fd901b560efe244a03bb0ba43756	2026-11-25 08:04:13.211+05:30	2026-11-25 11:16:13.275+05:30	2026-11-25 08:20:13.069+05:30	2026-11-25 08:20:13.069+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
96	4	67a52c4060b713f4ef9e41b4935187f7ec29f1092543a925cb1f6866a1c90a61	2026-11-25 08:15:31.502+05:30	2026-11-25 11:27:32.147+05:30	2026-11-25 08:31:32.03+05:30	2026-11-25 08:31:32.03+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
97	1	462a4bcf32415d2705cc1ce9a91e0814253845105e63c4432680aecf7c2f1680	2026-11-25 08:20:13.256+05:30	2026-11-25 11:32:13.144+05:30	2026-11-25 08:36:13.023+05:30	2026-11-25 08:36:13.023+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
70	4	2e9bc77fb7b9189b897c16138d82dd31aabe56fcfb32e83bff02019961a7c54a	2026-11-25 07:04:36.208+05:30	2026-11-25 10:10:36.902+05:30	2026-11-25 08:42:31.193+05:30	2026-11-25 08:42:31.193+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	12b82ecc-0095-4df4-b869-108fa3da3b31	2026-11-25 07:04:36.208+05:30
100	4	e890eb3dc15c1f1f7a59b9cb8bac51d7ecd74bfdbaa41e56a1ffd442bbd46ba5	2026-11-25 08:42:31.327+05:30	2026-11-25 11:42:31.327+05:30	2026-11-25 08:42:31.327+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	12b82ecc-0095-4df4-b869-108fa3da3b31	2026-11-25 07:04:36.208+05:30
98	4	7f4ae1e135d05b1339087504e56984193492b1bc5eb774ef959c4eb569fa422f	2026-11-25 08:31:32.152+05:30	2026-11-25 11:43:32.139+05:30	2026-11-25 08:47:32.06+05:30	2026-11-25 08:47:32.06+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
99	1	6c2c8d941d058bd55eba5936237674a7fe42f6a40e2aaa3a9282071f04e3de9c	2026-11-25 08:36:13.148+05:30	2026-11-25 11:48:13.187+05:30	2026-11-25 08:52:13.055+05:30	2026-11-25 08:52:13.055+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
102	1	5d2b6abf39656a5a5be4083be850214210669f191fd57f70d034f29a66f79af0	2026-11-25 08:52:13.19+05:30	2026-11-25 11:52:13.19+05:30	2026-11-25 08:52:13.19+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	e49df3cd-a77e-4644-938c-0b767bf99bb8	2026-11-25 07:00:11.855+05:30
101	4	427b88e1871719a36f06fd0f7b09ee123850d6a5fccc82203e29408762c3e81d	2026-11-25 08:47:32.231+05:30	2026-11-25 11:53:32.382+05:30	2026-11-25 08:53:32.382+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	125d6586-39bc-418d-9178-f61168e02fc0	2026-11-25 07:11:26.826+05:30
103	1	6bcbb60ec884bf19ed3f579611579d74289f75f26941f370d6ac2595acd58f93	2026-11-25 12:34:42.567+05:30	2026-11-25 15:45:17.463+05:30	2026-11-25 12:50:43.07+05:30	2026-11-25 12:50:43.07+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8976f207-9b7d-4965-a1ac-f5df86e6901c	2026-11-25 12:34:42.567+05:30
105	5	c5dcd40e66efca99ebdd73e1c44daea81087fd7bb257dfb0b31e323bdae5a50a	2026-11-25 12:55:40.787+05:30	2026-11-25 16:07:41.296+05:30	2026-11-25 13:11:41.19+05:30	2026-11-25 13:11:41.19+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	1ea26a6e-929b-4b59-839a-9a0b34d8a20d	2026-11-25 12:55:40.787+05:30
104	1	11310cf59e050bba02813833f2da1821d964268b18cf98f1693a434762e6e760	2026-11-25 12:50:43.27+05:30	2026-11-25 16:02:05.976+05:30	2026-11-25 13:06:43.062+05:30	2026-11-25 13:06:43.062+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8976f207-9b7d-4965-a1ac-f5df86e6901c	2026-11-25 12:34:42.567+05:30
107	5	3f859d401ee0d42535ef2a83106bfb5fc4f77f7ec7a3e7431231fb72b63e5462	2026-11-25 13:11:41.38+05:30	2026-11-25 16:17:42.22+05:30	2026-11-25 13:17:42.22+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	1ea26a6e-929b-4b59-839a-9a0b34d8a20d	2026-11-25 12:55:40.787+05:30
106	1	db847e9cc0051a6906c78803a7615c4e7df55a6ad233ac3bf7ce80ca9c887a65	2026-11-25 13:06:43.247+05:30	2026-11-25 16:18:43.29+05:30	2026-11-25 13:18:43.29+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8976f207-9b7d-4965-a1ac-f5df86e6901c	2026-11-25 12:34:42.567+05:30
108	1	84e11102c4216325aaca5b44273ab8bb89d80e9468c64048f68f69321ed97286	2026-11-27 11:11:30.264+05:30	2026-11-27 14:20:51.012+05:30	2026-11-27 11:20:51.012+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	506ebcc3-fcf8-411a-a2ac-049d2d3ff600	2026-11-27 11:11:30.264+05:30
109	1	9b445d7d91d0402aeca0c3ad20c18623a7e7493f2bafe738d8e02d511860c1cd	2026-11-27 12:32:22.588+05:30	2026-11-27 15:44:23.704+05:30	2026-11-27 12:48:23.612+05:30	2026-11-27 12:48:23.612+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	672a54d2-d408-4858-8805-55d05ac52496	2026-11-27 12:32:22.588+05:30
111	1	00dbc9da10f0101f9d73c2a93b4380525ae32102eec320cc3e1f8d390311134c	2026-11-27 12:58:00.245+05:30	2026-11-27 15:58:00.245+05:30	2026-11-27 12:58:00.245+05:30	\N	\N	\N	::1	node	6e34a147-85e2-4f0b-ab85-d112e4ccbb31	2026-11-27 12:58:00.245+05:30
112	1	b90d2a2144e19beba79ab7d0e1046666b9cbc0bcae07f20c36ef55e3f38c9f18	2026-11-27 12:58:51.405+05:30	2026-11-27 15:58:51.405+05:30	2026-11-27 12:58:51.405+05:30	\N	\N	\N	::1	node	3d372ff1-608b-4968-875e-7c329a0eae89	2026-11-27 12:58:51.405+05:30
113	5	9552b251434ddc6cb870c9f126d3f51de65a9c8f9b4178628fa530f94e1f8e62	2026-11-27 12:58:51.862+05:30	2026-11-27 15:58:51.862+05:30	2026-11-27 12:58:51.862+05:30	\N	\N	\N	::1	node	a90ff618-30ce-4397-b2b8-890486e9bfd0	2026-11-27 12:58:51.862+05:30
114	1	535d2e0d9a5f2e7d449e3cff9c90bac570e1f3fde363a7711ac6299f7c2d08b5	2026-11-27 12:59:03.869+05:30	2026-11-27 15:59:03.869+05:30	2026-11-27 12:59:03.869+05:30	\N	\N	\N	::1	node	85492307-ceed-456c-aaed-b497dee12b2f	2026-11-27 12:59:03.869+05:30
110	1	3a003251b1298579582248fabdfbae933427ff06f6ff17d3f526f3b2c5ac9f32	2026-11-27 12:48:23.765+05:30	2026-11-27 15:59:27.569+05:30	2026-11-27 12:59:27.569+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	672a54d2-d408-4858-8805-55d05ac52496	2026-11-27 12:32:22.588+05:30
115	5	bb860ec58cd09a0e5a228c270173d53437863649805d046e20eb053e841dd4ea	2026-11-27 12:59:30.025+05:30	2026-11-27 15:59:30.025+05:30	2026-11-27 12:59:30.025+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/6.28899.6 Chrome/156.0.8078.100 Safari/537.36 MSIX	0f6bd652-94e4-4849-81d8-a6f792f843c2	2026-11-27 12:59:30.025+05:30
116	1	99f3d8f3c25f73b91dd4620e01af86aec598ced134e56ea181ca3f4b12c34997	2026-11-27 12:59:40.093+05:30	2026-11-27 15:59:40.093+05:30	2026-11-27 12:59:40.093+05:30	\N	\N	\N	::1	node	3274bcfb-9e92-4051-b8a2-bee3d1f62819	2026-11-27 12:59:40.093+05:30
1	1	6fc58bd151b05993bb2e50e96e6699fa40b6f88cc85298ea34f9efb1247cfaaf	2026-11-30 17:44:03.739+05:30	2026-11-30 20:44:03.739+05:30	2026-11-30 17:44:04.615+05:30	2026-11-30 17:44:04.615+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	d78a04bc-2439-4ef4-9730-3e890e529763	2026-11-30 17:44:03.739+05:30
2	1	a91b671d1052ed48e8f73e9963e8c79e34c9418adb5e8625418a276e088c3ae3	2026-11-30 17:44:04.67+05:30	2026-11-30 20:44:04.67+05:30	2026-11-30 17:44:04.67+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	d78a04bc-2439-4ef4-9730-3e890e529763	2026-11-30 17:44:03.739+05:30
3	1	cdcee39771e1f6b4bddc9223d7bc1c852c5caa2f58eb38ba898a648ffd85d49f	2026-11-30 18:02:14.478+05:30	2026-11-30 21:02:14.478+05:30	2026-11-30 18:02:15.624+05:30	2026-11-30 18:02:15.624+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
13	1	e00c8da6662c0b6764b0515c00571a1648a19cc7488f5b155d7552999040a820	2026-11-30 19:29:42.858+05:30	2026-11-30 22:29:42.858+05:30	2026-11-30 19:29:46.476+05:30	2026-11-30 19:29:46.476+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	75d31f2a-2292-4620-bb42-5c44070bf393	2026-11-30 19:29:42.858+05:30
10	1	162673394c692068ee0d1dcbdb733fe8db64d655dd69136fac101587587b999f	2026-11-30 18:42:17.553+05:30	2026-11-30 21:54:17.259+05:30	2026-11-30 18:54:17.259+05:30	\N	2026-11-30 18:57:05.753+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
7	1	b8a772ed4e09d34c4e5437051c0b4393434bf38bd0712dc7dcc925ecf57836fa	2026-11-30 18:22:17.564+05:30	2026-11-30 21:34:17.243+05:30	2026-11-30 18:38:17.431+05:30	2026-11-30 18:38:17.431+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
4	1	ef89f09a13a49a687fa3c7fb1330e9c1b40e4084c2ed9f0b536746ed096b1919	2026-11-30 18:02:15.675+05:30	2026-11-30 21:14:17.281+05:30	2026-11-30 18:18:17.433+05:30	2026-11-30 18:18:17.433+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
5	1	daa2222950e4723e8b2ec4a2876dc38d36cc525831e86c6ab14c1884fa93efb8	2026-11-30 18:18:17.573+05:30	2026-11-30 21:18:17.573+05:30	2026-11-30 18:20:17.552+05:30	2026-11-30 18:20:17.552+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
6	1	77a6ddf161f43222916042ea056af86ae495b2c65f3f2ee5555e58bcc97667a9	2026-11-30 18:20:17.595+05:30	2026-11-30 21:20:17.595+05:30	2026-11-30 18:22:17.521+05:30	2026-11-30 18:22:17.521+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
8	1	2d6aea469abcf3daaa9710ec22077c60c3dfeae28131f184d658d856d535ca61	2026-11-30 18:38:17.559+05:30	2026-11-30 21:38:17.559+05:30	2026-11-30 18:40:17.643+05:30	2026-11-30 18:40:17.643+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
9	1	5e847874f95bb090a8c16ad4b6c2e53ecfdf85902460555c240ae53158a0ef9d	2026-11-30 18:40:17.686+05:30	2026-11-30 21:40:17.686+05:30	2026-11-30 18:42:17.501+05:30	2026-11-30 18:42:17.501+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	180c0e20-08f0-414b-959e-914ceb0e9ddd	2026-11-30 18:02:14.478+05:30
11	4	a944759aad5c3aaaeabb7ac194b111525137b85e2012b69df0456f99738e2701	2026-11-30 19:26:00.442+05:30	2026-11-30 22:26:00.442+05:30	2026-11-30 19:26:00.442+05:30	\N	2026-11-30 19:26:14.198+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	03eb9a85-f85e-410a-896e-0a96e5c3075e	2026-11-30 19:26:00.442+05:30
12	1	943865a432efb23e8ed6010c7764e44ed3dbf197f4bcaeac260d8b460906ec19	2026-11-30 19:26:43.254+05:30	2026-11-30 22:33:44.979+05:30	2026-11-30 19:33:44.979+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	da9a3926-fe07-4864-b744-ddeeb151ba0d	2026-11-30 19:26:43.254+05:30
14	1	b1084a12828247c25d55243b2684d7a6fe8f9236b9f98583799d8cb28ceda05b	2026-11-30 19:29:47.244+05:30	2026-11-30 22:29:47.244+05:30	2026-11-30 19:29:47.244+05:30	\N	2026-11-30 19:35:15.132+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	75d31f2a-2292-4620-bb42-5c44070bf393	2026-11-30 19:29:42.858+05:30
15	1	eb2703866efb25323678d9dd954e26bd126a244911e0ebec26c0913387275930	2026-12-01 10:49:44.409+05:30	2026-12-01 13:49:44.409+05:30	2026-12-01 10:49:45.194+05:30	2026-12-01 10:49:45.194+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	4eed211c-c69e-4b91-b39f-d4114cbb04ac	2026-12-01 10:49:44.409+05:30
16	1	dcc35f9ea4240c816507d70523a1302db38662e0994054f615feef0da7ff125a	2026-12-01 10:49:45.242+05:30	2026-12-01 13:49:45.242+05:30	2026-12-01 10:49:45.242+05:30	\N	2026-12-01 10:50:52.66+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	4eed211c-c69e-4b91-b39f-d4114cbb04ac	2026-12-01 10:49:44.409+05:30
28	1	8dbd4ead9f9af25ba95098771f0da3642c78ddf3b5c1081297ef488834a0ebbe	2026-12-01 16:22:50.839+05:30	2026-12-01 19:22:50.839+05:30	2026-12-01 16:22:50.839+05:30	\N	2026-12-01 16:23:29.137+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8a4a3e43-16d1-47c1-8745-2951ca943ba9	2026-12-01 16:22:49.949+05:30
17	2	7e482b66ecb26863f662db9bb6f4925318dbda1b8205acadc635adce4a97db17	2026-12-01 10:58:47.352+05:30	2026-12-01 14:10:48.653+05:30	2026-12-01 11:14:49.062+05:30	2026-12-01 11:14:49.062+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
23	2	dca57699279af0435558edb8bf3b3fd4a94efeb49474fc5b4f920ef20f1ce109	2026-12-01 13:40:48.867+05:30	2026-12-01 16:52:48.665+05:30	2026-12-01 13:56:48.829+05:30	2026-12-01 13:56:48.829+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
18	2	58012d43e882e3a4d08893aaf03df206956b7981b8a7a55f7877a7e224e72e52	2026-12-01 11:14:49.21+05:30	2026-12-01 14:26:48.521+05:30	2026-12-01 11:30:48.596+05:30	2026-12-01 11:30:48.596+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
33	2	d1467d9b2558bea9206799d0d0bc59c2591ddc8034ee780e99efd1fb18091157	2026-12-01 17:27:42.449+05:30	2026-12-01 20:39:42.137+05:30	2026-12-01 17:43:42.307+05:30	2026-12-01 17:43:42.307+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
19	2	bf70d9cedabd543ca85feffa8d26bea1dc41a384589cf7a75be33c6d8b3b14ce	2026-12-01 11:30:48.736+05:30	2026-12-01 14:42:48.666+05:30	2026-12-01 11:46:48.81+05:30	2026-12-01 11:46:48.81+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
20	2	c54ffbf04606b86a43755aa878bc3ff951856db9c2bb2fa7a3c6ed4fc7c735c6	2026-12-01 11:46:48.924+05:30	2026-12-01 14:46:48.924+05:30	2026-12-01 13:25:32.036+05:30	2026-12-01 13:25:32.036+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
21	2	150586360e1474ff2f1d846705c5da2af99d3501a590d9c27b9812efe4d60493	2026-12-01 13:25:32.215+05:30	2026-12-01 16:25:32.215+05:30	2026-12-01 13:25:32.875+05:30	2026-12-01 13:25:32.875+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
24	2	cfab590ad6ca111eedc70e23dc2804adfa14fa435fe0746ec4ce9e071d8a88e9	2026-12-01 13:56:48.96+05:30	2026-12-01 17:08:48.69+05:30	2026-12-01 14:12:48.81+05:30	2026-12-01 14:12:48.81+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
22	2	4a7a2608d9f19b2511c263da08afa33bf03a9da2947742ec1211a42328552ea7	2026-12-01 13:25:32.923+05:30	2026-12-01 16:36:48.454+05:30	2026-12-01 13:40:48.732+05:30	2026-12-01 13:40:48.732+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
29	2	6377db760bba4cad4d2cffaab19f3b6f9f1821645f7e710dd26fbab7dc91afc9	2026-12-01 16:23:40.578+05:30	2026-12-01 19:35:41.608+05:30	2026-12-01 16:39:41.783+05:30	2026-12-01 16:39:41.783+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
25	2	a7c93634ab9eb1f36bde303eac0f8387ab872dbdb220f502843ac3ac2d3ef962	2026-12-01 14:12:48.933+05:30	2026-12-01 17:24:48.669+05:30	2026-12-01 14:28:48.798+05:30	2026-12-01 14:28:48.798+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
26	2	69f41ffbb3db6a79a202894949577db3404b7c4ed688ed8f7cde0141f0983537	2026-12-01 14:28:48.924+05:30	2026-12-01 17:28:48.924+05:30	2026-12-01 14:28:48.924+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	9cf5d412-8051-46d2-a8c4-5a77bb6a7367	2026-12-01 10:58:47.352+05:30
27	1	f06be8a0f65b299e1abde8446492bae780bb6ecb5860c485b6d54bfcb43fdafd	2026-12-01 16:22:49.949+05:30	2026-12-01 19:22:49.949+05:30	2026-12-01 16:22:50.787+05:30	2026-12-01 16:22:50.787+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8a4a3e43-16d1-47c1-8745-2951ca943ba9	2026-12-01 16:22:49.949+05:30
32	2	05f5141e5a09aa6d4eb1cac9c8c9bf1d887d8c4c9d1b7aea7752f471c8bcc8c3	2026-12-01 17:11:42.517+05:30	2026-12-01 20:23:42.126+05:30	2026-12-01 17:27:42.315+05:30	2026-12-01 17:27:42.315+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
30	2	8c0c63571a6569bfe68199a0b5e5ec1adb2ce8209d0d578e3448b9881851f94f	2026-12-01 16:39:41.922+05:30	2026-12-01 19:51:41.623+05:30	2026-12-01 16:55:41.735+05:30	2026-12-01 16:55:41.735+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
31	2	7d6b615ac92a64dc8bc977c85bac8797d8b9ae83f5595f9b0d015c9ad9e53c45	2026-12-01 16:55:41.883+05:30	2026-12-01 20:07:42.166+05:30	2026-12-01 17:11:42.392+05:30	2026-12-01 17:11:42.392+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
34	2	24be64542325c1af595031acc026543eda6892397aafcafd2e198d871ef3b085	2026-12-01 17:43:42.436+05:30	2026-12-01 20:55:42.155+05:30	2026-12-01 17:59:42.307+05:30	2026-12-01 17:59:42.307+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
35	2	93f864d1b879dd8ccfbf1680145eb3ececb7dad4433fccc8594c80ea8bf4492d	2026-12-01 17:59:42.434+05:30	2026-12-01 21:11:42.215+05:30	2026-12-01 18:15:42.178+05:30	2026-12-01 18:15:42.178+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
36	1	fdbfb26e1f284ad2474f4f95e4ad3856a75459d18b39d7aed5cc21212a5e842d	2026-12-01 18:03:44.953+05:30	2026-12-01 21:08:45.721+05:30	2026-12-01 18:20:29.771+05:30	2026-12-01 18:20:29.771+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5a8796d0-eeaf-4687-b2dd-6244f1fdb28c	2026-12-01 18:03:44.953+05:30
38	1	4cd14921e9b2679fc1ad5b835de599160950e73603d8357339da5b44461c5285	2026-12-01 18:20:32.992+05:30	2026-12-01 21:28:00.471+05:30	2026-12-01 18:28:00.471+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5a8796d0-eeaf-4687-b2dd-6244f1fdb28c	2026-12-01 18:03:44.953+05:30
37	2	690fa23820f611b8fe77b528521e3915d47b6d1d3a204105e985fa78ab569747	2026-12-01 18:15:42.315+05:30	2026-12-01 21:27:42.146+05:30	2026-12-01 18:31:42.351+05:30	2026-12-01 18:31:42.351+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
124	4	ba8db8d7df069c325cac5e2540c37f23ea3150a7fdc76f3c6c2143fd8c8bdc8d	2026-12-01 18:59:12.151+05:30	2026-12-01 21:59:12.151+05:30	2026-12-01 18:59:12.151+05:30	\N	2026-12-01 18:59:20.765+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	679f6eb8-636d-40a5-9897-93940ea51df7	2026-12-01 18:59:12.151+05:30
118	1	fd9bac13acafa32aa3e004ea49f63013ba009d990de948af37a6cc311d7c3bd2	2026-12-01 18:46:50.685+05:30	2026-12-01 21:58:59.422+05:30	2026-12-01 18:58:59.422+05:30	\N	2026-12-01 18:59:23.436+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	432f1a3f-7dfc-4577-a99b-092145d29f32	2026-12-01 18:46:50.685+05:30
39	1	01812075afdad6391191724c3f76c1803f4c90eeaf01a0f4dc0b96b119b4456d	2026-12-01 18:28:05.796+05:30	2026-12-01 21:41:08.561+05:30	2026-12-01 18:43:22.095+05:30	2026-12-01 18:43:22.095+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	19b1d5d1-6e87-4a9f-975d-21b445647121	2026-12-01 18:28:05.796+05:30
117	1	4b2f63d87f5d840ef8f38968c1c44cea71f10692b083f9455988e339a92a9789	2026-12-01 18:43:23.527+05:30	2026-12-01 21:43:23.527+05:30	2026-12-01 18:43:23.527+05:30	\N	2026-12-01 18:46:45.668+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	19b1d5d1-6e87-4a9f-975d-21b445647121	2026-12-01 18:28:05.796+05:30
40	2	561e996190dcf7043b3df4b91ac71f054713ae63d2682ae49caba8b647d40ec4	2026-12-01 18:31:42.501+05:30	2026-12-01 21:43:42.159+05:30	2026-12-01 18:47:42.202+05:30	2026-12-01 18:47:42.202+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
123	2	56c7feb663e1d90eb6fd0fdde01db3cb5b843554817b8463c1dfbc92266156d9	2026-12-01 18:57:27.217+05:30	2026-12-01 22:09:28.488+05:30	2026-12-01 19:13:28.612+05:30	2026-12-01 19:13:28.612+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	213f0527-f042-4603-940c-28c04be99303	2026-12-01 18:57:27.217+05:30
128	2	8d2ce793ef5d852a165cb8666338d575040142720291a0ef811074c1dd347379	2026-12-01 19:13:28.74+05:30	2026-12-01 22:13:28.74+05:30	2026-12-01 19:13:28.74+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	213f0527-f042-4603-940c-28c04be99303	2026-12-01 18:57:27.217+05:30
122	5	a1f5432a9738dc52b466945502b4ad00ff0e65bc2dd7bc91de807e95e8578de8	2026-12-01 18:56:55.903+05:30	2026-12-01 21:56:55.903+05:30	2026-12-01 19:14:42.369+05:30	2026-12-01 19:14:42.369+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	e097618c-7e85-4f27-a442-b5a22262f93d	2026-12-01 18:56:55.903+05:30
120	1	21acfcde9f5778f2a7b00ec52400d5e551b1a04a748970f622583722bc8cc367	2026-12-01 18:47:43.56+05:30	2026-12-01 21:53:41.962+05:30	2026-12-01 18:53:41.962+05:30	\N	2026-12-01 18:57:19.251+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5b45d1f8-338f-4902-ac1b-e5e923a0d717	2026-12-01 18:47:43.56+05:30
129	5	2ee766551327b9d85aa231ed665d07e03b839e4ee5de28260571329c038efd1a	2026-12-01 19:14:42.514+05:30	2026-12-01 22:14:42.514+05:30	2026-12-01 19:14:42.514+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	e097618c-7e85-4f27-a442-b5a22262f93d	2026-12-01 18:56:55.903+05:30
125	1	1212c1266b1c7d9833b71e32e4f55221fc74cbe28c6bd9c39d109b9fa2062e5b	2026-12-01 18:59:23.179+05:30	2026-12-01 22:11:31.062+05:30	2026-12-01 19:15:31.3+05:30	2026-12-01 19:15:31.3+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
119	2	fe0870127fc76c8ab8a749523941ec09699e7780210ca25aa3f0f6879ec1729b	2026-12-01 18:47:42.25+05:30	2026-12-01 21:58:03.466+05:30	2026-12-01 18:58:03.466+05:30	\N	2026-12-01 18:59:08.398+05:30	logout	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	8fcae677-ad8c-47d9-8dc0-ac5128203427	2026-12-01 16:23:40.578+05:30
136	1	0ad2e732fa61d1bac17f089acc6040d58daa5dcc46384c31b6e1dc44e8215cf2	2026-12-01 20:51:31.577+05:30	2026-12-02 00:03:31.182+05:30	2026-12-01 21:07:31.321+05:30	2026-12-01 21:07:31.321+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
126	2	c74157a4e85d0e851e08eccd63871eb037c516280a333c28519072ef99871d09	2026-12-01 18:59:30.297+05:30	2026-12-01 22:10:45.53+05:30	2026-12-01 19:10:45.53+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	2de8bff2-6973-497c-a3a0-b0c29786336e	2026-12-01 18:59:30.297+05:30
131	1	e6975e4d2a7e09cbcff334aa796aa7bd272a8f358792a0a445616755c3e85464	2026-12-01 19:31:31.466+05:30	2026-12-01 22:43:31.241+05:30	2026-12-01 19:47:31.362+05:30	2026-12-01 19:47:31.362+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
121	4	33f2da28f1b0a769e6622f18c999d4b81986764fa7cde129b5ffd0b62a7ea2df	2026-12-01 18:55:50.664+05:30	2026-12-01 22:07:39.304+05:30	2026-12-01 19:11:39.548+05:30	2026-12-01 19:11:39.548+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	d2c3f470-0239-4b57-b1d5-d2b462a348cf	2026-12-01 18:55:50.664+05:30
127	4	e5f8c5d87b332984ae4ed8d904146ca453d87e8bc71050fd1ac289ddb603feb1	2026-12-01 19:11:39.596+05:30	2026-12-01 22:11:39.596+05:30	2026-12-01 19:11:39.596+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	d2c3f470-0239-4b57-b1d5-d2b462a348cf	2026-12-01 18:55:50.664+05:30
134	1	efd02dfbd73ef28e45ea86326a2e57d86cd12c0b9aca10681c2f59f74f75d352	2026-12-01 20:19:31.595+05:30	2026-12-01 23:31:31.203+05:30	2026-12-01 20:35:31.32+05:30	2026-12-01 20:35:31.32+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
130	1	a69030887d0341acf3d0a973316cb56bfb235860c2844d49c4c167bfb02a46f5	2026-12-01 19:15:31.423+05:30	2026-12-01 22:27:31.17+05:30	2026-12-01 19:31:31.323+05:30	2026-12-01 19:31:31.323+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
133	1	67b47f0b9276dd631141876fc88bdb14d27900f41deafe100334201c069cc788	2026-12-01 20:03:31.42+05:30	2026-12-01 23:15:31.188+05:30	2026-12-01 20:19:31.459+05:30	2026-12-01 20:19:31.459+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
132	1	ffaed678da5095535f3e27bd97cd1a63ec00ea31b54b4027fafc7e026c92a50d	2026-12-01 19:47:31.5+05:30	2026-12-01 22:59:31.262+05:30	2026-12-01 20:03:31.286+05:30	2026-12-01 20:03:31.286+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
135	1	cf19104f0e1e94668463b96d905e5ed38a118f4e63cdb051ebd3a987afdbd1a0	2026-12-01 20:35:31.459+05:30	2026-12-01 23:47:34.778+05:30	2026-12-01 20:51:31.443+05:30	2026-12-01 20:51:31.443+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
137	1	c4387c0c28105b3c84a77cd03dc7368785fe10c8e0a6ad223ceeb144068c85ea	2026-12-01 21:07:31.453+05:30	2026-12-02 00:19:31.191+05:30	2026-12-01 21:23:31.348+05:30	2026-12-01 21:23:31.348+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
138	1	e800959239366fe68a99949e4ab295c81e441ea8c80b57ef1cb09548caa6d95c	2026-12-01 21:23:31.48+05:30	2026-12-02 00:35:31.184+05:30	2026-12-01 21:39:31.303+05:30	2026-12-01 21:39:31.303+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
149	1	6404392ce579b89e34b7a274a1684f704b725c8573f31d23a276769c9e99d122	2026-12-02 12:03:40.3+05:30	2026-12-02 15:15:53.08+05:30	2026-12-02 12:19:54.031+05:30	2026-12-02 12:19:54.031+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
145	1	6ea29627336b5abed62e463175cc45c0c6fd07808fe5cdec292cc91355baefe3	2026-12-02 10:58:59.568+05:30	2026-12-02 14:11:07.978+05:30	2026-12-02 11:16:01.513+05:30	2026-12-02 11:16:01.513+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
139	1	f14810b76afee8699695a7a3b836bca411979b71432dcd8bfbc7a39d814d9a60	2026-12-01 21:39:31.428+05:30	2026-12-02 00:51:31.184+05:30	2026-12-01 21:55:31.306+05:30	2026-12-01 21:55:31.306+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
140	1	97a7a9af1acbbc5e94715b28237b2f1a2fc17dda660afc3b2a8b0320f1ef094c	2026-12-01 21:55:31.435+05:30	2026-12-02 01:07:31.175+05:30	2026-12-01 22:11:31.472+05:30	2026-12-01 22:11:31.472+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
157	1	e7c664693f3a2157a18d72a61ac57a76945855c52d103baa0e6bf40ea0cc25bc	2026-12-02 15:29:25.71+05:30	2026-12-02 18:29:25.71+05:30	2026-12-02 15:29:25.71+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068	88ec74fe-4cca-41f6-8c4b-c8fb9963ca1b	2026-12-02 15:29:25.71+05:30
146	1	e30791f88940dd6f728a020d07f4723070d3a7ba4c976cef22950a1104994a3d	2026-12-02 11:16:05.009+05:30	2026-12-02 14:28:03.189+05:30	2026-12-02 11:31:36.391+05:30	2026-12-02 11:31:36.391+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
141	1	6ffb1819fecb9dc285c76dc26a0846a92b7c7d3bc6312b5d1c38029bf15d7ae7	2026-12-01 22:11:31.589+05:30	2026-12-02 01:23:31.18+05:30	2026-12-01 22:27:31.312+05:30	2026-12-01 22:27:31.312+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
160	1	ca5d86844e197e5f7e9bca498cc14f87857ea149d8c8a65dd9d50cd2cb60f222	2026-12-02 16:12:54.416+05:30	2026-12-02 19:24:45.912+05:30	2026-12-02 16:28:22.447+05:30	2026-12-02 16:28:22.447+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
142	1	6b2a7deb4edb4815339dac24c387e8872e1dbb43d02051be7dbe270a37ce6fc4	2026-12-01 22:27:31.438+05:30	2026-12-02 01:39:31.201+05:30	2026-12-01 22:43:34.379+05:30	2026-12-01 22:43:34.379+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
150	1	454b933b729c262225c7a3140d9efbc27a588d875063ed10e7d17ecf4498070a	2026-12-02 12:19:57.306+05:30	2026-12-02 15:32:03.947+05:30	2026-12-02 12:36:00.992+05:30	2026-12-02 12:36:00.992+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
147	1	1b79a259edc4e9c6b6a7edbed789d4f26da4b8fa127c6b1cd6a88592093ebb6c	2026-12-02 11:31:38.74+05:30	2026-12-02 14:43:43.479+05:30	2026-12-02 11:47:05.058+05:30	2026-12-02 11:47:05.058+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
143	1	977bf7d022a88c6c6eadcf3f5ea6453da91cc981dbf100786e224b8c8a9c01a6	2026-12-01 22:43:34.509+05:30	2026-12-02 01:55:31.185+05:30	2026-12-01 22:59:31.329+05:30	2026-12-01 22:59:31.329+05:30	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
144	1	8e0db0a94bd264e4e7c387d8225fa1b84535137c2094951fc77d76edde855d6e	2026-12-01 22:59:31.46+05:30	2026-12-02 02:05:31.204+05:30	2026-12-01 23:05:31.204+05:30	\N	\N	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36	055bbed5-872c-4246-a8f9-e98269f7bac9	2026-12-01 18:59:23.179+05:30
153	1	89fb1bb7c4e7186fe765e9c049dfd4110ef4b3a8b1dc425ca5730ea84613c19b	2026-12-02 14:52:08.432+05:30	2026-12-02 18:04:12.196+05:30	2026-12-02 15:09:00.413+05:30	2026-12-02 15:09:00.413+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
148	1	02158a65d6f894d723cc6cfd45bbce0e0546411865877379d58d6681d90cc715	2026-12-02 11:47:08.174+05:30	2026-12-02 15:00:04.019+05:30	2026-12-02 12:03:37.78+05:30	2026-12-02 12:03:37.78+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
151	1	d64fc463ddc652e2354a99729ccde8ab29ee81caabc58105bf69214bc4eb3567	2026-12-02 12:36:04.269+05:30	2026-12-02 15:48:03.513+05:30	2026-12-02 12:53:38.091+05:30	2026-12-02 12:53:38.091+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
152	1	fdcf74dfb00675ccc6d05be582cca22de2d72111d6969426edee04758f5c47f8	2026-12-02 12:53:41.265+05:30	2026-12-02 16:05:52.926+05:30	2026-12-02 13:05:52.926+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	1bbc0f99-1daf-48f6-a3e0-bf28dba79980	2026-12-02 10:58:59.568+05:30
161	1	f493bb1146bbe23a8959ed4185fe197dd038776996178a2c87d19b6edb111550	2026-12-02 16:28:24.69+05:30	2026-12-02 19:41:24.261+05:30	2026-12-02 16:45:21.38+05:30	2026-12-02 16:45:21.38+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
156	1	87327ed427a57f8ed48561f9626dd46c8b13fdfbb4bb588cd3e95215a4b1add5	2026-12-02 15:24:55.254+05:30	2026-12-02 18:37:05.001+05:30	2026-12-02 15:41:00.374+05:30	2026-12-02 15:41:00.374+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
155	1	958fbddd256066d2f4a9215cefeef9341a1c68614b18e6f60f1034b6b497badf	2026-12-02 15:09:03.214+05:30	2026-12-02 18:20:51.84+05:30	2026-12-02 15:24:52.381+05:30	2026-12-02 15:24:52.381+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
158	1	f4e9240e9ff40303bf99c7943ee83612e62ccfd74b5e6c320fa9afe743ba539f	2026-12-02 15:41:03.438+05:30	2026-12-02 18:52:18.684+05:30	2026-12-02 15:56:16.757+05:30	2026-12-02 15:56:16.757+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
159	1	42402a9c2c4db406fbf58d2d4f28a363d14598d0c7573aa2c59f2d7a3c2cf435	2026-12-02 15:56:19.374+05:30	2026-12-02 19:07:20.33+05:30	2026-12-02 16:12:52.119+05:30	2026-12-02 16:12:52.119+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
162	1	604b440ee551ea1429e5d7dcd77dbc00715a5350029cd333a7fb0e225dac1f81	2026-12-02 16:45:24.194+05:30	2026-12-02 19:57:26.108+05:30	2026-12-02 17:01:21.529+05:30	2026-12-02 17:01:21.529+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
154	2	9b3447a83ccf570b4af5b33ec29b6fe713f50b8aa7e011cc3c68214534988b1f	2026-12-02 15:04:16.394+05:30	2026-12-02 18:10:25.338+05:30	2026-12-02 18:05:17.836+05:30	2026-12-02 18:05:17.836+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	0d6b8078-ab38-45cc-8043-fa786d060053	2026-12-02 15:04:16.394+05:30
175	1	1f8b50ea21e283c897de57a79d95aea64dc6892ede5c99eaf3f8efb8f4dbc820	2026-12-03 13:58:30.119+05:30	2026-12-03 17:10:22.674+05:30	2026-12-03 14:14:19.937+05:30	2026-12-03 14:14:19.937+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
163	1	ff5df679ef0c53bcdf93f5724e5e3e3a221a466f319d85c69a36932f23821b38	2026-12-02 17:01:24.379+05:30	2026-12-02 20:13:24.481+05:30	2026-12-02 17:17:21.382+05:30	2026-12-02 17:17:21.382+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
171	1	b5860e3c9acf71b8c8ce2ad2d8a67a346bc6a141991bfa8ddc3f99174be77dec	2026-12-02 18:38:02.548+05:30	2026-12-02 21:50:02.436+05:30	2026-12-02 18:53:59.801+05:30	2026-12-02 18:53:59.801+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5d47bfa5-6137-4db9-9fe2-479411b4330a	2026-12-02 18:21:52.305+05:30
164	1	f8e0d06b8b4af60d9fb03c57b1f25b5f4ddfd0c9c1c51d3f6b8f822bfd7e936a	2026-12-02 17:17:24.509+05:30	2026-12-02 20:29:23.581+05:30	2026-12-02 17:33:21.834+05:30	2026-12-02 17:33:21.834+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
172	1	268331d2309258845f4c60cad52d7038607883e30e46329e01c274c694df880a	2026-12-02 18:54:02.873+05:30	2026-12-02 22:06:02.552+05:30	2026-12-02 19:06:02.552+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5d47bfa5-6137-4db9-9fe2-479411b4330a	2026-12-02 18:21:52.305+05:30
165	1	d8db006ceca8b6d201b963cd66b07b68a6acdb6c9b5c3e3fece5db56152828bb	2026-12-02 17:33:24.195+05:30	2026-12-02 20:45:24.403+05:30	2026-12-02 17:49:21.819+05:30	2026-12-02 17:49:21.819+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
178	1	e2f66ccb1b528438a0524799d4e2b03931f891e29cfe0b7205666aaa3164fa59	2026-12-03 14:44:48.514+05:30	2026-12-03 17:57:08.255+05:30	2026-12-03 15:01:05.627+05:30	2026-12-03 15:01:05.627+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
166	1	512ddc34a778505165302ff1ee49c020b1c10543bcd645a7e200321980ca16ed	2026-12-02 17:49:24.841+05:30	2026-12-02 21:01:24.618+05:30	2026-12-02 18:04:49.213+05:30	2026-12-02 18:04:49.213+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
167	1	db98095c16a1c3361a8fb412dba385b29f6f48ac3a92b204f77013e0ce56cdaf	2026-12-02 18:04:51.773+05:30	2026-12-02 21:04:51.773+05:30	2026-12-02 18:04:51.773+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7fddc6f7-9de4-437e-8ae7-a81526d1dc08	2026-12-02 14:52:08.432+05:30
168	2	48316072c071ce14aa633b28c48129cbd28292e3f09b1a1ff89e50cbd6c6e9a4	2026-12-02 18:05:20.128+05:30	2026-12-02 21:05:20.128+05:30	2026-12-02 18:05:20.128+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	0d6b8078-ab38-45cc-8043-fa786d060053	2026-12-02 15:04:16.394+05:30
169	2	5e2fe2d774a528827492402ac3eb8110abf84babdb9b2568b2fe4a6b2816e70f	2026-12-02 18:06:08.272+05:30	2026-12-02 21:06:08.272+05:30	2026-12-02 18:06:08.272+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0	1002ad7b-dd27-4606-bcb7-dd23a87e132a	2026-12-02 18:06:08.272+05:30
176	1	0d9fac4ce121a6c8d0e2ea48cd667c270f82408ff35ae505ae7a9979783be2b9	2026-12-03 14:14:23.111+05:30	2026-12-03 17:26:21.894+05:30	2026-12-03 14:29:30.079+05:30	2026-12-03 14:29:30.079+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
173	1	da4da1fc8472474cc6f65caa1578179ba3918cfae23ed1b984154aca4db04d1c	2026-12-03 12:46:14.789+05:30	2026-12-03 15:58:22.966+05:30	2026-12-03 13:02:20.538+05:30	2026-12-03 13:02:20.538+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
170	1	02f0956fb1f05acb2b94ff1de5cf389bd289729248ae4b11b15f62aab84a99d5	2026-12-02 18:21:52.305+05:30	2026-12-02 21:34:02.016+05:30	2026-12-02 18:37:59.886+05:30	2026-12-02 18:37:59.886+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	5d47bfa5-6137-4db9-9fe2-479411b4330a	2026-12-02 18:21:52.305+05:30
174	1	40b713da00fa467ee61cd607142bfee1f6355dc39572906df427f56b4a6b5cc6	2026-12-03 13:02:23.61+05:30	2026-12-03 16:02:23.61+05:30	2026-12-03 13:58:27.799+05:30	2026-12-03 13:58:27.799+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
182	2	cf928b0cd97e5e1ed10c9e094edc66bef2b3aa2eae5ec03368894503ccaf5118	2026-12-03 15:38:44.52+05:30	2026-12-03 18:50:43.813+05:30	2026-12-03 15:53:57.812+05:30	2026-12-03 15:53:57.812+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5cea0fa-20f4-475f-80d3-c171a1464811	2026-12-03 15:22:33.296+05:30
181	2	0ed3de28d321200d7f86cd27970b16c22440e3eeadb8815b675ae7e08c727335	2026-12-03 15:22:33.296+05:30	2026-12-03 18:33:48.819+05:30	2026-12-03 15:38:41.32+05:30	2026-12-03 15:38:41.32+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5cea0fa-20f4-475f-80d3-c171a1464811	2026-12-03 15:22:33.296+05:30
177	1	5c4a12db4388453be980cd85b368f90ddd095bce4dc1be16c87eebb51a8348c6	2026-12-03 14:29:32.368+05:30	2026-12-03 17:40:48.998+05:30	2026-12-03 14:44:45.753+05:30	2026-12-03 14:44:45.753+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
179	1	2b21c468be07cf2eea7c65eff62fac9a41e929727da52d7133f0fa12fdbadf37	2026-12-03 15:01:08.904+05:30	2026-12-03 18:13:08.852+05:30	2026-12-03 15:17:06.047+05:30	2026-12-03 15:17:06.047+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
180	1	ecbfdffab1d92a9898fe9383e5efcd7ffbd6c2ee4afd146a8bb77d009f9a2f0e	2026-12-03 15:17:08.652+05:30	2026-12-03 18:17:08.652+05:30	2026-12-03 15:17:08.652+05:30	\N	2026-12-03 15:20:03.714+05:30	account_unavailable	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	983669c3-9a48-4749-a0b9-a1b296fdd67e	2026-12-03 12:46:14.789+05:30
183	2	4dad77d9be280e4a5b3726450e4da1150332860df6f97678d880254d8372ac2f	2026-12-03 15:54:01.086+05:30	2026-12-03 19:06:09.16+05:30	2026-12-03 16:10:07.057+05:30	2026-12-03 16:10:07.057+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5cea0fa-20f4-475f-80d3-c171a1464811	2026-12-03 15:22:33.296+05:30
184	2	2cba61fb03f054f20833bad3983d308d8a1c7141876e1cc57dff6c13e9b144d1	2026-12-03 16:10:10.209+05:30	2026-12-03 19:15:16.191+05:30	2026-12-03 16:15:16.191+05:30	\N	2026-12-03 16:16:16.282+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5cea0fa-20f4-475f-80d3-c171a1464811	2026-12-03 15:22:33.296+05:30
186	2	8ebe9067538d525d25e6192c62305bcd7bd832ce876c42f392186774b877bb16	2026-12-03 16:28:25.221+05:30	2026-12-03 19:40:32.288+05:30	2026-12-03 16:44:30.298+05:30	2026-12-03 16:44:30.298+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
185	1	673acb2ed1d69d49c8e7aee06cab7794cd9bdf73f90d84efdc8e31f7af00d581	2026-12-03 16:24:00.141+05:30	2026-12-03 19:34:16.493+05:30	2026-12-03 16:39:15.641+05:30	2026-12-03 16:39:15.641+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a954d1b5-a756-4437-9e1d-43f0a055ed0a	2026-12-03 16:24:00.141+05:30
198	5	a5f5be32f666e577d59cf17cd371c79fc743ae78872e149f5f00254b8a16fa4f	2026-12-07 15:46:00.857+05:30	2026-12-07 18:51:52.342+05:30	2026-12-07 15:51:52.342+05:30	\N	2026-12-07 15:54:33.317+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	12960b02-fd2e-4998-9739-bddc1a95fd8a	2026-12-07 15:46:00.857+05:30
204	1	411ce73afc98bcd968d6602108c46a3f8697dc0053f51c2e29e5ef9d2571cc08	2026-12-07 16:33:36.46+05:30	2026-12-07 19:45:59.797+05:30	2026-12-07 16:49:57.363+05:30	2026-12-07 16:49:57.363+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
187	1	7ac3706f38482343d6a9f22f04d39a4527c68fc82f26c5e85ffbff5d35d7a8ee	2026-12-03 16:39:18.209+05:30	2026-12-03 19:52:07.849+05:30	2026-12-03 16:56:05.112+05:30	2026-12-03 16:56:05.112+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a954d1b5-a756-4437-9e1d-43f0a055ed0a	2026-12-03 16:24:00.141+05:30
199	4	3393d0ef5ca060f66e27ad28c8201c195b20687a5abb1383f089c26e6b547d18	2026-12-07 15:54:45.4+05:30	2026-12-07 19:00:42.515+05:30	2026-12-07 16:00:42.515+05:30	\N	2026-12-07 16:00:44.121+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	e3aafb68-3506-4f1c-bd31-1235b74fe379	2026-12-07 15:54:45.4+05:30
188	2	9960a8721e6a23e24b321e64164b8637abae0b2e8ca531c920d2c0b69d8f0a31	2026-12-03 16:44:32.85+05:30	2026-12-03 19:56:33.851+05:30	2026-12-03 17:00:31.147+05:30	2026-12-03 17:00:31.147+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
193	1	aeed832b45cf81b72a1ed1d037c537ea30c3887765b2a3594b83bb5778b70887	2026-12-03 17:29:07.804+05:30	2026-12-03 20:41:16.949+05:30	2026-12-03 17:44:16.931+05:30	2026-12-03 17:44:16.931+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9a17ed63-5df0-4ba9-8f0c-04bd6db7fc55	2026-12-03 17:29:07.804+05:30
194	2	7e30c691e00fd74c3db7d537beffe66d94341743c89e0ab32788476508343b2e	2026-12-03 17:32:34.246+05:30	2026-12-03 20:44:18.769+05:30	2026-12-03 17:48:30.264+05:30	2026-12-03 17:48:30.264+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
189	1	cf192044066899be204a16a0d9afe2e4e6c22fe5ec2a636c70cba85bb4dfa451	2026-12-03 16:56:08.286+05:30	2026-12-03 20:07:25.205+05:30	2026-12-03 17:12:03.02+05:30	2026-12-03 17:12:03.02+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a954d1b5-a756-4437-9e1d-43f0a055ed0a	2026-12-03 16:24:00.141+05:30
190	2	4afef9e32ece25e8f2a5691fea1fd6bb37cdf0a3a53425bf9061552895efce67	2026-12-03 17:00:34.221+05:30	2026-12-03 20:12:03.291+05:30	2026-12-03 17:16:31.264+05:30	2026-12-03 17:16:31.264+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
196	2	ae2ab6543e0df3eae9b8b3459daf730397c9ec7f91e59cd17be717e4bb851eae	2026-12-03 17:48:32.83+05:30	2026-12-03 20:54:47.805+05:30	2026-12-03 17:54:47.805+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
191	1	cc3d5bea3b93bced179611c37b9d4b838e555670f626b5454994194235f4e69a	2026-12-03 17:12:03.871+05:30	2026-12-03 20:23:45.908+05:30	2026-12-03 17:23:45.908+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a954d1b5-a756-4437-9e1d-43f0a055ed0a	2026-12-03 16:24:00.141+05:30
195	1	fe42e8c98e4caca1a48a9035edf441bf5b3fe82627b1c7ca50cf8031785c1268	2026-12-03 17:44:20.2+05:30	2026-12-03 20:57:16.298+05:30	2026-12-03 17:57:16.298+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9a17ed63-5df0-4ba9-8f0c-04bd6db7fc55	2026-12-03 17:29:07.804+05:30
192	2	913bbce819dab7991f0ffe04d3bbfc4d2ebdb2d8c285be7a4095888115dfd025	2026-12-03 17:16:33.823+05:30	2026-12-03 20:30:29.315+05:30	2026-12-03 17:32:31.072+05:30	2026-12-03 17:32:31.072+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5190217-a822-4a16-aff4-5f663b85ceca	2026-12-03 16:28:25.221+05:30
197	1	e3f52d8aec5b275726b34a324dca3fa55eb474c279f422a27ce3f99e021011bd	2026-12-07 15:45:08.364+05:30	2026-12-07 18:45:08.364+05:30	2026-12-07 15:45:08.364+05:30	\N	2026-12-07 15:45:55.311+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	efe72e44-a7eb-4596-b6c4-dee5bdbe29b5	2026-12-07 15:45:08.364+05:30
203	7	56dd79cbd70952a7f9b4d89b543ddd8afda7d021df198a6f6475761b6975e7b0	2026-12-07 16:26:57.393+05:30	2026-12-07 19:32:21.607+05:30	2026-12-07 16:32:21.607+05:30	\N	2026-12-07 16:33:30.421+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	24332ad8-d6d1-45cb-98b3-645cc4ccc7ba	2026-12-07 16:26:57.393+05:30
202	1	8c9b3c57fc94669f8d077370a4d34e44ac51fba07364fb0a2c4c0c4fec4d7a64	2026-12-07 16:17:51.517+05:30	2026-12-07 19:27:55.566+05:30	2026-12-07 16:33:33.701+05:30	2026-12-07 16:33:33.701+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
200	2	f021fc011cc55207e2d5cbd35f2f27b9bf04517e58d6cbbfbf06db5405460fff	2026-12-07 16:00:51.132+05:30	2026-12-07 19:13:38.256+05:30	2026-12-07 16:16:29.486+05:30	2026-12-07 16:16:29.486+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	740e7a2f-9953-49a0-bcdf-12de7c09f6df	2026-12-07 16:00:51.132+05:30
201	2	818cf4b3b6f59723d3e7453f37156244a1a7e53a6fe5c4cc86f19411c0510b71	2026-12-07 16:16:32.549+05:30	2026-12-07 19:16:32.549+05:30	2026-12-07 16:16:32.549+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	740e7a2f-9953-49a0-bcdf-12de7c09f6df	2026-12-07 16:00:51.132+05:30
208	1	99a96c7141d8a2c3369e92b94467c59005c24c260b43de8fa92a772abadaa7bf	2026-12-07 17:37:59.114+05:30	2026-12-07 20:49:59.327+05:30	2026-12-07 17:53:56.5+05:30	2026-12-07 17:53:56.5+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
209	1	b5871bc8fdf69948fd6831bf3e8ca3831b1b8454e0af2bf171853c00c21acca5	2026-12-07 17:53:58.763+05:30	2026-12-07 20:59:59.443+05:30	2026-12-07 17:59:59.443+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
206	1	f020a3ee283f66b66bcccc23b0f17e84e50c1a5aa79c868ee161fcf60d433a3f	2026-12-07 17:05:58.89+05:30	2026-12-07 20:17:59.918+05:30	2026-12-07 17:21:57.274+05:30	2026-12-07 17:21:57.274+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
205	1	d9b4fe6491cd11c78a88a58ac5964c86d4090d762364a8badb3087110b25dd12	2026-12-07 16:50:00.537+05:30	2026-12-07 20:02:00.153+05:30	2026-12-07 17:05:56.58+05:30	2026-12-07 17:05:56.58+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
207	1	c86d63b43ea1d1ebaac570581ce0d185a772cc8b9518e0d57f2ab91b1c540ba0	2026-12-07 17:21:59.884+05:30	2026-12-07 20:33:59.065+05:30	2026-12-07 17:37:56.541+05:30	2026-12-07 17:37:56.541+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	8c82e65d-dd32-435a-831a-138e0e48df61	2026-12-07 16:17:51.517+05:30
210	1	898f5781c71cbe4e7f83a9800a2e86dda5931d75dd02ae9ee1e527fc851a9e12	2026-12-08 17:50:34.05+05:30	2026-12-08 21:02:42.03+05:30	2026-12-08 18:06:41.317+05:30	2026-12-08 18:06:41.317+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	190f0072-091e-4bb4-9311-a56b94b1a9a3	2026-12-08 17:50:34.05+05:30
211	1	d7c03f9bd9448f2a79fa6efcba4a195c74a6b9f3d15e18244bb4a82cbddd89e5	2026-12-08 18:06:43.623+05:30	2026-12-08 21:12:44.16+05:30	2026-12-08 18:12:44.16+05:30	\N	2026-12-08 18:16:52.326+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	190f0072-091e-4bb4-9311-a56b94b1a9a3	2026-12-08 17:50:34.05+05:30
212	5	5d4044d132b7a2cc71639ae59cf069d991e953aeac8abcc87101db7a6a87955d	2026-12-08 18:16:57.918+05:30	2026-12-08 21:28:45.409+05:30	2026-12-08 18:32:53.471+05:30	2026-12-08 18:32:53.471+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	e5a6b017-3419-4eb1-83ad-f2121aedb555	2026-12-08 18:16:57.918+05:30
213	5	e7ca5db9fb323879e45d2847b0d2cf1dc8fe14156abc1a7eecc8dd101584abd5	2026-12-08 18:32:56.246+05:30	2026-12-08 21:44:56.07+05:30	2026-12-08 18:48:53.474+05:30	2026-12-08 18:48:53.474+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	e5a6b017-3419-4eb1-83ad-f2121aedb555	2026-12-08 18:16:57.918+05:30
214	5	781035a21e4ffaaa7fad4bbdb039bcfe94305e79ba7dc0d6d66560473d9dee70	2026-12-08 18:48:56.677+05:30	2026-12-08 21:48:56.677+05:30	2026-12-08 18:48:56.677+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	e5a6b017-3419-4eb1-83ad-f2121aedb555	2026-12-08 18:16:57.918+05:30
215	1	6fd4d6a6a607fff5b5b344c71fb42c3cbad558dbae0041242136d9d0d71139f2	2026-12-08 18:09:10.804+05:30	2026-12-08 21:21:11.896+05:30	2026-12-08 18:25:37.011+05:30	2026-12-08 18:25:37.011+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9446e34c-0dc8-4cdd-9c4c-0de41c63b920	2026-12-08 18:09:10.804+05:30
218	1	d57af7515fdca88840dca4e554e5388761e5a804e0ca6f17cb37f613722ce32d	2026-12-08 18:29:47.873+05:30	2026-12-08 21:29:47.873+05:30	2026-12-08 18:29:47.873+05:30	\N	\N	\N	::1	node	d8b924ed-634c-4411-b58b-fd15d97e7f25	2026-12-08 18:29:47.873+05:30
219	2	c0a0063cec5fbd284e923cb9b503d51e48d20a6089e5e3e54df0e2fd36a2e03c	2026-12-08 18:29:48.792+05:30	2026-12-08 21:29:48.792+05:30	2026-12-08 18:29:48.792+05:30	\N	\N	\N	::1	node	68623c10-b31b-430e-b92b-a1c3b3cb9117	2026-12-08 18:29:48.792+05:30
220	5	d2afd5a0a20d2f875ab8899131e50e7ac85b4f1354845c8232a1eb7f2e0dfd2f	2026-12-08 18:29:49.17+05:30	2026-12-08 21:29:49.17+05:30	2026-12-08 18:29:49.17+05:30	\N	\N	\N	::1	node	0e28988a-55b1-439c-8419-88d93a760e14	2026-12-08 18:29:49.17+05:30
221	4	acee481dd1ca5d94f65a54326322b94975d53fd5e1e531ed0b8e66d225f419fd	2026-12-08 18:29:49.391+05:30	2026-12-08 21:29:49.391+05:30	2026-12-08 18:29:49.391+05:30	\N	\N	\N	::1	node	bcdcbf6d-935c-4733-a53f-74a78d8c7739	2026-12-08 18:29:49.391+05:30
217	1	c4e26929f98c850fafb259a071eae0ceb753ed76eb38f28759972530d1550e39	2026-12-08 18:29:31.81+05:30	2026-12-08 21:29:31.81+05:30	2026-12-08 18:29:31.81+05:30	\N	2026-12-08 18:31:40.297+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	5a7665d5-ab6e-4c14-bb9b-beff5263e389	2026-12-08 18:29:31.81+05:30
222	4	361d622ae38b6ad4fe36bbafab0c54693996a2406f12479fc355e116ca0f2af1	2026-12-08 18:31:47.774+05:30	2026-12-08 21:31:47.774+05:30	2026-12-08 18:31:47.774+05:30	\N	2026-12-08 18:31:51.858+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	f717bdf9-7e9b-4b76-9ff5-c90443bec172	2026-12-08 18:31:47.774+05:30
223	5	8156e76d73f57d42982306c934a4051361957d85f54075978e83c9aff652c24e	2026-12-08 18:32:00.934+05:30	2026-12-08 21:32:00.934+05:30	2026-12-08 18:32:00.934+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	8b71d94e-5064-4ff3-a6c7-7d21e532fd40	2026-12-08 18:32:00.934+05:30
216	1	70299a257e0e56bf3eb04c9aae568eb56ee990e8400a61eb0a85e17ab6fc710d	2026-12-08 18:25:37.149+05:30	2026-12-08 21:25:37.149+05:30	2026-12-08 18:43:44.323+05:30	2026-12-08 18:43:44.323+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9446e34c-0dc8-4cdd-9c4c-0de41c63b920	2026-12-08 18:09:10.804+05:30
224	1	1e81f91b845a7404a6344ee4afbd8d616848317f292b6b80913ca2d2e43abba0	2026-12-08 18:43:44.356+05:30	2026-12-08 21:55:44.812+05:30	2026-12-08 18:59:58.754+05:30	2026-12-08 18:59:58.754+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9446e34c-0dc8-4cdd-9c4c-0de41c63b920	2026-12-08 18:09:10.804+05:30
226	1	73ecb5e703a54a19083575c9e9aef93a131237bacc3b45b6dab47879289c54d5	2026-12-08 19:08:25.113+05:30	2026-12-08 22:08:25.113+05:30	2026-12-08 19:08:25.113+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	41df607a-b00e-4600-9350-441d85a884d5	2026-12-08 19:08:25.113+05:30
228	1	5abf8b09b4613cea44daea85e6aad255e7d0bb1694d789d37a87555e687f0222	2026-12-08 19:13:46.753+05:30	2026-12-08 22:13:46.753+05:30	2026-12-08 19:13:46.753+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	a4cac953-810a-4157-b750-ddefb14aa02a	2026-12-08 19:13:46.753+05:30
225	1	fcc8371e77695856846309705cad7fbac09427c3e318dcfccb3fdbb8530d6773	2026-12-08 18:59:58.795+05:30	2026-12-08 22:11:06.868+05:30	2026-12-08 19:17:15.956+05:30	2026-12-08 19:17:15.956+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9446e34c-0dc8-4cdd-9c4c-0de41c63b920	2026-12-08 18:09:10.804+05:30
229	1	17cc7c539aa46967ffa8c7c69336e00032e24afde1808b13cde27961d0276db1	2026-12-08 19:17:15.965+05:30	2026-12-08 22:17:15.965+05:30	2026-12-08 19:17:15.965+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	9446e34c-0dc8-4cdd-9c4c-0de41c63b920	2026-12-08 18:09:10.804+05:30
227	1	a32e4e8f81a9b3b1a5d879e1028ee41acaa7006c305ca8c06857fb736251c3f6	2026-12-08 19:13:11.186+05:30	2026-12-08 22:13:11.186+05:30	2026-12-08 19:13:11.186+05:30	\N	2026-12-08 19:17:18.73+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	ede06087-5a01-493b-bad9-d84bf92a78ef	2026-12-08 19:13:11.186+05:30
230	4	d3cb6a1dbdbb9b26f4c949b877a48bc8f8385ad7b5ecaf4b3c1b9c7f07c23783	2026-12-08 19:17:22.741+05:30	2026-12-08 22:17:22.741+05:30	2026-12-08 19:17:22.741+05:30	\N	2026-12-08 19:17:46.741+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	6c805637-7fcd-4dc8-898d-9988912a771f	2026-12-08 19:17:22.741+05:30
233	4	fabc08fd25d5234e2549b0d1354cdbcd7321e2125264dd57718c7ad926d4c4d9	2026-12-08 19:20:04.832+05:30	2026-12-08 22:20:04.832+05:30	2026-12-08 19:20:04.832+05:30	\N	\N	\N	::1	node	efb6a9fa-637a-44f4-8028-ee67a496b4b5	2026-12-08 19:20:04.832+05:30
234	5	08f09523b0e3855faef9340fc5d34784cc140168b8b2fddf6f4d6ac0631a3a43	2026-12-08 19:20:04.979+05:30	2026-12-08 22:20:04.979+05:30	2026-12-08 19:20:04.979+05:30	\N	\N	\N	::1	node	391c5a5d-b72d-41b2-93d6-a92e3e51d2de	2026-12-08 19:20:04.979+05:30
235	2	3bd9b7ce94b0627693a38711cc4f3f3004f76595e82e91b676feaf261c82ef9f	2026-12-08 19:20:05.09+05:30	2026-12-08 22:20:05.09+05:30	2026-12-08 19:20:05.09+05:30	\N	\N	\N	::1	node	c1b7595f-6e89-4abc-ac37-2c3eb8999392	2026-12-08 19:20:05.09+05:30
232	1	0141ad44c6da185e6ba1ff396b9e9cab24b1cd122b36e9a5bb52f991a8cbd71f	2026-12-08 19:19:14.753+05:30	2026-12-08 22:25:26.042+05:30	2026-12-08 19:25:26.042+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	e9697f16-d1c1-4441-a3be-20f3657c5f5a	2026-12-08 19:19:14.753+05:30
236	1	b02efd6b4d476ac728d7fac5471ce8745a8c5de1ef1385dbf55463f41f551dbc	2026-12-08 19:29:47.875+05:30	2026-12-08 22:35:47.692+05:30	2026-12-08 19:35:47.692+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	cb759a64-f59e-4e15-8630-27d90a03b7f1	2026-12-08 19:29:47.875+05:30
231	1	d1da94b5eeb42c9879b0f71081bb45ad162edc47284541a2ece9373722044648	2026-12-08 19:17:50.258+05:30	2026-12-08 22:30:42.022+05:30	2026-12-08 19:33:48.401+05:30	2026-12-08 19:33:48.401+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	0e16a652-bbb1-44e2-b106-56bb29c5b354	2026-12-08 19:17:50.258+05:30
237	1	5b1c02e33fa58ca7dd8e6587952d161b74dddcb7c56d8e5295c754952eca1696	2026-12-08 19:33:48.412+05:30	2026-12-08 22:45:14.779+05:30	2026-12-08 19:49:14.713+05:30	2026-12-08 19:49:14.713+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	0e16a652-bbb1-44e2-b106-56bb29c5b354	2026-12-08 19:17:50.258+05:30
238	1	0aa80bf39851b65cd3710fd472b250208d48b0141e16b486d6abcc256515595e	2026-12-08 19:35:50.005+05:30	2026-12-08 22:47:45.82+05:30	2026-12-08 19:51:07.767+05:30	2026-12-08 19:51:07.767+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	54cdf011-40ad-4674-a459-75d334ae367b	2026-12-08 19:35:50.005+05:30
239	1	c46ae3c08ab635e79f819e7eaca932b8681b83871809552a3f1c9a77ab7b44c7	2026-12-08 19:49:14.727+05:30	2026-12-08 23:01:14.732+05:30	2026-12-08 20:04:46.591+05:30	2026-12-08 20:04:46.591+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	0e16a652-bbb1-44e2-b106-56bb29c5b354	2026-12-08 19:17:50.258+05:30
241	1	93e67befdfe5258c79142d94f804c05ad099159b2d073bf1908a9a24d1c14de6	2026-12-08 20:04:46.598+05:30	2026-12-08 23:04:46.598+05:30	2026-12-08 20:04:46.598+05:30	\N	2026-12-08 20:04:50.368+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	0e16a652-bbb1-44e2-b106-56bb29c5b354	2026-12-08 19:17:50.258+05:30
242	4	3048307a757d75292066aef2004abaee1e3f9bae4247c16adf22316829760ac6	2026-12-08 20:04:57.152+05:30	2026-12-08 23:04:57.152+05:30	2026-12-08 20:05:14.727+05:30	2026-12-08 20:05:14.727+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	985a5034-e416-46cf-8542-93ae43d37be4	2026-12-08 20:04:57.152+05:30
240	1	ef6a67c16d90d332d54f465693c561ed82967d30cbd1862eee8e3b96f2191da2	2026-12-08 19:51:07.817+05:30	2026-12-08 23:03:58.803+05:30	2026-12-08 20:03:58.803+05:30	\N	2026-12-08 20:05:16.12+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	54cdf011-40ad-4674-a459-75d334ae367b	2026-12-08 19:35:50.005+05:30
245	2	415b021dcead5bbb7222f3c30dc9190cb6b13e7e1c383da650ffcad7a6425129	2026-12-08 20:09:16.826+05:30	2026-12-08 23:09:16.826+05:30	2026-12-08 20:09:16.826+05:30	\N	\N	\N	::1	node	6e32efcd-e4c2-4317-a646-fbc41b167f21	2026-12-08 20:09:16.826+05:30
246	2	d4876bba1aae216f2d8044747c41d6f72d3ea03a4cfa5d3ac5b6ff5ea71fd6b4	2026-12-08 20:09:35.87+05:30	2026-12-08 23:09:35.87+05:30	2026-12-08 20:09:35.87+05:30	\N	\N	\N	::1	node	770e1bdb-1811-4a2c-b8f3-2000cc15c67d	2026-12-08 20:09:35.87+05:30
247	2	32059d63f6d8cc4f5c5432b5d056e28a7b11f3e2783b354c4c31296d2d7a8028	2026-12-08 20:09:42.021+05:30	2026-12-08 23:09:42.021+05:30	2026-12-08 20:09:42.021+05:30	\N	\N	\N	::1	node	808ecce7-f79d-4bf2-b570-ca29e2297ea1	2026-12-08 20:09:42.021+05:30
248	2	3046c57f74bb22443a48892c0e4d2d15704183294e067a053234b51768201529	2026-12-08 20:13:00.234+05:30	2026-12-08 23:13:00.234+05:30	2026-12-08 20:13:00.234+05:30	\N	\N	\N	::1	node	bc904d05-4f88-406b-ae69-bc79a37d9b0d	2026-12-08 20:13:00.234+05:30
244	4	f083e71c1ccb8b012f1288f27e8f0d1676abf14a4f0cf29790941981e40fb773	2026-12-08 20:05:17.983+05:30	2026-12-08 23:13:05.721+05:30	2026-12-08 20:13:05.721+05:30	\N	2026-12-08 20:13:07.955+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	f9d43f57-af51-4068-964f-934f86ef2dbc	2026-12-08 20:05:17.983+05:30
250	2	803dda6f7a79dfc587b6268f7b4a3d8057466f124e3dc4648deb25240e4b5a26	2026-12-08 20:13:31.068+05:30	2026-12-08 23:13:31.068+05:30	2026-12-08 20:13:31.068+05:30	\N	\N	\N	::1	node	625a35a7-7591-4522-9d89-f4648546f2fe	2026-12-08 20:13:31.068+05:30
251	2	713af10613b6b10b7edd3b47dea77921a5b7dbfc3ff73fde7b556ac29ed54009	2026-12-08 20:13:42.816+05:30	2026-12-08 23:13:42.816+05:30	2026-12-08 20:13:42.816+05:30	\N	\N	\N	::1	node	83f4451e-75e2-4ee6-a308-d1244536f174	2026-12-08 20:13:42.816+05:30
249	5	dc767aef9be0ceb54611237970f79d1061f777c31f9665cadd31f0da1842ad21	2026-12-08 20:13:10.816+05:30	2026-12-08 23:13:10.816+05:30	2026-12-08 20:13:10.816+05:30	\N	2026-12-08 20:14:25.793+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	311cc16a-8045-485f-beb5-b0935a1ba5b8	2026-12-08 20:13:10.816+05:30
253	1	e08fb48b8a2db66039c578ba68d65c32cb85889b51b0660882b04babee818917	2026-12-08 20:14:47.536+05:30	2026-12-08 23:14:47.536+05:30	2026-12-08 20:14:47.536+05:30	\N	\N	\N	::1	node	ed1a21ca-2278-4c34-b9fc-16f360085175	2026-12-08 20:14:47.536+05:30
254	1	55fa7226e4b41d0a80731d7d582f401c3b9cd7a881f78d06413b61106300d79c	2026-12-08 20:14:53.611+05:30	2026-12-08 23:14:53.611+05:30	2026-12-08 20:14:53.611+05:30	\N	\N	\N	::1	node	7e7f21fc-09e2-4b2a-987b-eac0c84c7fcd	2026-12-08 20:14:53.611+05:30
255	2	0b1354826e7f8789441761ba26785bce29469aba7962dd2757ff4e1c1632aeb1	2026-12-08 20:14:58.08+05:30	2026-12-08 23:14:58.08+05:30	2026-12-08 20:14:58.08+05:30	\N	\N	\N	::1	node	a45945f5-6507-44f4-9b29-7b6b43179ea2	2026-12-08 20:14:58.08+05:30
256	5	7196bcdbdedfec5652e8f977772566f90082dddf6ed4802a7d0e193d59b7b7db	2026-12-08 20:14:58.121+05:30	2026-12-08 23:14:58.121+05:30	2026-12-08 20:14:58.121+05:30	\N	\N	\N	::1	node	ca2560e0-7f56-4f5d-87da-eb0ca5781b48	2026-12-08 20:14:58.121+05:30
257	1	5716fe07410c72c467f96bfff4a7f5f261f7aca3e790633a09d0d319bfa533a8	2026-12-08 20:19:57.209+05:30	2026-12-08 23:19:57.209+05:30	2026-12-08 20:19:57.209+05:30	\N	\N	\N	::1	node	6fc90c8f-7f0d-4a71-b2a8-a6758d0b37c5	2026-12-08 20:19:57.209+05:30
243	4	4715255ee4cb1c9e6cd9340f63e416596ba3ad4e3c4b47f8eb8743fb6370a309	2026-12-08 20:05:14.739+05:30	2026-12-08 23:20:10.099+05:30	2026-12-08 20:21:56.609+05:30	2026-12-08 20:21:56.609+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	985a5034-e416-46cf-8542-93ae43d37be4	2026-12-08 20:04:57.152+05:30
252	4	25e9b3068747a064f13715ed0b75783075bc6f0266eb25a09462d183c09cc702	2026-12-08 20:14:28.644+05:30	2026-12-08 23:27:00.341+05:30	2026-12-08 20:27:00.341+05:30	\N	2026-12-08 20:28:46.121+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	3d8b3301-59c5-47c3-ac07-982ab8886e32	2026-12-08 20:14:28.644+05:30
260	2	e6d71a1c841d3d8d14e8a2635c9948522579f9bea348441f0a6a639bca3cfbcd	2026-12-08 20:32:42.04+05:30	2026-12-08 23:32:42.04+05:30	2026-12-08 20:32:42.04+05:30	\N	\N	\N	::1	node	d033b2fa-bde1-47c3-9d69-132c070332e9	2026-12-08 20:32:42.04+05:30
258	4	2f7586eea8c152b4ef914641aa1589d1293cd12c80f72e4d447b2befa6743a8c	2026-12-08 20:21:56.618+05:30	2026-12-08 23:27:57.586+05:30	2026-12-08 20:27:57.586+05:30	\N	2026-12-08 20:32:45.837+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	985a5034-e416-46cf-8542-93ae43d37be4	2026-12-08 20:04:57.152+05:30
259	1	34a5bf37040020d0566fd9f0aaf9f9e3b216f89449af1e8d2b2dcd5ca554398c	2026-12-08 20:28:49.364+05:30	2026-12-08 23:40:49.798+05:30	2026-12-08 20:46:40.163+05:30	2026-12-08 20:46:40.163+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	663fe9fc-6061-4088-940c-d5281f7b4801	2026-12-08 20:28:49.364+05:30
261	2	876808bd9cfc6115d21ec4a2342f3101004e4d4ff8cbb850f54f017085e0ee7d	2026-12-08 20:32:52.258+05:30	2026-12-08 23:44:17.737+05:30	2026-12-08 20:53:41.777+05:30	2026-12-08 20:53:41.777+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	9499aabe-31b2-40b3-be0d-fbc0223b5673	2026-12-08 20:32:52.258+05:30
262	1	622a33a119767e03726c38363c468962bfac83addd07518f53adcb11e09e7c2d	2026-12-08 20:46:40.172+05:30	2026-12-08 23:58:40.786+05:30	2026-12-08 21:02:46.057+05:30	2026-12-08 21:02:46.057+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	663fe9fc-6061-4088-940c-d5281f7b4801	2026-12-08 20:28:49.364+05:30
263	2	08fa5ac22b1af8d4e20242a9483a2b28cb3c6da7eaee9ad9d43e96f01d8b80d1	2026-12-08 20:53:41.785+05:30	2026-12-08 23:53:41.785+05:30	2026-12-08 21:14:53.525+05:30	2026-12-08 21:14:53.525+05:30	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	9499aabe-31b2-40b3-be0d-fbc0223b5673	2026-12-08 20:32:52.258+05:30
264	1	d350b0a9fce697ce4326e45fca5860e87dd4df235c6374abb3501f6077bb894b	2026-12-08 21:02:46.102+05:30	2026-12-09 00:02:46.102+05:30	2026-12-08 21:02:46.102+05:30	\N	2026-12-08 21:04:08.685+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	663fe9fc-6061-4088-940c-d5281f7b4801	2026-12-08 20:28:49.364+05:30
265	4	7cf0f503934bcb08f428c1c733711db8b766f544c79c908db6042c49efe2afc6	2026-12-08 21:04:11.221+05:30	2026-12-09 00:04:11.221+05:30	2026-12-08 21:04:11.221+05:30	\N	2026-12-08 21:04:30.378+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	196fb58e-50ba-4237-9cbe-64431008dff2	2026-12-08 21:04:11.221+05:30
266	5	808b36a253b3ffcd69516ff5022e129de2d3ce4304fc8b7f883678f56d99d2f6	2026-12-08 21:04:32.3+05:30	2026-12-09 00:04:32.3+05:30	2026-12-08 21:04:32.3+05:30	\N	2026-12-08 21:04:33.971+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a5f2e36b-e875-431d-bf52-3a36a7c3e181	2026-12-08 21:04:32.3+05:30
267	2	c11b0f3734d3d5bce0a4309d2baeb1edb9e52dfb270d83940d301cbb4260cc89	2026-12-08 21:04:35.911+05:30	2026-12-09 00:04:35.911+05:30	2026-12-08 21:04:35.911+05:30	\N	2026-12-08 21:04:38.748+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	adedf04c-64cc-4685-b587-99117928bd8b	2026-12-08 21:04:35.911+05:30
268	4	a46acf45142511c1c7ce2b3f3926084b6945bb6e760576bdcbed95b1eeadf1a3	2026-12-08 21:04:40.303+05:30	2026-12-09 00:04:40.303+05:30	2026-12-08 21:04:40.303+05:30	\N	2026-12-08 21:04:45.293+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	0649db1c-cf38-4f6f-9310-8d1d0aa7ca2a	2026-12-08 21:04:40.303+05:30
269	5	7723619aeba1ea1194d8c11ba7e0e05a41a5cd22c2f4b3c396cf9c42e3fed8e8	2026-12-08 21:04:47.504+05:30	2026-12-09 00:04:47.504+05:30	2026-12-08 21:04:47.504+05:30	\N	2026-12-08 21:07:43.91+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	4dab237e-b502-4a13-87b4-59aa563f9bb1	2026-12-08 21:04:47.504+05:30
270	1	ba9db7ae46ba5b497c853fe2362f46ecdd0c533b7240ef96dac85b09f445448d	2026-12-08 21:07:45.341+05:30	2026-12-09 00:13:45.809+05:30	2026-12-08 21:13:45.809+05:30	\N	2026-12-08 21:17:42.516+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	f88d6b7b-5253-43c3-b9d2-95380191f0fe	2026-12-08 21:07:45.341+05:30
272	2	d5ff7ddb73e43a7a3ddad3a267aa86f873bd90de58dd0baa2879cb3ffd50e76a	2026-12-08 21:17:44.53+05:30	2026-12-09 00:17:44.53+05:30	2026-12-08 21:17:44.53+05:30	\N	2026-12-08 21:17:46.457+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	7d7f02f2-694b-4d7d-98d9-24452d937879	2026-12-08 21:17:44.53+05:30
273	5	b1e664fdce2119939d3ec5ea9b4dd08d38cb5397493afbaec542006fd12161e1	2026-12-08 21:17:50.362+05:30	2026-12-09 00:17:50.362+05:30	2026-12-08 21:17:50.362+05:30	\N	2026-12-08 21:18:00.901+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	cfd699af-19bb-43bd-930b-ec3e3bbec156	2026-12-08 21:17:50.362+05:30
274	1	f054575bed8ef0d6ceb254b342737b2c5cc1849a9d4750231a828f4288794949	2026-12-08 21:18:03.938+05:30	2026-12-09 00:18:03.938+05:30	2026-12-08 21:18:03.938+05:30	\N	2026-12-08 21:18:50.486+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	d8b5c8ff-72e1-490b-aa7b-0287e5df627b	2026-12-08 21:18:03.938+05:30
271	2	2a2286753c21465ca00e6db51a4a030538aa60c49f3c91efef9a0ad138f6500e	2026-12-08 21:14:53.564+05:30	2026-12-09 00:14:53.564+05:30	2026-12-08 21:14:53.564+05:30	\N	2026-12-08 21:19:42.883+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	9499aabe-31b2-40b3-be0d-fbc0223b5673	2026-12-08 20:32:52.258+05:30
275	5	9fd8060ee36ef057376aedc328ec8754c7f79195ea961eda310aa9184e519e87	2026-12-08 21:18:52.182+05:30	2026-12-09 00:18:52.182+05:30	2026-12-08 21:18:52.182+05:30	\N	2026-12-08 21:19:47.678+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	fd8f577c-1a00-4437-8116-644ef06d8a9e	2026-12-08 21:18:52.182+05:30
277	5	ef01f3aadbaf8e092cbd0a7ac1666239117b4392c1d7cf197e5756e5ea189dbe	2026-12-08 21:19:50.908+05:30	2026-12-09 00:19:50.908+05:30	2026-12-08 21:19:50.908+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.35363.2 Chrome/156.0.8078.129 Safari/537.36 MSIX	7fafb4d5-8606-4520-b33c-1897bd857780	2026-12-08 21:19:50.908+05:30
276	4	e207afab974d6a1a5e03673b2c84d1c129302753b301b0b0d968050450a33427	2026-12-08 21:19:49.244+05:30	2026-12-09 00:19:49.244+05:30	2026-12-08 21:19:49.244+05:30	\N	2026-12-08 21:22:22.917+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	a78ce29b-47de-42b5-8a1f-08ce41c1ca5f	2026-12-08 21:19:49.244+05:30
278	5	1e86e64b3cf6dd3493a029e628abf6938b28a27a1de90b2476285525e5d9fe33	2026-12-08 21:22:25.341+05:30	2026-12-09 00:22:25.341+05:30	2026-12-08 21:22:25.341+05:30	\N	2026-12-08 21:22:59.791+05:30	logout	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	b4c9bdca-a495-4206-bb03-5730430946da	2026-12-08 21:22:25.341+05:30
279	1	3b9001b480c2f5f8ea2621da340e07e2fcea0fcb69bc52ee5c509426f60b08d8	2026-12-08 21:23:31.029+05:30	2026-12-09 00:23:31.029+05:30	2026-12-08 21:23:31.029+05:30	\N	\N	\N	::1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	394fa8e2-9462-4c84-a229-998452b8aeb1	2026-12-08 21:23:31.029+05:30
\.


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.shifts (id, name, "startTime", "endTime", "lateMinutes", "halfDayMinutes", "altStartTime", "altEndTime", "isActive", "createdAt", "createdById", "updatedAt") FROM stdin;
6	India Office Shift	09:30:00	19:00:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-22 23:52:48.214+05:30
7	Nepal Office Shift	09:45:00	19:15:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-22 23:52:48.214+05:30
10	Dubai operations shift	10:00:00	19:00:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-24 19:41:40.329+05:30
9	Abudhabi Office Shift	08:00:00	17:30:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-24 19:41:48.941+05:30
11	Dubai Office shift	08:00:00	17:30:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-24 19:41:51.203+05:30
8	Abudhabi Operation Shift	09:00:00	18:00:00	5	60	\N	\N	t	2026-11-22 23:52:48.214+05:30	\N	2026-11-24 19:47:11.464+05:30
\.


--
-- Data for Name: sites; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.sites (id, name, "isActive") FROM stdin;
2	Dubai Head Office	t
3	Abudhabi	t
4	Nepal	t
5	India	t
\.


--
-- Data for Name: stored_files; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.stored_files (id, "originalName", "legacyFolderPath", "storageKey", "mimeType", "sizeBytes", sha256, "fileTypeId", "createdById", "createdAt", "isActive") FROM stdin;
2	dummy.pdf	\N	df9fb8cd-a0b7-4659-a187-0f27599fdd4d	application/pdf	142786	38c9792d725c45dd431699e6a3b0f0f8e17c63c9ac7331387ee30dcc6e42a511	\N	8	2026-11-24 08:26:07.322+05:30	t
3	dummy.pdf	\N	9924cf41-18fa-4fd6-9abe-e8540d0f7453	application/pdf	142786	38c9792d725c45dd431699e6a3b0f0f8e17c63c9ac7331387ee30dcc6e42a511	\N	8	2026-11-24 08:35:15.626+05:30	t
4	c7c598f6-505d-41e5-ac4f-b4031016cc9b.jpg	\N	18b0707d-edac-4483-9d3c-cd8f546aeaff	image/jpeg	1612220	22b219172d1456d09051024bd241b1a44825bd16d246f7cd84a2b23bb558d6ad	\N	1	2026-11-24 10:19:21.725+05:30	t
36	cert.pdf	\N	38b45061-e17b-496f-b181-aad7a0ca43d9	application/pdf	13	d663640088750cf16276d623c2588d7233f2b84b45f4b2e20832f47b16aa5618	\N	8	2026-11-25 07:08:45.934+05:30	f
37	certificate.pdf	\N	44421069-0009-4a51-9480-e331e88ff27e	application/pdf	17	4dbd1cd8b2ae5514a1a531dd875d11f623724b94e0bdb76d13583fbd1fa7b48f	\N	8	2026-11-25 07:09:10.322+05:30	t
\.


--
-- Data for Name: system_configurations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.system_configurations (id, name, value, "valueDate", "valueKind", description) FROM stdin;
26	Default Country	AE	\N	string	Default country for new employees/organizations
30	Default Time Format	24	\N	string	Default time display format: 12 or 24
32	Number Format	1,234.56	\N	string	Default number formatting example
33	Max Failed Login Attempts	5	\N	number	Failed logins before an account is locked
34	Account Lockout Minutes	30	\N	number	How long a locked account stays locked
35	Session Timeout Minutes	180	\N	number	Idle minutes before a login session expires
38	Trade Licence Number	\N	\N	string	Trade or business licence number
39	Trade Licence Issuing Authority	\N	\N	string	Authority that issued the licence
40	Trade Licence Expiry Date	\N	\N	date	System Admin is reminded before this date
41	Company Registration Number	\N	\N	string	Company registration or incorporation number
42	Tax Registration Number	\N	\N	string	Tax, VAT or GST registration number
43	Company Address	\N	\N	string	Registered office address
44	Company Phone	\N	\N	string	Main company phone number
45	Company Email	\N	\N	string	Main company email address
46	Company Website	\N	\N	string	Company website
36	Company Name	Emove	\N	string	The name the company trades under
37	Legal Name	Emove UAE	\N	string	Registered legal name, if different
\.


--
-- Data for Name: user_activities; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_activities (id, "userId", "lastLoginAt", "lastIpUsed", "passwordChangedAt", "isPasswordReset", "failedLoginAttempts", "isLocked", "failedLoginAttemptAt", "lockedUntil") FROM stdin;
6	3	2026-11-23 19:14:59.699+05:30	::1	2026-11-23 19:01:21.812+05:30	f	0	f	\N	\N
23	6	2026-11-24 13:10:07.413+05:30	::1	2026-11-24 13:10:20.421+05:30	f	0	f	\N	\N
36	7	2026-12-07 16:26:55.764+05:30	::1	2026-12-07 16:27:38.848+05:30	f	0	f	\N	\N
1	2	2026-12-08 21:17:44.518+05:30	::1	2026-11-24 10:15:58.34+05:30	f	0	f	\N	\N
11	4	2026-12-08 21:19:49.232+05:30	::1	2026-11-24 19:55:01.737+05:30	f	0	f	\N	\N
14	5	2026-12-08 21:22:25.326+05:30	::1	2026-11-24 09:34:26.707+05:30	f	0	f	\N	\N
2	1	2026-12-08 21:23:31.018+05:30	::1	2026-11-23 18:17:50.13+05:30	f	0	f	\N	\N
\.


--
-- Data for Name: user_branches; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_branches ("userId", "branchId") FROM stdin;
5	19
\.


--
-- Data for Name: user_types; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_types (id, name, "isActive", "displayOrder") FROM stdin;
1	Executive	t	1
2	Manager	t	2
3	SystemAdmin	t	3
4	HRAdmin	t	4
5	PRO	t	5
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, "profileId", "userTypeId", username, "passwordHash", "mustChangePassword", "isActive", "createdAt", "updatedAt", "allBranches", "devQuickLogin") FROM stdin;
3	6	1	ea-352	$2b$12$ccKALwyGq.pvcyXGml0Sm.7Y4VCvQhC0iHC2fvOz2Cs.OYna1V9J6	f	t	2026-11-22 18:37:04.16+05:30	2026-11-23 19:01:21.815+05:30	t	f
6	12	4	ea-318	$2b$12$E8OLI7VFzniGXvgW.u4xh.Km1xI1MNMJJpBpl5ZV/5qJyXfX3gnau	f	t	2026-11-24 13:09:33.554+05:30	2026-11-24 13:10:20.435+05:30	t	f
1	1	3	admin	$2b$12$o8Qr5dbqbtTg7OO46DeT4.RH5nbG11tMN2I6MZTFWEbjyrq2svuyK	f	t	2026-11-22 18:21:53.75+05:30	2026-11-30 18:55:11.294+05:30	t	t
2	2	4	ea-315	$2b$12$Ec42X8Eh.ngSgwmxOpaTXOuhxMU6kJtyKY9tTXum4fQKddheLLsqC	f	t	2026-11-22 18:32:49.305+05:30	2026-11-30 18:55:29.651+05:30	t	t
5	10	2	ea-316	$2b$12$apPabWi0rF6.9BR2aBgz4.RLwpdWrPbWmsBVge2Ca55VqibRqzYRK	f	t	2026-11-24 09:02:40.005+05:30	2026-11-30 18:55:32.778+05:30	f	t
4	8	1	ed-681	$2b$12$VQraB9Hg4aiILhmHWEep0OocA2BDY2pimzVP04HUrC1m7c9r9aA0K	f	t	2026-11-22 18:41:30.821+05:30	2026-11-30 18:55:35.732+05:30	t	t
7	3	5	ea-320	$2b$12$WcKZDuUwpRA7DIWHeGbQleLwjKOnknO2Z.q11LRcWPRaHFHpVFY8u	f	t	2026-12-07 16:26:18.387+05:30	2026-12-07 16:27:39.181+05:30	t	f
\.


--
-- Data for Name: weekly_off_templates; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.weekly_off_templates (id, name, days, note, "isActive", "createdAt", "updatedAt", rules) FROM stdin;
1	Friday, Saturday	{5,6}	\N	t	2026-11-22 23:51:39.636+05:30	2026-11-22 23:51:39.636+05:30	[]
2	Saturday, Sunday	{6,0}	\N	t	2026-11-22 23:51:39.636+05:30	2026-11-22 23:51:39.636+05:30	[]
3	Sunday only	{0}	\N	t	2026-11-22 23:51:39.636+05:30	2026-11-22 23:51:39.636+05:30	[]
\.


--
-- Data for Name: work_schedules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.work_schedules (id, code, name, "scheduleType", "startTime", "endTime", "earliestStartTime", "latestStartTime", "requiredDailyMinutes", "breakMinutes", "breakAfterMinutes", "isActive", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Name: attendance_group_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_group_assignments_id_seq', 1, true);


--
-- Name: attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_id_seq', 98, true);


--
-- Name: attendance_import_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_import_logs_id_seq', 1, true);


--
-- Name: attendance_policies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_policies_id_seq', 4, true);


--
-- Name: attendance_policy_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_policy_assignments_id_seq', 7, true);


--
-- Name: attendance_processing_runs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_processing_runs_id_seq', 1, true);


--
-- Name: attendance_punches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_punches_id_seq', 1, true);


--
-- Name: attendance_regularizations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_regularizations_id_seq', 1, false);


--
-- Name: attendance_status_mappings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_status_mappings_id_seq', 10, true);


--
-- Name: audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.audit_logs_id_seq', 1081, true);


--
-- Name: branches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.branches_id_seq', 26, true);


--
-- Name: countries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.countries_id_seq', 3, true);


--
-- Name: custom_field_definitions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.custom_field_definitions_id_seq', 1, false);


--
-- Name: custom_field_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.custom_field_values_id_seq', 1, false);


--
-- Name: dependants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.dependants_id_seq', 8, true);


--
-- Name: document_files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.document_files_id_seq', 1, false);


--
-- Name: document_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.document_types_id_seq', 12, true);


--
-- Name: documents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.documents_id_seq', 3, true);


--
-- Name: employee_highlights_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_highlights_id_seq', 160, true);


--
-- Name: employee_holiday_calendars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_holiday_calendars_id_seq', 1, false);


--
-- Name: employee_profile_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_profile_sections_id_seq', 120, true);


--
-- Name: employee_roster_patterns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_roster_patterns_id_seq', 1, false);


--
-- Name: employee_weekly_offs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_weekly_offs_id_seq', 8, true);


--
-- Name: employee_work_schedules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employee_work_schedules_id_seq', 1, false);


--
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.employees_id_seq', 10, true);


--
-- Name: expiry_alert_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.expiry_alert_logs_id_seq', 1, false);


--
-- Name: form_entities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.form_entities_id_seq', 1, false);


--
-- Name: form_fields_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.form_fields_id_seq', 1, false);


--
-- Name: holiday_calendars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.holiday_calendars_id_seq', 4, true);


--
-- Name: holidays_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.holidays_id_seq', 24, true);


--
-- Name: languages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.languages_id_seq', 21, true);


--
-- Name: leave_allocations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_allocations_id_seq', 2, true);


--
-- Name: leave_applications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_applications_id_seq', 172, true);


--
-- Name: leave_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_attachments_id_seq', 35, true);


--
-- Name: leave_credits_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_credits_id_seq', 345, true);


--
-- Name: leave_entitlement_runs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_entitlement_runs_id_seq', 276, true);


--
-- Name: leave_policies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_policies_id_seq', 1, true);


--
-- Name: leave_policy_rules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_policy_rules_id_seq', 70, true);


--
-- Name: leave_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_transactions_id_seq', 305, true);


--
-- Name: leave_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.leave_types_id_seq', 191, true);


--
-- Name: menu_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_items_id_seq', 552, true);


--
-- Name: menu_user_overrides_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_user_overrides_id_seq', 1, false);


--
-- Name: menu_user_type_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_user_type_permissions_id_seq', 68, true);


--
-- Name: messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.messages_id_seq', 30, true);


--
-- Name: module_configurations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.module_configurations_id_seq', 10, true);


--
-- Name: mood_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.mood_logs_id_seq', 1, true);


--
-- Name: one_time_login_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.one_time_login_tokens_id_seq', 1, false);


--
-- Name: overtime_configurations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.overtime_configurations_id_seq', 4, true);


--
-- Name: parameter_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.parameter_types_id_seq', 43, true);


--
-- Name: parameters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.parameters_id_seq', 2155, true);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.password_reset_tokens_id_seq', 1, false);


--
-- Name: profile_field_rules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.profile_field_rules_id_seq', 1, true);


--
-- Name: profiles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.profiles_id_seq', 20, true);


--
-- Name: ramadan_periods_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.ramadan_periods_id_seq', 1, false);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- Name: roster_entries_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roster_entries_id_seq', 1, false);


--
-- Name: roster_pattern_days_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roster_pattern_days_id_seq', 1, false);


--
-- Name: roster_patterns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roster_patterns_id_seq', 1, false);


--
-- Name: salary_templates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.salary_templates_id_seq', 1, false);


--
-- Name: sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sessions_id_seq', 279, true);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shifts_id_seq', 11, true);


--
-- Name: sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sites_id_seq', 5, true);


--
-- Name: stored_files_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.stored_files_id_seq', 37, true);


--
-- Name: system_configurations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.system_configurations_id_seq', 46, true);


--
-- Name: user_activities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_activities_id_seq', 90, true);


--
-- Name: user_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_types_id_seq', 5, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- Name: weekly_off_templates_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.weekly_off_templates_id_seq', 3, true);


--
-- Name: work_schedules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.work_schedules_id_seq', 1, false);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: application_branding application_branding_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_branding
    ADD CONSTRAINT application_branding_pkey PRIMARY KEY (id);


--
-- Name: attendance_group_assignments attendance_group_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_group_assignments
    ADD CONSTRAINT attendance_group_assignments_pkey PRIMARY KEY (id);


--
-- Name: attendance_import_logs attendance_import_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_import_logs
    ADD CONSTRAINT attendance_import_logs_pkey PRIMARY KEY (id);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (id);


--
-- Name: attendance_policies attendance_policies_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policies
    ADD CONSTRAINT attendance_policies_pkey PRIMARY KEY (id);


--
-- Name: attendance_policy_assignments attendance_policy_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policy_assignments
    ADD CONSTRAINT attendance_policy_assignments_pkey PRIMARY KEY (id);


--
-- Name: attendance_processing_runs attendance_processing_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_processing_runs
    ADD CONSTRAINT attendance_processing_runs_pkey PRIMARY KEY (id);


--
-- Name: attendance_punches attendance_punches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_punches
    ADD CONSTRAINT attendance_punches_pkey PRIMARY KEY (id);


--
-- Name: attendance_regularizations attendance_regularizations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_regularizations
    ADD CONSTRAINT attendance_regularizations_pkey PRIMARY KEY (id);


--
-- Name: attendance_settings attendance_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_settings
    ADD CONSTRAINT attendance_settings_pkey PRIMARY KEY (id);


--
-- Name: attendance_status_mappings attendance_status_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_status_mappings
    ADD CONSTRAINT attendance_status_mappings_pkey PRIMARY KEY (id);


--
-- Name: attendance_statuses attendance_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_statuses
    ADD CONSTRAINT attendance_statuses_pkey PRIMARY KEY (code);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: branches branches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.branches
    ADD CONSTRAINT branches_pkey PRIMARY KEY (id);


--
-- Name: countries countries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.countries
    ADD CONSTRAINT countries_pkey PRIMARY KEY (id);


--
-- Name: custom_field_definitions custom_field_definitions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_definitions
    ADD CONSTRAINT custom_field_definitions_pkey PRIMARY KEY (id);


--
-- Name: custom_field_values custom_field_values_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_values
    ADD CONSTRAINT custom_field_values_pkey PRIMARY KEY (id);


--
-- Name: dependants dependants_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependants
    ADD CONSTRAINT dependants_pkey PRIMARY KEY (id);


--
-- Name: document_files document_files_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_files
    ADD CONSTRAINT document_files_pkey PRIMARY KEY (id);


--
-- Name: document_types document_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_types
    ADD CONSTRAINT document_types_pkey PRIMARY KEY (id);


--
-- Name: documents documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_pkey PRIMARY KEY (id);


--
-- Name: employee_code_sequences employee_code_sequences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_code_sequences
    ADD CONSTRAINT employee_code_sequences_pkey PRIMARY KEY ("parameterId");


--
-- Name: employee_highlights employee_highlights_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_highlights
    ADD CONSTRAINT employee_highlights_pkey PRIMARY KEY (id);


--
-- Name: employee_holiday_calendars employee_holiday_calendars_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_holiday_calendars
    ADD CONSTRAINT employee_holiday_calendars_pkey PRIMARY KEY (id);


--
-- Name: employee_profile_sections employee_profile_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_profile_sections
    ADD CONSTRAINT employee_profile_sections_pkey PRIMARY KEY (id);


--
-- Name: employee_roster_patterns employee_roster_patterns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_roster_patterns
    ADD CONSTRAINT employee_roster_patterns_pkey PRIMARY KEY (id);


--
-- Name: employee_weekly_offs employee_weekly_offs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_weekly_offs
    ADD CONSTRAINT employee_weekly_offs_pkey PRIMARY KEY (id);


--
-- Name: employee_work_schedules employee_work_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_work_schedules
    ADD CONSTRAINT employee_work_schedules_pkey PRIMARY KEY (id);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: expiry_alert_logs expiry_alert_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expiry_alert_logs
    ADD CONSTRAINT expiry_alert_logs_pkey PRIMARY KEY (id);


--
-- Name: form_entities form_entities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_entities
    ADD CONSTRAINT form_entities_pkey PRIMARY KEY (id);


--
-- Name: form_fields form_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_fields
    ADD CONSTRAINT form_fields_pkey PRIMARY KEY (id);


--
-- Name: holiday_calendars holiday_calendars_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holiday_calendars
    ADD CONSTRAINT holiday_calendars_pkey PRIMARY KEY (id);


--
-- Name: holidays holidays_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays
    ADD CONSTRAINT holidays_pkey PRIMARY KEY (id);


--
-- Name: languages languages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.languages
    ADD CONSTRAINT languages_pkey PRIMARY KEY (id);


--
-- Name: leave_allocations leave_allocations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_allocations
    ADD CONSTRAINT leave_allocations_pkey PRIMARY KEY (id);


--
-- Name: leave_applications leave_applications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_applications
    ADD CONSTRAINT leave_applications_pkey PRIMARY KEY (id);


--
-- Name: leave_attachments leave_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_attachments
    ADD CONSTRAINT leave_attachments_pkey PRIMARY KEY (id);


--
-- Name: leave_credits leave_credits_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_credits
    ADD CONSTRAINT leave_credits_pkey PRIMARY KEY (id);


--
-- Name: leave_entitlement_runs leave_entitlement_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_entitlement_runs
    ADD CONSTRAINT leave_entitlement_runs_pkey PRIMARY KEY (id);


--
-- Name: leave_policies leave_policies_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policies
    ADD CONSTRAINT leave_policies_pkey PRIMARY KEY (id);


--
-- Name: leave_policy_rules leave_policy_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policy_rules
    ADD CONSTRAINT leave_policy_rules_pkey PRIMARY KEY (id);


--
-- Name: leave_settings leave_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_settings
    ADD CONSTRAINT leave_settings_pkey PRIMARY KEY (id);


--
-- Name: leave_transactions leave_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_transactions
    ADD CONSTRAINT leave_transactions_pkey PRIMARY KEY (id);


--
-- Name: leave_types leave_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_types
    ADD CONSTRAINT leave_types_pkey PRIMARY KEY (id);


--
-- Name: menu_items menu_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT menu_items_pkey PRIMARY KEY (id);


--
-- Name: menu_user_overrides menu_user_overrides_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_overrides
    ADD CONSTRAINT menu_user_overrides_pkey PRIMARY KEY (id);


--
-- Name: menu_user_type_permissions menu_user_type_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_type_permissions
    ADD CONSTRAINT menu_user_type_permissions_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: module_configurations module_configurations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_configurations
    ADD CONSTRAINT module_configurations_pkey PRIMARY KEY (id);


--
-- Name: mood_logs mood_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mood_logs
    ADD CONSTRAINT mood_logs_pkey PRIMARY KEY (id);


--
-- Name: one_time_login_tokens one_time_login_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.one_time_login_tokens
    ADD CONSTRAINT one_time_login_tokens_pkey PRIMARY KEY (id);


--
-- Name: overtime_configurations overtime_configurations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.overtime_configurations
    ADD CONSTRAINT overtime_configurations_pkey PRIMARY KEY (id);


--
-- Name: parameter_types parameter_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_types
    ADD CONSTRAINT parameter_types_pkey PRIMARY KEY (id);


--
-- Name: parameters parameters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameters
    ADD CONSTRAINT parameters_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id);


--
-- Name: profile_field_rules profile_field_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profile_field_rules
    ADD CONSTRAINT profile_field_rules_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: ramadan_periods ramadan_periods_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ramadan_periods
    ADD CONSTRAINT ramadan_periods_pkey PRIMARY KEY (id);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: roster_entries roster_entries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_entries
    ADD CONSTRAINT roster_entries_pkey PRIMARY KEY (id);


--
-- Name: roster_pattern_days roster_pattern_days_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_pattern_days
    ADD CONSTRAINT roster_pattern_days_pkey PRIMARY KEY (id);


--
-- Name: roster_patterns roster_patterns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_patterns
    ADD CONSTRAINT roster_patterns_pkey PRIMARY KEY (id);


--
-- Name: salary_templates salary_templates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.salary_templates
    ADD CONSTRAINT salary_templates_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY (id);


--
-- Name: sites sites_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_pkey PRIMARY KEY (id);


--
-- Name: stored_files stored_files_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_files
    ADD CONSTRAINT stored_files_pkey PRIMARY KEY (id);


--
-- Name: system_configurations system_configurations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_configurations
    ADD CONSTRAINT system_configurations_pkey PRIMARY KEY (id);


--
-- Name: user_activities user_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_pkey PRIMARY KEY (id);


--
-- Name: user_branches user_branches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_branches
    ADD CONSTRAINT user_branches_pkey PRIMARY KEY ("userId", "branchId");


--
-- Name: user_types user_types_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_types
    ADD CONSTRAINT user_types_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: weekly_off_templates weekly_off_templates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_off_templates
    ADD CONSTRAINT weekly_off_templates_pkey PRIMARY KEY (id);


--
-- Name: work_schedules work_schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.work_schedules
    ADD CONSTRAINT work_schedules_pkey PRIMARY KEY (id);


--
-- Name: attendance_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attendance_date_idx ON public.attendance USING btree (date);


--
-- Name: attendance_employeeId_date_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "attendance_employeeId_date_key" ON public.attendance USING btree ("employeeId", date);


--
-- Name: attendance_group_assignments_branchId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_group_assignments_branchId_idx" ON public.attendance_group_assignments USING btree ("branchId");


--
-- Name: attendance_group_assignments_kind_scope_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attendance_group_assignments_kind_scope_idx ON public.attendance_group_assignments USING btree (kind, scope);


--
-- Name: attendance_group_assignments_siteId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_group_assignments_siteId_idx" ON public.attendance_group_assignments USING btree ("siteId");


--
-- Name: attendance_policies_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX attendance_policies_code_key ON public.attendance_policies USING btree (code);


--
-- Name: attendance_policy_assignments_branchId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_policy_assignments_branchId_idx" ON public.attendance_policy_assignments USING btree ("branchId");


--
-- Name: attendance_policy_assignments_employeeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_policy_assignments_employeeId_idx" ON public.attendance_policy_assignments USING btree ("employeeId");


--
-- Name: attendance_policy_assignments_scope_countryCode_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_policy_assignments_scope_countryCode_idx" ON public.attendance_policy_assignments USING btree (scope, "countryCode");


--
-- Name: attendance_punches_attendanceId_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_punches_attendanceId_at_idx" ON public.attendance_punches USING btree ("attendanceId", at);


--
-- Name: attendance_regularizations_employeeId_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "attendance_regularizations_employeeId_date_idx" ON public.attendance_regularizations USING btree ("employeeId", date);


--
-- Name: attendance_regularizations_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX attendance_regularizations_status_idx ON public.attendance_regularizations USING btree (status);


--
-- Name: attendance_status_mappings_countryCode_legacyId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "attendance_status_mappings_countryCode_legacyId_key" ON public.attendance_status_mappings USING btree ("countryCode", "legacyId");


--
-- Name: audit_logs_actorProfileId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "audit_logs_actorProfileId_idx" ON public.audit_logs USING btree ("actorProfileId");


--
-- Name: audit_logs_createdAt_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "audit_logs_createdAt_idx" ON public.audit_logs USING btree ("createdAt");


--
-- Name: audit_logs_entityType_entityId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "audit_logs_entityType_entityId_idx" ON public.audit_logs USING btree ("entityType", "entityId");


--
-- Name: branches_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX branches_code_key ON public.branches USING btree (code);


--
-- Name: branches_countryCode_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "branches_countryCode_idx" ON public.branches USING btree ("countryCode");


--
-- Name: branches_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX branches_name_key ON public.branches USING btree (name);


--
-- Name: countries_isoCode_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "countries_isoCode_key" ON public.countries USING btree ("isoCode");


--
-- Name: custom_field_definitions_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX custom_field_definitions_code_key ON public.custom_field_definitions USING btree (code);


--
-- Name: custom_field_definitions_tabKey_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "custom_field_definitions_tabKey_idx" ON public.custom_field_definitions USING btree ("tabKey");


--
-- Name: custom_field_values_employeeId_definitionId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "custom_field_values_employeeId_definitionId_key" ON public.custom_field_values USING btree ("employeeId", "definitionId");


--
-- Name: dependants_dependantProfileId_employeeProfileId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "dependants_dependantProfileId_employeeProfileId_key" ON public.dependants USING btree ("dependantProfileId", "employeeProfileId");


--
-- Name: document_files_documentId_fileId_fieldId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "document_files_documentId_fileId_fieldId_key" ON public.document_files USING btree ("documentId", "fileId", "fieldId");


--
-- Name: document_files_fileId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "document_files_fileId_idx" ON public.document_files USING btree ("fileId");


--
-- Name: document_types_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX document_types_name_key ON public.document_types USING btree (name);


--
-- Name: documents_documentTypeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "documents_documentTypeId_idx" ON public.documents USING btree ("documentTypeId");


--
-- Name: documents_expiryDate_isActive_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "documents_expiryDate_isActive_idx" ON public.documents USING btree ("expiryDate", "isActive");


--
-- Name: documents_identityNoHash_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "documents_identityNoHash_idx" ON public.documents USING btree ("identityNoHash");


--
-- Name: documents_profileId_isActive_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "documents_profileId_isActive_idx" ON public.documents USING btree ("profileId", "isActive");


--
-- Name: employee_highlights_employeeId_kind_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_highlights_employeeId_kind_idx" ON public.employee_highlights USING btree ("employeeId", kind);


--
-- Name: employee_holiday_calendars_employeeId_effectiveFrom_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_holiday_calendars_employeeId_effectiveFrom_idx" ON public.employee_holiday_calendars USING btree ("employeeId", "effectiveFrom");


--
-- Name: employee_profile_sections_employeeId_sectionKey_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "employee_profile_sections_employeeId_sectionKey_key" ON public.employee_profile_sections USING btree ("employeeId", "sectionKey");


--
-- Name: employee_roster_patterns_employeeId_effectiveFrom_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_roster_patterns_employeeId_effectiveFrom_idx" ON public.employee_roster_patterns USING btree ("employeeId", "effectiveFrom");


--
-- Name: employee_weekly_offs_employeeId_effectiveFrom_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_weekly_offs_employeeId_effectiveFrom_idx" ON public.employee_weekly_offs USING btree ("employeeId", "effectiveFrom");


--
-- Name: employee_weekly_offs_templateId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_weekly_offs_templateId_idx" ON public.employee_weekly_offs USING btree ("templateId");


--
-- Name: employee_work_schedules_employeeId_effectiveFrom_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employee_work_schedules_employeeId_effectiveFrom_idx" ON public.employee_work_schedules USING btree ("employeeId", "effectiveFrom");


--
-- Name: employees_branchId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employees_branchId_idx" ON public.employees USING btree ("branchId");


--
-- Name: employees_employeeCode_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "employees_employeeCode_key" ON public.employees USING btree ("employeeCode");


--
-- Name: employees_personIdNumberHash_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employees_personIdNumberHash_idx" ON public.employees USING btree ("personIdNumberHash");


--
-- Name: employees_profileId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "employees_profileId_key" ON public.employees USING btree ("profileId");


--
-- Name: employees_reportingToId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employees_reportingToId_idx" ON public.employees USING btree ("reportingToId");


--
-- Name: employees_siteId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "employees_siteId_idx" ON public.employees USING btree ("siteId");


--
-- Name: expiry_alert_logs_documentId_alertWindow_runId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "expiry_alert_logs_documentId_alertWindow_runId_key" ON public.expiry_alert_logs USING btree ("documentId", "alertWindow", "runId");


--
-- Name: form_entities_key_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX form_entities_key_key ON public.form_entities USING btree (key);


--
-- Name: form_fields_entityId_fieldName_documentTypeId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "form_fields_entityId_fieldName_documentTypeId_key" ON public.form_fields USING btree ("entityId", "fieldName", "documentTypeId");


--
-- Name: form_fields_entityId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "form_fields_entityId_idx" ON public.form_fields USING btree ("entityId");


--
-- Name: holiday_calendars_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX holiday_calendars_name_key ON public.holiday_calendars USING btree (name);


--
-- Name: holiday_calendars_siteId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "holiday_calendars_siteId_idx" ON public.holiday_calendars USING btree ("siteId");


--
-- Name: holidays_calendarId_date_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "holidays_calendarId_date_key" ON public.holidays USING btree ("calendarId", date);


--
-- Name: languages_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX languages_name_key ON public.languages USING btree (name);


--
-- Name: leave_allocations_applicationId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_allocations_applicationId_idx" ON public.leave_allocations USING btree ("applicationId");


--
-- Name: leave_applications_employeeId_fromDate_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_applications_employeeId_fromDate_idx" ON public.leave_applications USING btree ("employeeId", "fromDate");


--
-- Name: leave_applications_status_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX leave_applications_status_idx ON public.leave_applications USING btree (status);


--
-- Name: leave_attachments_applicationId_fileId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "leave_attachments_applicationId_fileId_key" ON public.leave_attachments USING btree ("applicationId", "fileId");


--
-- Name: leave_attachments_applicationId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_attachments_applicationId_idx" ON public.leave_attachments USING btree ("applicationId");


--
-- Name: leave_credits_employeeId_leaveTypeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_credits_employeeId_leaveTypeId_idx" ON public.leave_credits USING btree ("employeeId", "leaveTypeId");


--
-- Name: leave_credits_employeeId_leaveTypeId_source_sourceRef_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "leave_credits_employeeId_leaveTypeId_source_sourceRef_key" ON public.leave_credits USING btree ("employeeId", "leaveTypeId", source, "sourceRef");


--
-- Name: leave_entitlement_runs_employeeId_leaveTypeId_yearStart_pol_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "leave_entitlement_runs_employeeId_leaveTypeId_yearStart_pol_key" ON public.leave_entitlement_runs USING btree ("employeeId", "leaveTypeId", "yearStart", "policyId");


--
-- Name: leave_entitlement_runs_employeeId_yearStart_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_entitlement_runs_employeeId_yearStart_idx" ON public.leave_entitlement_runs USING btree ("employeeId", "yearStart");


--
-- Name: leave_policies_countryCode_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_policies_countryCode_idx" ON public.leave_policies USING btree ("countryCode");


--
-- Name: leave_policies_effectiveFrom_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_policies_effectiveFrom_idx" ON public.leave_policies USING btree ("effectiveFrom");


--
-- Name: leave_policy_rules_policyId_leaveTypeId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "leave_policy_rules_policyId_leaveTypeId_key" ON public.leave_policy_rules USING btree ("policyId", "leaveTypeId");


--
-- Name: leave_transactions_employeeId_leaveTypeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "leave_transactions_employeeId_leaveTypeId_idx" ON public.leave_transactions USING btree ("employeeId", "leaveTypeId");


--
-- Name: leave_types_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX leave_types_code_key ON public.leave_types USING btree (code);


--
-- Name: leave_types_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX leave_types_name_key ON public.leave_types USING btree (name);


--
-- Name: menu_user_overrides_userId_menuItemId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "menu_user_overrides_userId_menuItemId_key" ON public.menu_user_overrides USING btree ("userId", "menuItemId");


--
-- Name: menu_user_type_permissions_userTypeId_menuItemId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "menu_user_type_permissions_userTypeId_menuItemId_key" ON public.menu_user_type_permissions USING btree ("userTypeId", "menuItemId");


--
-- Name: messages_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX messages_code_key ON public.messages USING btree (code);


--
-- Name: module_configurations_moduleKey_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "module_configurations_moduleKey_key" ON public.module_configurations USING btree ("moduleKey");


--
-- Name: mood_logs_employeeId_date_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "mood_logs_employeeId_date_key" ON public.mood_logs USING btree ("employeeId", date);


--
-- Name: one_time_login_tokens_tokenHash_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "one_time_login_tokens_tokenHash_key" ON public.one_time_login_tokens USING btree ("tokenHash");


--
-- Name: overtime_configurations_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX overtime_configurations_name_key ON public.overtime_configurations USING btree (name);


--
-- Name: parameter_types_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX parameter_types_name_key ON public.parameter_types USING btree (name);


--
-- Name: parameters_parameterTypeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "parameters_parameterTypeId_idx" ON public.parameters USING btree ("parameterTypeId");


--
-- Name: parameters_parameterTypeId_text_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "parameters_parameterTypeId_text_key" ON public.parameters USING btree ("parameterTypeId", text);


--
-- Name: password_reset_tokens_tokenHash_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "password_reset_tokens_tokenHash_key" ON public.password_reset_tokens USING btree ("tokenHash");


--
-- Name: password_reset_tokens_userId_expiresAt_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "password_reset_tokens_userId_expiresAt_idx" ON public.password_reset_tokens USING btree ("userId", "expiresAt");


--
-- Name: profile_field_rules_countryCode_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "profile_field_rules_countryCode_idx" ON public.profile_field_rules USING btree ("countryCode");


--
-- Name: profile_field_rules_scope_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX profile_field_rules_scope_key ON public.profile_field_rules USING btree ("countryCode", "sectionKey", "groupTitle", "fieldKey");


--
-- Name: profiles_linkId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "profiles_linkId_key" ON public.profiles USING btree ("linkId");


--
-- Name: profiles_statusId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "profiles_statusId_idx" ON public.profiles USING btree ("statusId");


--
-- Name: ramadan_periods_countryCode_startDate_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "ramadan_periods_countryCode_startDate_idx" ON public.ramadan_periods USING btree ("countryCode", "startDate");


--
-- Name: roles_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX roles_name_key ON public.roles USING btree (name);


--
-- Name: roster_entries_employeeId_date_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "roster_entries_employeeId_date_key" ON public.roster_entries USING btree ("employeeId", date);


--
-- Name: roster_pattern_days_patternId_dayIndex_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "roster_pattern_days_patternId_dayIndex_key" ON public.roster_pattern_days USING btree ("patternId", "dayIndex");


--
-- Name: roster_patterns_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX roster_patterns_name_key ON public.roster_patterns USING btree (name);


--
-- Name: salary_templates_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX salary_templates_name_key ON public.salary_templates USING btree (name);


--
-- Name: sessions_expiresAt_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "sessions_expiresAt_idx" ON public.sessions USING btree ("expiresAt");


--
-- Name: sessions_familyId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "sessions_familyId_idx" ON public.sessions USING btree ("familyId");


--
-- Name: sessions_refreshTokenHash_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "sessions_refreshTokenHash_key" ON public.sessions USING btree ("refreshTokenHash");


--
-- Name: sessions_userId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "sessions_userId_idx" ON public.sessions USING btree ("userId");


--
-- Name: shifts_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX shifts_name_key ON public.shifts USING btree (name);


--
-- Name: sites_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX sites_name_key ON public.sites USING btree (name);


--
-- Name: stored_files_fileTypeId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "stored_files_fileTypeId_idx" ON public.stored_files USING btree ("fileTypeId");


--
-- Name: stored_files_storageKey_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "stored_files_storageKey_key" ON public.stored_files USING btree ("storageKey");


--
-- Name: system_configurations_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX system_configurations_name_key ON public.system_configurations USING btree (name);


--
-- Name: user_activities_userId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "user_activities_userId_key" ON public.user_activities USING btree ("userId");


--
-- Name: user_branches_branchId_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "user_branches_branchId_idx" ON public.user_branches USING btree ("branchId");


--
-- Name: user_types_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX user_types_name_key ON public.user_types USING btree (name);


--
-- Name: users_profileId_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX "users_profileId_key" ON public.users USING btree ("profileId");


--
-- Name: users_username_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX users_username_key ON public.users USING btree (username);


--
-- Name: weekly_off_templates_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX weekly_off_templates_name_key ON public.weekly_off_templates USING btree (name);


--
-- Name: work_schedules_code_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX work_schedules_code_key ON public.work_schedules USING btree (code);


--
-- Name: work_schedules_name_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX work_schedules_name_key ON public.work_schedules USING btree (name);


--
-- Name: application_branding application_branding_faviconFileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_branding
    ADD CONSTRAINT "application_branding_faviconFileId_fkey" FOREIGN KEY ("faviconFileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: application_branding application_branding_logoFileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_branding
    ADD CONSTRAINT "application_branding_logoFileId_fkey" FOREIGN KEY ("logoFileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: attendance attendance_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT "attendance_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance_group_assignments attendance_group_assignments_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_group_assignments
    ADD CONSTRAINT "attendance_group_assignments_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public.branches(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance_group_assignments attendance_group_assignments_siteId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_group_assignments
    ADD CONSTRAINT "attendance_group_assignments_siteId_fkey" FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance attendance_leaveApplicationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT "attendance_leaveApplicationId_fkey" FOREIGN KEY ("leaveApplicationId") REFERENCES public.leave_applications(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: attendance_policy_assignments attendance_policy_assignments_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policy_assignments
    ADD CONSTRAINT "attendance_policy_assignments_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public.branches(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: attendance_policy_assignments attendance_policy_assignments_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policy_assignments
    ADD CONSTRAINT "attendance_policy_assignments_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance_policy_assignments attendance_policy_assignments_policyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_policy_assignments
    ADD CONSTRAINT "attendance_policy_assignments_policyId_fkey" FOREIGN KEY ("policyId") REFERENCES public.attendance_policies(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: attendance_punches attendance_punches_attendanceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_punches
    ADD CONSTRAINT "attendance_punches_attendanceId_fkey" FOREIGN KEY ("attendanceId") REFERENCES public.attendance(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance_regularizations attendance_regularizations_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_regularizations
    ADD CONSTRAINT "attendance_regularizations_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: attendance attendance_statusCode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT "attendance_statusCode_fkey" FOREIGN KEY ("statusCode") REFERENCES public.attendance_statuses(code) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: attendance_status_mappings attendance_status_mappings_statusCode_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance_status_mappings
    ADD CONSTRAINT "attendance_status_mappings_statusCode_fkey" FOREIGN KEY ("statusCode") REFERENCES public.attendance_statuses(code) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: custom_field_values custom_field_values_definitionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_values
    ADD CONSTRAINT "custom_field_values_definitionId_fkey" FOREIGN KEY ("definitionId") REFERENCES public.custom_field_definitions(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: custom_field_values custom_field_values_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_field_values
    ADD CONSTRAINT "custom_field_values_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: dependants dependants_dependantProfileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependants
    ADD CONSTRAINT "dependants_dependantProfileId_fkey" FOREIGN KEY ("dependantProfileId") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: dependants dependants_employeeProfileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependants
    ADD CONSTRAINT "dependants_employeeProfileId_fkey" FOREIGN KEY ("employeeProfileId") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: document_files document_files_documentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_files
    ADD CONSTRAINT "document_files_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES public.documents(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: document_files document_files_fileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_files
    ADD CONSTRAINT "document_files_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: documents documents_documentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT "documents_documentTypeId_fkey" FOREIGN KEY ("documentTypeId") REFERENCES public.document_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: documents documents_profileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT "documents_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employee_code_sequences employee_code_sequences_parameterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_code_sequences
    ADD CONSTRAINT "employee_code_sequences_parameterId_fkey" FOREIGN KEY ("parameterId") REFERENCES public.parameters(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_highlights employee_highlights_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_highlights
    ADD CONSTRAINT "employee_highlights_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_holiday_calendars employee_holiday_calendars_calendarId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_holiday_calendars
    ADD CONSTRAINT "employee_holiday_calendars_calendarId_fkey" FOREIGN KEY ("calendarId") REFERENCES public.holiday_calendars(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employee_holiday_calendars employee_holiday_calendars_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_holiday_calendars
    ADD CONSTRAINT "employee_holiday_calendars_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_profile_sections employee_profile_sections_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_profile_sections
    ADD CONSTRAINT "employee_profile_sections_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_roster_patterns employee_roster_patterns_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_roster_patterns
    ADD CONSTRAINT "employee_roster_patterns_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_roster_patterns employee_roster_patterns_patternId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_roster_patterns
    ADD CONSTRAINT "employee_roster_patterns_patternId_fkey" FOREIGN KEY ("patternId") REFERENCES public.roster_patterns(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employee_weekly_offs employee_weekly_offs_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_weekly_offs
    ADD CONSTRAINT "employee_weekly_offs_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_weekly_offs employee_weekly_offs_templateId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_weekly_offs
    ADD CONSTRAINT "employee_weekly_offs_templateId_fkey" FOREIGN KEY ("templateId") REFERENCES public.weekly_off_templates(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employee_work_schedules employee_work_schedules_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_work_schedules
    ADD CONSTRAINT "employee_work_schedules_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: employee_work_schedules employee_work_schedules_workScheduleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_work_schedules
    ADD CONSTRAINT "employee_work_schedules_workScheduleId_fkey" FOREIGN KEY ("workScheduleId") REFERENCES public.work_schedules(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employees employees_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT "employees_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public.branches(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: employees employees_profileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT "employees_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: employees employees_reportingToId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT "employees_reportingToId_fkey" FOREIGN KEY ("reportingToId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: employees employees_shiftId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT "employees_shiftId_fkey" FOREIGN KEY ("shiftId") REFERENCES public.shifts(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: employees employees_siteId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT "employees_siteId_fkey" FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: expiry_alert_logs expiry_alert_logs_documentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.expiry_alert_logs
    ADD CONSTRAINT "expiry_alert_logs_documentId_fkey" FOREIGN KEY ("documentId") REFERENCES public.documents(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: form_fields form_fields_documentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_fields
    ADD CONSTRAINT "form_fields_documentTypeId_fkey" FOREIGN KEY ("documentTypeId") REFERENCES public.document_types(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: form_fields form_fields_entityId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.form_fields
    ADD CONSTRAINT "form_fields_entityId_fkey" FOREIGN KEY ("entityId") REFERENCES public.form_entities(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: holiday_calendars holiday_calendars_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holiday_calendars
    ADD CONSTRAINT "holiday_calendars_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public.branches(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: holiday_calendars holiday_calendars_siteId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holiday_calendars
    ADD CONSTRAINT "holiday_calendars_siteId_fkey" FOREIGN KEY ("siteId") REFERENCES public.sites(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: holidays holidays_calendarId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.holidays
    ADD CONSTRAINT "holidays_calendarId_fkey" FOREIGN KEY ("calendarId") REFERENCES public.holiday_calendars(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_allocations leave_allocations_applicationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_allocations
    ADD CONSTRAINT "leave_allocations_applicationId_fkey" FOREIGN KEY ("applicationId") REFERENCES public.leave_applications(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_allocations leave_allocations_creditId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_allocations
    ADD CONSTRAINT "leave_allocations_creditId_fkey" FOREIGN KEY ("creditId") REFERENCES public.leave_credits(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_applications leave_applications_attachmentFileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_applications
    ADD CONSTRAINT "leave_applications_attachmentFileId_fkey" FOREIGN KEY ("attachmentFileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: leave_applications leave_applications_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_applications
    ADD CONSTRAINT "leave_applications_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_applications leave_applications_leaveTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_applications
    ADD CONSTRAINT "leave_applications_leaveTypeId_fkey" FOREIGN KEY ("leaveTypeId") REFERENCES public.leave_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_attachments leave_attachments_applicationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_attachments
    ADD CONSTRAINT "leave_attachments_applicationId_fkey" FOREIGN KEY ("applicationId") REFERENCES public.leave_applications(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_attachments leave_attachments_fileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_attachments
    ADD CONSTRAINT "leave_attachments_fileId_fkey" FOREIGN KEY ("fileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_credits leave_credits_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_credits
    ADD CONSTRAINT "leave_credits_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_credits leave_credits_leaveTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_credits
    ADD CONSTRAINT "leave_credits_leaveTypeId_fkey" FOREIGN KEY ("leaveTypeId") REFERENCES public.leave_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_entitlement_runs leave_entitlement_runs_policyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_entitlement_runs
    ADD CONSTRAINT "leave_entitlement_runs_policyId_fkey" FOREIGN KEY ("policyId") REFERENCES public.leave_policies(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_policy_rules leave_policy_rules_leaveTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policy_rules
    ADD CONSTRAINT "leave_policy_rules_leaveTypeId_fkey" FOREIGN KEY ("leaveTypeId") REFERENCES public.leave_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: leave_policy_rules leave_policy_rules_policyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_policy_rules
    ADD CONSTRAINT "leave_policy_rules_policyId_fkey" FOREIGN KEY ("policyId") REFERENCES public.leave_policies(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_transactions leave_transactions_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_transactions
    ADD CONSTRAINT "leave_transactions_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: leave_transactions leave_transactions_leaveTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.leave_transactions
    ADD CONSTRAINT "leave_transactions_leaveTypeId_fkey" FOREIGN KEY ("leaveTypeId") REFERENCES public.leave_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: menu_items menu_items_parentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_items
    ADD CONSTRAINT "menu_items_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES public.menu_items(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: menu_user_overrides menu_user_overrides_menuItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_overrides
    ADD CONSTRAINT "menu_user_overrides_menuItemId_fkey" FOREIGN KEY ("menuItemId") REFERENCES public.menu_items(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: menu_user_overrides menu_user_overrides_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_overrides
    ADD CONSTRAINT "menu_user_overrides_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: menu_user_type_permissions menu_user_type_permissions_menuItemId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_type_permissions
    ADD CONSTRAINT "menu_user_type_permissions_menuItemId_fkey" FOREIGN KEY ("menuItemId") REFERENCES public.menu_items(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: menu_user_type_permissions menu_user_type_permissions_userTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_user_type_permissions
    ADD CONSTRAINT "menu_user_type_permissions_userTypeId_fkey" FOREIGN KEY ("userTypeId") REFERENCES public.user_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: mood_logs mood_logs_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mood_logs
    ADD CONSTRAINT "mood_logs_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: one_time_login_tokens one_time_login_tokens_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.one_time_login_tokens
    ADD CONSTRAINT "one_time_login_tokens_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: parameters parameters_parameterTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameters
    ADD CONSTRAINT "parameters_parameterTypeId_fkey" FOREIGN KEY ("parameterTypeId") REFERENCES public.parameter_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: password_reset_tokens password_reset_tokens_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT "password_reset_tokens_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: profiles profiles_photoFileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT "profiles_photoFileId_fkey" FOREIGN KEY ("photoFileId") REFERENCES public.stored_files(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: roster_entries roster_entries_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_entries
    ADD CONSTRAINT "roster_entries_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public.employees(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: roster_entries roster_entries_shiftId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_entries
    ADD CONSTRAINT "roster_entries_shiftId_fkey" FOREIGN KEY ("shiftId") REFERENCES public.shifts(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: roster_pattern_days roster_pattern_days_patternId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_pattern_days
    ADD CONSTRAINT "roster_pattern_days_patternId_fkey" FOREIGN KEY ("patternId") REFERENCES public.roster_patterns(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: roster_pattern_days roster_pattern_days_shiftId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roster_pattern_days
    ADD CONSTRAINT "roster_pattern_days_shiftId_fkey" FOREIGN KEY ("shiftId") REFERENCES public.shifts(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: sessions sessions_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT "sessions_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: stored_files stored_files_createdById_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_files
    ADD CONSTRAINT "stored_files_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: stored_files stored_files_fileTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_files
    ADD CONSTRAINT "stored_files_fileTypeId_fkey" FOREIGN KEY ("fileTypeId") REFERENCES public.document_types(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: user_activities user_activities_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT "user_activities_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: user_branches user_branches_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_branches
    ADD CONSTRAINT "user_branches_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public.branches(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: user_branches user_branches_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_branches
    ADD CONSTRAINT "user_branches_userId_fkey" FOREIGN KEY ("userId") REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: users users_profileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT "users_profileId_fkey" FOREIGN KEY ("profileId") REFERENCES public.profiles(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: users users_userTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT "users_userTypeId_fkey" FOREIGN KEY ("userTypeId") REFERENCES public.user_types(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict leMFHdhxsUD5pOMcbxGHdh3kTUgSiRwgCjlMPHRSFbTeKlbq6ZBIwCDz0hmmmJm

