# India and Dubai test database: setup and testing

Local test database `hrms_india_dubai` for checking India (IN) and UAE / Dubai (AE) setups. It is separate from `hrms_uae`, which stays as it was.

Written 2026-12-03 from a fresh build of the database and an API run against it.

---

## 1. What is in the test database

| Item | Value |
|---|---|
| Database | `hrms_india_dubai` on `localhost:5433`, user `postgres` (same password as `.env`) |
| API | `http://localhost:3100/api/v1` (started separately, see section 2) |
| System Admin | username `admin`, password `Admin@12345` |
| Demo people | password `Demo@12345` for every one (listed in section 4) |
| Countries | AE (AED, Asia/Dubai), IN (INR, Asia/Kolkata), GB, US |
| Branches | Pune HQ, Bengaluru, Chennai (IN); Dubai Office, Abu Dhabi (AE); London, Manchester (GB); Austin HQ, New York (US) |
| Attendance policies | `IN_STANDARD` assigned to IN, `AE_STANDARD` assigned to AE (both created by hand through the API) |
| Leave | 20 UAE leave types and the "UAE statutory" leave policy (AE only). **No India leave types or policy yet** |
| Holidays | none yet |

## 2. Rebuild it from nothing

Run from the project root, in PowerShell. Replace `<DB_URL>` with the connection string of the new database: the same as `.env` `DATABASE_URL`, with `/hrms_uae` changed to `/hrms_india_dubai`.

```powershell
# 1. create the database (psql is in C:\Program Files\PostgreSQL\18\bin)
psql -h localhost -p 5433 -U postgres -d postgres -c "CREATE DATABASE hrms_india_dubai;"

# 2. point the CLI at the new database for this window only
$env:DATABASE_URL = "<DB_URL>"; $env:DATABASE_URL_UNPOOLED = "<DB_URL>"

# 3. tables
npx prisma migrate deploy

# 4. reference data, countries and the System Admin
$env:ADMIN_PASSWORD = "Admin@12345"; npx ts-node prisma/seed.ts

# 5. demo people for India, UAE, US and GB
node prisma/seed-demo.mjs

# 6. UAE leave types and the UAE statutory policy
node tools/uae-setup/leave-types.js   # needs a build: npm run build first

# 7. clear the window's variables
Remove-Item Env:DATABASE_URL, Env:DATABASE_URL_UNPOOLED, Env:ADMIN_PASSWORD
```

Start the test API in its own window (it does not touch `.env`):

```powershell
$env:DATABASE_URL = "<DB_URL>"; $env:DATABASE_URL_UNPOOLED = "<DB_URL>"; $env:PORT = "3100"
$env:CORS_ORIGIN = "http://localhost:3001"; $env:FRONTEND_BASE_URL = "http://localhost:3001"
npx ts-node -r tsconfig-paths/register src/main.ts
```

To test in the browser, the frontend (port 3001) must call the test API. In `frontend/.env.local` set `NEXT_PUBLIC_API_BASE_URL=http://localhost:3100/api/v1`, restart `npm run dev` in `frontend`, and sign in at `http://localhost:3001`. Put the old value back when you are done.

## 3. Fixes made while building it

These are in the code, not only in the test database:

- **`prisma/seed.ts`**: new `seedCountries()` creates AE, IN, GB and US. Before this, the migrations created the `countries` table with no rows, so every employee's timezone fell back to UTC.
- **`prisma/seed-demo.mjs`**: looks up the "General" shift by name instead of assuming shift id 1, and sets `isSiteAccess: true` on each demo profile. Without that flag, login is refused for every demo user ("Incorrect username and/or password").

Found but **not** changed:

- **Migration `20261120090000_branches_table`** copies the branches but not their country, so the nine starter branches have no country in a fresh database. This only changed in `hrms_india_dubai`, using:
  `update branches set "countryCode" = 'IN' where code in ('PUNE','BLR','CHE');` (and the same for AE, GB and US). Fixing the migration itself would change a migration `hrms_uae` has already run, so I left it for a decision.
- Creating an attendance policy with a code that already exists returns HTTP 500, not a 400/409 with a message.

## 4. Demo accounts (password `123456`)

| Username | Role | Branch | Country | Reports to |
|---|---|---|---|---|
| `priya.hr` | HR Admin | Pune HQ | IN | |
| `omar.hr` | HR Admin | Dubai Office | AE | |
| `rahul.mgr` | Manager | Pune HQ | IN | |
| `fatima.mgr` | Manager | Dubai Office | AE | |
| `james.mgr` | Manager | Austin HQ | US | |
| `anita.emp` | Executive | Pune HQ | IN | rahul.mgr |
| `vikram.emp` | Executive | Pune HQ | IN | rahul.mgr |
| `sneha.emp` | Executive | Bengaluru | IN | rahul.mgr |
| `khalid.emp` | Executive | Dubai Office | AE | fatima.mgr |
| `layla.emp` | Executive | Abu Dhabi | AE | fatima.mgr |
| `yusuf.emp` | Executive (intern) | Dubai Office | AE | fatima.mgr |
| `emily.emp` | Executive | Austin HQ | US | james.mgr |
| `daniel.emp` | Executive | New York | US | james.mgr |
| `sophie.emp` | Executive (temporary) | London | GB | james.mgr |

## 5. Checks already run (API, port 3100)

| Check | India | Dubai (UAE) | Result |
|---|---|---|---|
| Timezone from the country | `anita.emp`: `Asia/Kolkata` | `khalid.emp`: `Asia/Dubai` | pass |
| Mark IN on the attendance screen | marked, status LATE against 09:00 General shift (179 min late at 11:59 local) | marked, LATE (89 min at 10:29 local) | pass, shift used for both countries |
| Leave types visible to the employee | 0 | 13 of 20 (country filter) | pass for UAE. India has nothing to show |
| Leave balances | 0 rows | 0 rows | expected: no credits yet |
| Holidays | none | none | not configured |

## 6. Testing steps in the app

### 6.1 Sign in as admin and check the country setup

1. Sign in as `admin`. The first sign-in may ask you to change the password, which is fine for testing.
2. **System settings → General settings → Countries.** Expect AE, IN, GB and US with currency and timezone. Use **Make default** to pick the main country.
3. **Administration → Branches.** Expect every branch to show a country (Dubai Office → AE, Pune HQ → IN). Each branch's timezone is blank, so it uses its country's.

### 6.2 Create an account for an India employee

1. **Employees → Add employee.** Fill: employee type, branch `Pune HQ`, country of employment `IN`, reporting manager `Rahul Mehta`, shift `General`, date of joining, and the required fields.
2. Save. Open the employee and go to the **System Access** tab. Set **Login enabled** to Yes.
3. **Administration → Users.** Under **Employees waiting for a login**, click **Create login**. Check the username and user type (Executive), then save.
4. Write down the temporary password shown once.
5. Sign out. Sign in as the new username with the temporary password. You are asked to set a new password.

### 6.3 Repeat for a Dubai employee

Same steps with branch `Dubai Office` and country of employment `AE`. Expect the same behaviour, with the Dubai timezone.

### 6.4 Attendance

1. As `anita.emp` (IN): **Attendance → Mark**. Expect "Attendance marked", the time shown in India time, and status Late or On time against the General shift (09:00).
2. As `khalid.emp` (AE): same, with Dubai time.
3. Try marking as a new account whose country has no attendance policy: expect "cannot mark attendance" until a policy applies. (Each country needs its own policy, set in **System settings → Attendance configuration → Policies**, then **Assign** to the country.)

### 6.5 Leave

1. As `khalid.emp` (AE): **Leave → Apply**. Expect the UAE leave types. Pick Annual Leave, a date range, and **Preview**: check the day count.
2. Balances are 0, so add opening days first: **Administration → Leave balances** for the employee, or **System settings → Leave configuration → Credit leave now**.
3. Then apply again and check the balance drops once it is approved.
4. As `anita.emp` (IN): the leave list is empty. Create India leave types and a policy before testing India leave (see section 7).

### 6.6 Manager and HR

1. As `fatima.mgr` (AE): **Team leave** shows Khalid's request. Approve it.
2. As `rahul.mgr` (IN): **Team attendance** shows Anita and Vikram. Open a row and edit a time, then check it saves.
3. As `omar.hr` (AE) and `priya.hr` (IN): **Attendance reports** for the period, and each country's branches.

## 7. What India still needs before it can be tested end to end

These are business decisions, so they are not created by the setup:

1. **Leave types** for India (for example casual, sick, earned). Create them in **System settings → Leave configuration**.
2. **Leave policy** for IN: **Administration → Leave configuration → Leave policies**, scoped to country IN.
3. **Holiday calendar** for India and for UAE, each tied to its country or branch (**Attendance setup → Holiday calendars**).
4. **Weekly off** for each country if it differs from the default.
5. A **work schedule** per country if India and Dubai hours differ (both currently use the General 09:00 shift).

## 8. Checklist

- [ ] Admin signs in on the test database
- [ ] Countries show AE, IN, GB and US
- [ ] Every branch shows its country
- [ ] New India account is created and signs in
- [ ] New Dubai account is created and signs in
- [ ] India employee's attendance shows India time (Asia/Kolkata)
- [ ] Dubai employee's attendance shows Dubai time (Asia/Dubai)
- [ ] UAE employee sees UAE leave types; India employee sees India types after they are created
- [ ] Holiday for India does not show for Dubai people, and the reverse
- [ ] Manager approves a leave request and balance changes

## 9. Stop the test API

Find the process listening on port 3100 and stop it:

```powershell
Get-NetTCPConnection -LocalPort 3100 -State Listen | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }
```
