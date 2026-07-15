---
name: tailor-application
description: >-
  Tailors resume and cover letter for a specific application using jd-analysis
  and base-resume. Use when the user wants to tailor materials, customize a
  resume for a role, or prepare application documents.
disable-model-invocation: true
---

# Tailor Application

Produce a tailored resume and cover letter for one application.

## Inputs

Required — ask if missing:

- Application folder: `applications/{company}-{role}/`

Read in order:

1. `applications/{company}-{role}/jd-analysis.md` (or run `analyze-job-fit` first)
2. `applications/{company}-{role}/job-description.md`
3. `@base-resume.md`
4. `@portfolio/projects-index.md`
5. `@portfolio/case-studies.md`

## Workflow

```
- [ ] Step 1: Review gap analysis and priorities
- [ ] Step 2: Tailor resume
- [ ] Step 3: Write cover letter
- [ ] Step 4: Summarize changes and next steps
```

### Step 1: Review priorities

From `jd-analysis.md`, identify:

- Top 5 must-have requirements to address
- Missing keywords with existing evidence (surface these)
- True gaps to handle honestly in cover letter

### Step 2: Tailor resume

Start from `@base-resume.md`. Save to `applications/{company}-{role}/resume.md`.

**Rules:**

- Rewrite only bullets that need alignment; preserve truthful facts
- Bullet pattern: Problem → method → sample → insight → impact
- Use JD keywords naturally — no stuffing
- ATS-safe: no tables, columns, or icons
- Search `@portfolio/projects-index.md` to pick the best projects for this JD; pull narrative detail from `@portfolio/case-studies.md` when bullets are thin

Save change log separately to `resume-change-log.md` (not in `resume.md`):

```markdown
# Resume Change Log: [Company] — [Role]

- [Section/bullet]: [what changed and why, tied to JD requirement]
```

The resume file must start with `# [Candidate Name]` then the contact line. The PDF export script uses `title-block=false` and does not pass the name via metadata (which duplicates and garbles special characters on Windows).

### Step 3: Write cover letter

Save to `applications/{company}-{role}/cover-letter.md`.

**Structure:** 250–350 words, three paragraphs

1. Hook — company, product, or research challenge from JD
2. Evidence — two blocks mapped to top JD requirements
3. Close — interest in role + portfolio link (jfdarcy.com)

Save requirement mapping separately to `cover-letter-requirement-mapping.md` (not in `cover-letter.md`):

```markdown
# Requirement Mapping: [Company] — [Role]

- [JD requirement] → [evidence from resume, projects index, or case study]
- [JD requirement] → [evidence]
- [JD requirement] → [evidence]
```

**Tone:** Direct and specific. No generic praise. Never fabricate experience.

### Step 4: Summarize

Tell the user:

1. Key changes made and why
2. Gaps that could not be addressed in resume (cover letter framing used)
3. Export PDFs:
   - Resume: `.\scripts\export-pdf.ps1 -InputFile applications\{company}-{role}\resume.md`
   - Cover letter: `.\scripts\export-cover-letter-pdf.ps1 -InputFile applications\{company}-{role}\cover-letter.md`
4. Offer `prep-interview` when ready

## Rules

- Never fabricate tools, methods, projects, or outcomes
- If `jd-analysis.md` is missing, run gap analysis before tailoring
- Do not overwrite existing tailored files without showing diff or asking
