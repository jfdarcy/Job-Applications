---
name: new-application
description: >-
  Scaffolds a new job application folder, saves the job description, runs gap
  analysis, and initializes tracking notes. Use when the user wants to start
  a new application, apply to a company, or set up an application folder.
disable-model-invocation: true
---

# New Application

Create a new application workspace from a job description.

## Prerequisites

Ask the user for if not provided:

- **Company name**
- **Role title**
- **Job description** (paste or URL)

## Folder naming

`applications/{company}-{role}/` — lowercase, hyphenated

Examples: `stripe-senior-ux-researcher`, `paychex-ux-researcher`

## Workflow

```
- [ ] Step 1: Create application folder and files
- [ ] Step 2: Save job description
- [ ] Step 3: Run gap analysis (analyze-job-fit skill)
- [ ] Step 4: Initialize notes
- [ ] Step 5: Recommend next steps
```

### Step 1: Create folder

Create `applications/{company}-{role}/` with placeholder files if missing:

- `job-description.md`
- `jd-analysis.md`
- `resume.md`
- `resume-change-log.md`
- `cover-letter.md`
- `cover-letter-requirement-mapping.md`
- `interview-prep.md`
- `notes.md`

### Step 2: Save job description

Write the full JD to `job-description.md`:

```markdown
# [Role Title] — [Company]

**Source:** [URL or "pasted in chat"]
**Date saved:** [today's date]

---

[full job description text]
```

### Step 3: Run gap analysis

Follow the `analyze-job-fit` skill:

1. Read `@base-resume.md`, `@portfolio/projects-index.md`, and `@portfolio/case-studies.md`
2. Compare against the saved JD
3. Write output to `jd-analysis.md`

### Step 4: Initialize notes

Create `notes.md`:

```markdown
# Application Notes: [Company] — [Role]

**Status:** Not submitted
**Date opened:** [today]
**Application URL:**
**Contact:**

## Timeline

| Date | Event |
|------|-------|
| [today] | Application folder created |

## Follow-up

- [ ]
```

### Step 4b: Add to the application tracker

Append a row to `applications/STATUS.md` (create it from the template below if missing):

```markdown
| [Company] | [Role] | Drafting | — | `{company}-{role}/` | Run analyze-job-fit |
```

Tracker template if the file does not yet exist:

```markdown
# Application Tracker

Canonical roll-up of all applications. Detail lives in each folder's `notes.md`.

**Status values:** `Drafting` → `Ready to submit` → `Submitted` → `Screen` → `Interview` → `Offer` / `Rejected` / `Withdrawn`

| Company | Role | Status | Submitted | Folder | Next action |
|---------|------|--------|-----------|--------|-------------|
```

### Step 5: Recommend next steps

Tell the user:

1. Review `jd-analysis.md` for fit and gaps
2. Run `tailor-application` to generate resume and cover letter
3. Export PDF: `.\scripts\export-pdf.ps1 -InputFile applications\{company}-{role}\resume.md`

## Rules

- Do not overwrite existing application files without asking
- If folder already exists, offer to update JD and re-run analysis instead
- Never fabricate qualifications in analysis
- Keep `applications/STATUS.md` in sync: add a row on creation and bump the status as the application progresses (`Drafting` → `Ready to submit` → `Submitted` → ...)
