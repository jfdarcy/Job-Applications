---
name: analyze-job-fit
description: >-
  Compares a job description against base-resume.md, portfolio projects index, and case studies.
  Identifies missing ATS keywords, tools, and methodologies to highlight.
  Use when the user pastes a JD, asks about job fit, gap analysis, keyword gaps,
  or whether they should apply.
disable-model-invocation: true
---

# Analyze Job Fit

End-to-end gap analysis between the candidate's materials and a job description.

## Inputs

1. Job description (pasted in chat or `applications/{company}-{role}/job-description.md`)
2. `@base-resume.md` — always read
3. `@portfolio/projects-index.md` — search for evidence beyond resume bullets (breadth)
4. `@portfolio/case-studies.md` — read for depth on flagship projects

## Workflow

```
- [ ] Step 1: Parse JD for requirements
- [ ] Step 2: Map requirements to resume/portfolio evidence
- [ ] Step 3: Identify gaps and highlight opportunities
- [ ] Step 4: Save analysis and recommend next steps
```

### Step 1: Parse JD

Extract and categorize:

- **Must-have** vs **nice-to-have** requirements
- **Methods** (e.g. usability testing, diary studies, mixed methods)
- **Tools** (e.g. Dovetail, UserTesting, Figma, Qualtrics)
- **Domain signals** (B2B SaaS, enterprise, accessibility, research ops)
- **Seniority signals** (lead, strategic, stakeholder influence)

### Step 2: Map evidence

For each requirement, search resume, projects index, and case studies for:

- Direct match (same keyword or equivalent experience)
- Partial match (related method/tool/domain — note transferable framing)
- No match (gap)

Do not invent qualifications. Search `@portfolio/projects-index.md` first when resume bullets are thin; use `@portfolio/case-studies.md` for narrative depth.

### Step 3: Output

Use this template:

```markdown
# JD Analysis: [Company] — [Role]

## Fit Summary

[2–3 sentences: overall fit, apply or hesitate, top strength]

## Keyword & Skills Map

| Requirement | Priority | Status (Match / Partial / Gap) | Evidence or Action |
|-------------|----------|-------------------------------|-------------------|
| [keyword/tool/method] | Must/Nice | Match/Partial/Gap | [resume bullet, projects index row, case study, or honest gap note] |

## Gaps to Address

### Missing keywords to highlight (if evidence exists)

- [keyword] → surface in [section/bullet] using [existing evidence]

### True gaps (no evidence)

| Gap | Severity | Mitigation |
|-----|----------|------------|
| [gap] | High/Medium/Low | [transferable skill, cover letter framing, or skip applying] |

## ATS Keywords

Exact phrases to mirror in tailored resume (no stuffing):

- [phrase 1]
- [phrase 2]

## Red Flags / Questions

- [item to verify before applying]

## Recommended Next Steps

1. [e.g. create applications/{company}-{role}/ and save this file]
2. [e.g. tailor resume bullets X and Y]
3. [e.g. address gap Z in cover letter]
```

### Step 4: Save

- If company/role is known: save to `applications/{company}-{role}/jd-analysis.md`
- If JD not yet saved: also create `job-description.md` in the same folder
- Ask user for company/role if not provided before saving

## Rules

- Never fabricate tools, methods, or experience
- Flag gaps honestly; distinguish "missing keyword" (have experience, wrong word) from "true gap" (no experience)
- Partial matches are valid — note how to frame them in resume or cover letter
- Follow project naming: `{company}-{role}` lowercase, hyphenated
