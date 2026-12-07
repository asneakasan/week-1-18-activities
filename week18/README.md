
# Week 18 — Fresh-Clone Rehearsal, Portability & Deployment

This README documents the Week 18 activities for my WST hands-on project using local XAMPP and deployment preparation.

---

## Project Overview

* **Student:** Asnea Kasan
* **GitHub Username:** asneakasan
* **Repository:** https://github.com/asneakasan/week-1-18-activities
* **Working / Test Directory:** `C:\xampp2\htdocs\ads-wst\week18`

### Core Deliverables

1. **Task 1 — Fresh-Clone Rehearsal:** Testing a clean clone, checking missing files, fixing repository issues, and verifying the project again.
2. **Task 2 — Portability & Debug Toggle:** Separating configuration files, using `__DIR__` and `BASE_URL`, standardizing filenames, preparing `schema.sql`, and checking hard-coded paths.
3. **Task 3 — Deployment & Diff:** Preparing deployment documentation, comparing local and live environments, and documenting differences.

---

## Task 1 — Fresh-Clone Rehearsal

### Setup & Rehearsal Steps

1. Cloned the repository into a separate test directory using committed files.
2. Created `config.php` from `config.example.php`.
3. Prepared a clean local test database.
4. Opened the project in Chrome and checked the Console and Network tabs for errors.

### What Was Missing or Broken on First Clone

Record the actual issues found during testing:

1. **Missing item #1:** [Describe the missing file or item and how it was fixed.]
2. **Missing item #2:** [Describe the database or setup issue and how it was fixed.]
3. **Missing item #3:** [Describe any hard-coded folder name or URL issue.]
4. **Missing item #4:** [Describe any filename or path issue.]

### Second Fresh-Clone Verification

[Describe whether the second clean clone worked and which pages, forms, and database queries you tested.]

---

## Task 2 — Portability & Single Debug Flag

### Configuration & Environment Isolation

* `config.example.php` contains example environment settings.
* `config.php` contains local environment credentials and is excluded from Git using `.gitignore`.
* Server-side filesystem includes use `__DIR__`.
* Browser links, redirects, and static assets use `BASE_URL`.
* Filenames and paths are standardized to lowercase.

### Single Debug Flag (`DEBUG_MODE`)

* **`DEBUG_MODE = true`:** Displays PHP errors and warnings during local development.
* **`DEBUG_MODE = false`:** Hides errors from the browser and records them in the PHP error log.

### Database Schema Export

The database structure can be exported without including actual data rows using:

```powershell
C:\xampp2\mysql\bin\mysqldump.exe -u root --no-data [your_database_name] > schema.sql
```

### Portability Audit (`git grep`)

Commands used to check tracked files:

```powershell
git grep -i "C:\\"
git grep -i "localhost/"
git grep -i "password"
```

* **Audit Result:** [Write the actual results of your portability audit.]

---

## Task 3 — Track A, Track B & Diff

### Deployment Checklist (`DEPLOY.md`)

[Describe whether DEPLOY.md was created, checked, and committed.]

### Track A — Local XAMPP

* **Local Path:** `C:\xampp2\htdocs\ads-wst\week18`
* **Local URL:** [Enter your actual localhost URL.]
* **Database:** [Enter your actual database name.]
* **Verification:** [Describe the pages and features tested locally.]

### Track B — Live Server

* **Live URL:** [Enter your actual live URL, or mark N/A if not deployed.]
* **Config Placement:** [Describe where config.php is stored, if deployed.]
* **Database & Cleanup:** [Describe the actual database import and schema.sql cleanup, or mark N/A.]
* **SSL / HTTPS:** [Describe the actual HTTPS verification, or mark N/A.]
* **Mobile Smoke Test:** [Describe the actual phone testing, or mark N/A.]
* **Error Display & Logging:** [Describe the actual DEBUG_MODE and error log test, or mark N/A.]

### Track A vs. Track B Diff

| Area | Track A (Local XAMPP) | Track B (Live Server) | Why It Differed & How Verified |
|---|---|---|---|
| `.htaccess` | [Actual local result] | [Actual live result or N/A] | [Explanation] |
| Config Path | [Actual local config path] | [Actual live config path or N/A] | [Explanation] |
| Error Display & Logging | [Actual local result] | [Actual live result or N/A] | [Explanation] |
| Protocol & Host | [Actual localhost URL] | [Actual live URL or N/A] | [Explanation] |
| Other Differences | [Actual local differences] | [Actual live differences or N/A] | [Explanation] |
