# Job Applications Toolkit

A Cursor-powered workflow for UX research job applications: gap analysis, tailored resumes and cover letters, PDF export, and interview prep.

This public repo shares the **framework only** — scripts, templates, Cursor rules/skills, and fictional examples. Your real resume, applications, portfolio index, case studies, and PDFs stay local (gitignored).

## What's included

| Path | Purpose |
|------|---------|
| `.cursor/rules/` | ATS and tailoring conventions for the agent |
| `.cursor/skills/` | Step-by-step workflows (`new-application`, `analyze-job-fit`, `tailor-application`, `prep-interview`) |
| `scripts/` | Pandoc PDF export (LaTeX or Edge fallback) |
| `templates/` | Resume and cover letter CSS |
| `examples/` | Fictional application folder and template files |
| `examples/portfolio-projects-index.example.md` | Projects index template — copy to `portfolio/projects-index.md` locally |
| `base-resume.example.md` | Resume structure template — copy to `base-resume.md` locally |

## What's private (gitignored)

- `applications/` — real application folders, tracker, recruiter correspondence
- `base-resume.md` — your source-of-truth resume (PII)
- `portfolio/` — projects index, case studies, and STAR evidence
- `*.pdf` — generated exports

## Quick start

### 1. Clone and add your private files

Clone to a **local, non-synced folder** (see [Recommended setup (Windows)](#recommended-setup-windows)):

```powershell
mkdir C:\Dev -ErrorAction SilentlyContinue
git clone https://github.com/YOUR_USERNAME/Job-Applications.git C:\Dev\Job-Applications
cd C:\Dev\Job-Applications

# Create local-only files (not tracked by git)
Copy-Item base-resume.example.md base-resume.md
New-Item -ItemType Directory -Path portfolio -Force
Copy-Item examples\portfolio-projects-index.example.md portfolio\projects-index.md
Copy-Item examples\portfolio-case-studies.example.md portfolio\case-studies.md
# Replace portfolio files with your own project summaries
```

### 2. Install PDF export dependencies

- [Pandoc](https://pandoc.org/installing.html) (required)
- [MiKTeX](https://miktex.org/download) with `xelatex` (recommended), or Microsoft Edge (fallback)

### 3. Run the workflow in Cursor

Invoke skills explicitly in chat:

```
new-application → tailor-application → prep-interview
```

| Skill | When to use |
|-------|-------------|
| `new-application` | New role: scaffold folder, save JD, gap analysis |
| `analyze-job-fit` | Fit check before applying |
| `tailor-application` | Tailored resume + cover letter |
| `prep-interview` | Questions, STAR outlines, practice prompts |

Typical pipeline:

1. Paste a job URL or description → `new-application`
2. Review `applications/{company}-{role}/jd-analysis.md`
3. `tailor-application` → export PDFs
4. Submit; update `applications/STATUS.md` and `notes.md`

### 4. Export PDFs

```powershell
.\scripts\export-pdf.ps1 -InputFile applications\{company}-{role}\resume.md
.\scripts\export-cover-letter-pdf.ps1 -InputFile applications\{company}-{role}\cover-letter.md
```

Resume PDFs use `title-block=false` so names with special characters (e.g., `ç`) render once from markdown, not garbled via Pandoc metadata on Windows.

## Application folder layout

Each application lives in `applications/{company}-{role}/` (lowercase, hyphenated):

```
applications/
  STATUS.md                 # cross-application tracker (local)
  acme-senior-ux-researcher/
    job-description.md
    jd-analysis.md
    resume.md
    resume-change-log.md
    cover-letter.md
    cover-letter-requirement-mapping.md
    interview-prep.md
    notes.md
```

See `examples/acme-senior-ux-researcher/` for a fictional walkthrough.

## Status tracker

Maintain `applications/STATUS.md` locally:

`Drafting` → `Ready to submit` → `Submitted` → `Screen` → `Interview` → `Offer` / `Rejected` / `Withdrawn`

## Recommended setup (Windows)

Keep your **active working copy** outside OneDrive, iCloud, Dropbox, and other cloud-sync folders. Git stores thousands of small files in `.git/`; sync clients can lock files, slow commits, and create conflict copies.

### Where things live

| Location | What |
|----------|------|
| `C:\Dev\Job-Applications` (or similar) | Active repo — open this folder in Cursor |
| GitHub | Public framework (rules, scripts, examples) |
| Local disk only | Private gitignored data: `applications/`, `base-resume.md`, `portfolio/`, PDFs |

Any non-synced path works (`C:\Dev`, `C:\Users\You\Projects`, etc.). `C:\Dev` is a common convention.

### Why not OneDrive?

- `.git/` sync conflicts and index corruption risk
- Gitignored private files (resume PII, applications) still sync to the cloud unless you exclude the folder
- Slower PDF export and Cursor indexing

Use GitHub for framework backup. Optionally back up exported PDFs to OneDrive manually if you want a cloud copy of submissions.

### Move checklist (from OneDrive or another synced folder)

Use this when relocating an existing repo to `C:\Dev\Job-Applications`:

```
- [ ] 1. Commit or stash any uncommitted changes in the current repo
- [ ] 2. Create destination: mkdir C:\Dev
- [ ] 3. Copy the entire repo folder to C:\Dev\Job-Applications
       (or git clone from GitHub, then copy gitignored files — see step 5)
- [ ] 4. Open C:\Dev\Job-Applications in Cursor (File → Open Folder)
- [ ] 5. Verify gitignored private files copied over:
       - base-resume.md
       - applications/ (all company folders, STATUS.md)
       - portfolio/projects-index.md
       - portfolio/case-studies.md
       - any *.pdf exports you need
- [ ] 6. Smoke test:
       - git status
       - .\scripts\export-pdf.ps1 -InputFile applications\{company}-{role}\resume.md
- [ ] 7. Confirm GitHub remote: git remote -v
- [ ] 8. Pause OneDrive sync on the old path, or delete the old copy after verifying
```

**If you clone fresh** instead of copying, git will not bring gitignored files. You must copy `applications/`, `base-resume.md`, and `portfolio/` from the old location manually.

**If the repo has no remote yet**, copy the folder as-is (step 3) rather than cloning.

## License

MIT — use and adapt freely. Do not commit personal application data to this public repo.
