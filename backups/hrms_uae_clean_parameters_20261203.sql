BEGIN;
DELETE FROM public.parameters;
DELETE FROM public.parameter_types;
--
-- PostgreSQL database dump
--

\restrict 841cQ1DnG8DBaD6eEuJL75sdxBOAcOo5yroNOf7tAJ5leEIB0rcQlsEdOsV9Ah3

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
-- Data for Name: parameter_types; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.parameter_types (id, name) VALUES (7, 'Two-Factor Authentication');
INSERT INTO public.parameter_types (id, name) VALUES (16, 'FLSA Classification');
INSERT INTO public.parameter_types (id, name) VALUES (23, 'W-4 Filing Status');
INSERT INTO public.parameter_types (id, name) VALUES (24, 'Grade');
INSERT INTO public.parameter_types (id, name) VALUES (25, 'Professional Tax State');
INSERT INTO public.parameter_types (id, name) VALUES (27, 'Mood');
INSERT INTO public.parameter_types (id, name) VALUES (28, 'Employee Category');
INSERT INTO public.parameter_types (id, name) VALUES (29, 'Department');
INSERT INTO public.parameter_types (id, name) VALUES (30, 'Employment Status');
INSERT INTO public.parameter_types (id, name) VALUES (1, 'User Type');
INSERT INTO public.parameter_types (id, name) VALUES (2, 'User Status');
INSERT INTO public.parameter_types (id, name) VALUES (3, 'Log Type');
INSERT INTO public.parameter_types (id, name) VALUES (4, 'Message Type');
INSERT INTO public.parameter_types (id, name) VALUES (5, 'Data Type');
INSERT INTO public.parameter_types (id, name) VALUES (6, 'Field Data Type');
INSERT INTO public.parameter_types (id, name) VALUES (8, 'Passport Type');
INSERT INTO public.parameter_types (id, name) VALUES (9, 'Marital Status');
INSERT INTO public.parameter_types (id, name) VALUES (10, 'Gender');
INSERT INTO public.parameter_types (id, name) VALUES (11, 'BloodGroup');
INSERT INTO public.parameter_types (id, name) VALUES (12, 'Source of hire');
INSERT INTO public.parameter_types (id, name) VALUES (13, 'Location');
INSERT INTO public.parameter_types (id, name) VALUES (14, 'Employee Type');
INSERT INTO public.parameter_types (id, name) VALUES (15, 'Dependant Relation');
INSERT INTO public.parameter_types (id, name) VALUES (17, 'ExitReason');
INSERT INTO public.parameter_types (id, name) VALUES (18, 'Date Range');
INSERT INTO public.parameter_types (id, name) VALUES (19, 'Nationality');
INSERT INTO public.parameter_types (id, name) VALUES (20, 'Employee Status');
INSERT INTO public.parameter_types (id, name) VALUES (21, 'Contract Type');
INSERT INTO public.parameter_types (id, name) VALUES (22, 'Visa Type');
INSERT INTO public.parameter_types (id, name) VALUES (31, 'Access Role');
INSERT INTO public.parameter_types (id, name) VALUES (32, 'Login Status');
INSERT INTO public.parameter_types (id, name) VALUES (33, 'Attendance Processing');
INSERT INTO public.parameter_types (id, name) VALUES (35, 'Skill Proficiency');
INSERT INTO public.parameter_types (id, name) VALUES (36, 'Notice Period');
INSERT INTO public.parameter_types (id, name) VALUES (37, 'Probation Period');
INSERT INTO public.parameter_types (id, name) VALUES (38, 'Roster');
INSERT INTO public.parameter_types (id, name) VALUES (39, 'Tax Regime');
INSERT INTO public.parameter_types (id, name) VALUES (40, 'Bank Account Type');
INSERT INTO public.parameter_types (id, name) VALUES (41, 'Pension Auto-Enrolment');
INSERT INTO public.parameter_types (id, name) VALUES (42, 'Student Loan Plan');
INSERT INTO public.parameter_types (id, name) VALUES (43, 'State Withholding');


--
-- Data for Name: parameters; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (9, 3, 'Operations', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (13, 3, 'HR', 6, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (14, 3, 'IT', 7, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (31, 6, 'Fixed', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (32, 6, 'Rotational', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (45, 24, 'G3', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (46, 24, 'G4', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (47, 24, 'G5', NULL, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (48, 24, 'G6', NULL, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (49, 24, 'G7', NULL, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (71, 7, 'Enabled', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (72, 7, 'Disabled', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (75, 25, 'Maharashtra', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (76, 25, 'Karnataka', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (77, 25, 'Tamil Nadu', NULL, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (78, 25, 'Delhi', NULL, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (79, 19, 'Old Regime', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (80, 19, 'New Regime', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (87, 23, 'Single', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (88, 23, 'Married', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (93, 16, 'Exempt', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (94, 16, 'Non-exempt', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (95, 27, 'Happy', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (96, 27, 'OK', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (97, 27, 'Sad', NULL, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (98, 27, 'None', NULL, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (100, 1, 'External', 2, 2, true, 'external');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (101, 2, 'Active', 1, 1, true, 'active');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (102, 2, 'Inactive', 2, 2, true, 'inactive');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (103, 3, 'Login', 1, 1, true, 'login');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (104, 4, 'Error', 1, 1, true, 'error');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (105, 4, 'Warning', 2, 2, true, 'warning');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (106, 4, 'Success', 3, 3, true, 'success');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (107, 5, 'int', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (108, 5, 'range', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (109, 5, 'multiselect', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (111, 5, 'string', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (173, 5, 'Year', 6, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (174, 5, 'Month', 7, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (112, 6, 'string', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (113, 6, 'password', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (16, 6, 'bit', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (17, 6, 'date', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (19, 6, 'byte', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (20, 6, 'int', 6, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (23, 6, 'upload', 7, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (114, 6, 'singleselect', 8, 8, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (115, 6, 'multiselect', 9, 9, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (116, 6, 'Text', 10, 10, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (117, 8, 'Regular', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (24, 9, 'Single', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (121, 10, 'Female', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (122, 10, 'Male', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (123, 10, 'Other', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (124, 11, 'A+', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (125, 11, 'A-', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (126, 11, 'B+', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (127, 11, 'B-', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (128, 11, 'O+', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (129, 11, 'O-', 6, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (130, 11, 'AB+', 7, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (131, 11, 'AB-', 8, 8, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (132, 12, 'Direct', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (133, 12, 'Referral', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (119, 8, 'Diplomatic', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (136, 12, 'Advertisement', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (137, 13, 'Dubai', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (53, 13, 'AbuDhabi', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (192, 13, 'Nepal', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (191, 13, 'India', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (138, 14, 'Permanent', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (139, 14, 'On Contract', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (140, 14, 'Temporary', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (141, 14, 'Intern', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (142, 15, 'Wife', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (143, 15, 'Son', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (118, 8, 'Emergency', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1900, 19, 'Afghan', 100, 10, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1901, 19, 'American', 101, 11, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1902, 19, 'Australian', 102, 12, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1903, 19, 'Bahraini', 103, 13, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1904, 19, 'Bangladeshi', 104, 14, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1905, 19, 'British', 105, 15, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1906, 19, 'Canadian', 106, 16, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1907, 19, 'Chinese', 107, 17, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1908, 19, 'Egyptian', 108, 18, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1909, 19, 'Ethiopian', 109, 19, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1910, 19, 'French', 110, 20, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1911, 19, 'German', 111, 21, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1912, 19, 'Iranian', 112, 22, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1913, 19, 'Iraqi', 113, 23, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1914, 19, 'Italian', 114, 24, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1915, 19, 'Jordanian', 115, 25, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1916, 19, 'Kenyan', 116, 26, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1917, 19, 'Kuwaiti', 117, 27, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1918, 19, 'Lebanese', 118, 28, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1919, 19, 'Moroccan', 119, 29, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1920, 19, 'Nepali', 120, 30, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1921, 19, 'Nigerian', 121, 31, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1922, 19, 'Omani', 122, 32, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1923, 19, 'Qatari', 123, 33, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1924, 19, 'Russian', 124, 34, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1925, 19, 'Saudi', 125, 35, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1926, 19, 'South African', 126, 36, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1927, 19, 'Sri Lankan', 127, 37, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1928, 19, 'Sudanese', 128, 38, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1929, 19, 'Syrian', 129, 39, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1930, 19, 'Tunisian', 130, 40, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1931, 19, 'Ugandan', 131, 41, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1932, 19, 'Yemeni', 132, 42, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2006, 37, '3 months', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (157, 28, 'White Collar', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (158, 28, 'Blue Collar', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (159, 29, 'Safety & Procurement', NULL, 8, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (160, 29, 'IT', NULL, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (161, 29, 'HR', NULL, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (162, 29, 'Admin', NULL, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (163, 29, 'Finance', NULL, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (164, 29, 'Stores', NULL, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (165, 29, 'Operations', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (166, 29, 'Sales', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (167, 30, 'Active', NULL, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (168, 30, 'On Notice', NULL, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (169, 21, 'Unlimited Contract', NULL, 999, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (170, 21, 'Limited Contract', NULL, 999, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (99, 1, 'Internal', 1, 1, true, 'internal');
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (110, 5, 'singleselect', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (120, 9, 'Married', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (135, 12, 'Newspaper', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (144, 15, 'Daughter', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (145, 15, 'Parent', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (146, 15, 'Husband', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (147, 17, 'Terminated', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (148, 17, 'Resigned', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (149, 17, 'Absconded', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (150, 17, 'Other', 4, 4, false, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (151, 18, '7 Days', 7, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (152, 18, '14 days', 14, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (153, 18, '30 Days', 30, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (154, 18, '60 Days', 60, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (155, 18, '90 Days', 90, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (156, 18, 'More than 90 Days', 91, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (200, 19, 'Indian', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (201, 19, 'Pakistani', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (202, 19, 'Filipino', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (203, 19, 'Emirati', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (210, 20, 'Active', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (211, 20, 'On Leave', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (212, 20, 'Suspended', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (213, 20, 'Terminated', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (230, 22, 'Employment', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (231, 22, 'Residence', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (232, 22, 'Visit', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (233, 22, 'Tourist', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1001, 31, 'Executive', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1002, 31, 'Manager', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1003, 31, 'SystemAdmin', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1004, 31, 'HRAdmin', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1011, 32, 'Active', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1012, 32, 'Locked', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1013, 32, 'Disabled', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2001, 33, 'Automatic', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2003, 35, 'Beginner', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2004, 36, '1 month', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2005, 36, '2 months', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2007, 38, 'Fixed', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2008, 38, 'Rotational', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2009, 39, 'Old Regime', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2010, 39, 'New Regime', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2011, 40, 'Checking', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2012, 40, 'Savings', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2013, 41, 'Opted in', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2014, 41, 'Opted out', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2015, 42, 'Plan 1', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2016, 42, 'Plan 2', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2017, 42, 'Plan 4', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2018, 42, 'Plan 5', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2019, 42, 'Postgraduate loan', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2100, 43, 'Alabama', 1, 1, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2101, 43, 'Alaska', 2, 2, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2102, 43, 'Arizona', 3, 3, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2103, 43, 'Arkansas', 4, 4, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2104, 43, 'California', 5, 5, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2105, 43, 'Colorado', 6, 6, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2106, 43, 'Connecticut', 7, 7, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2107, 43, 'Delaware', 8, 8, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2108, 43, 'District of Columbia', 9, 9, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2109, 43, 'Florida', 10, 10, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2110, 43, 'Georgia', 11, 11, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2111, 43, 'Hawaii', 12, 12, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2112, 43, 'Idaho', 13, 13, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2113, 43, 'Illinois', 14, 14, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2114, 43, 'Indiana', 15, 15, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2115, 43, 'Iowa', 16, 16, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2116, 43, 'Kansas', 17, 17, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2117, 43, 'Kentucky', 18, 18, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2118, 43, 'Louisiana', 19, 19, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2119, 43, 'Maine', 20, 20, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2120, 43, 'Maryland', 21, 21, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2121, 43, 'Massachusetts', 22, 22, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2122, 43, 'Michigan', 23, 23, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2123, 43, 'Minnesota', 24, 24, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2124, 43, 'Mississippi', 25, 25, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2125, 43, 'Missouri', 26, 26, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2126, 43, 'Montana', 27, 27, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2127, 43, 'Nebraska', 28, 28, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2128, 43, 'Nevada', 29, 29, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2129, 43, 'New Hampshire', 30, 30, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2130, 43, 'New Jersey', 31, 31, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2131, 43, 'New Mexico', 32, 32, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2132, 43, 'New York', 33, 33, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2133, 43, 'North Carolina', 34, 34, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2134, 43, 'North Dakota', 35, 35, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2135, 43, 'Ohio', 36, 36, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2136, 43, 'Oklahoma', 37, 37, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2137, 43, 'Oregon', 38, 38, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2138, 43, 'Pennsylvania', 39, 39, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2139, 43, 'Rhode Island', 40, 40, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2140, 43, 'South Carolina', 41, 41, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2141, 43, 'South Dakota', 42, 42, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2142, 43, 'Tennessee', 43, 43, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2143, 43, 'Texas', 44, 44, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2144, 43, 'Utah', 45, 45, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2145, 43, 'Vermont', 46, 46, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2146, 43, 'Virginia', 47, 47, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2147, 43, 'Washington', 48, 48, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2148, 43, 'West Virginia', 49, 49, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2149, 43, 'Wisconsin', 50, 50, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (2150, 43, 'Wyoming', 51, 51, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (204, 19, 'Other', 5, 999, true, NULL);
INSERT INTO public.parameters (id, "parameterTypeId", text, "parameterValue", "displayOrder", "isVisible", code) VALUES (1933, 33, 'Manual', NULL, 2, true, NULL);


--
-- Name: parameter_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.parameter_types_id_seq', 30, true);


--
-- Name: parameters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.parameters_id_seq', 1933, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 841cQ1DnG8DBaD6eEuJL75sdxBOAcOo5yroNOf7tAJ5leEIB0rcQlsEdOsV9Ah3

SELECT setval(pg_get_serial_sequence('public.parameter_types','id'), COALESCE((SELECT MAX(id) FROM public.parameter_types), 1), (SELECT MAX(id) FROM public.parameter_types) IS NOT NULL);
SELECT setval(pg_get_serial_sequence('public.parameters','id'), COALESCE((SELECT MAX(id) FROM public.parameters), 1), (SELECT MAX(id) FROM public.parameters) IS NOT NULL);
COMMIT;
