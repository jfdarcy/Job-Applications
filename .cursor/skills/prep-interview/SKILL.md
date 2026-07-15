---
name: prep-interview
description: >-
  Generates UX research interview prep — likely questions, STAR answer outlines,
  questions to ask, and a practice case. Use when the user has an interview,
  wants interview prep, or asks for STAR stories for a role.
disable-model-invocation: true
---

# Prep Interview

Generate interview preparation for a specific application.

## Inputs

Required — ask if missing:

- Application folder: `applications/{company}-{role}/`

Read in order:

1. `applications/{company}-{role}/job-description.md` or `jd-analysis.md`
2. `applications/{company}-{role}/resume.md` (tailored, if exists)
3. `@portfolio/projects-index.md`
4. `@portfolio/case-studies.md`
5. `@base-resume.md` (fallback if no tailored resume)

## Workflow

```
- [ ] Step 1: Extract role priorities from JD/analysis
- [ ] Step 2: Generate likely questions
- [ ] Step 3: Build STAR outlines from real evidence
- [ ] Step 4: Add questions to ask and practice case
- [ ] Step 5: Save and update notes
```

### Step 1: Role priorities

From JD and analysis, note emphasis on:

- Methods (usability testing, mixed methods, surveys, etc.)
- Tools and domain (B2B SaaS, enterprise, accessibility)
- Soft skills (stakeholder influence, ambiguity, research ops)
- Seniority (lead, strategic, portfolio depth)

### Step 2: Likely questions

Generate 8–10 questions covering:

- Methods and mixed-methods tradeoffs
- Stakeholder influence and communicating insights
- Research in agile / cross-functional teams
- Handling ambiguity and scoping studies
- Ethics, accessibility, inclusive research
- Portfolio / case study walkthrough
- Role-specific items from the JD

### Step 3: STAR outlines

For 4–5 top question themes, write STAR outlines using resume, projects index, and case study facts only:

- **Situation** — from real project context
- **Task** — your responsibility
- **Action** — methods, collaboration, decisions
- **Result** — impact, quantified where possible

Use `[Project X]` placeholder only when evidence is genuinely missing.

### Step 4: Questions to ask + practice case

**5 questions for the candidate to ask** — tied to team, methods, or product challenges from the JD.

**1 practice case** — e.g. "How would you evaluate [feature] for [user segment]?"

Include approach outline: research goal, methods, stakeholders, timeline, deliverables.

### Step 5: Save

Write to `applications/{company}-{role}/interview-prep.md`:

```markdown
# Interview Prep: [Company] — [Role]

## Role Priorities

- [priority from JD]

## Likely Questions

1. [question]
   ...

## STAR Answer Outlines

### [Theme]

- **Situation:** [from resume/portfolio]
- **Task:** [your responsibility]
- **Action:** [methods, collaboration, decisions]
- **Result:** [impact]

## Questions to Ask the Interviewer

1. [question]
   ...

## Practice Case

**Prompt:** [scenario]

**Approach outline:**
- [research goal]
- [methods and rationale]
- [stakeholders and timeline]
- [deliverables]
```

Update `notes.md` timeline with "Interview prep created" and interview date if provided.

## Rules

- Never fabricate projects or outcomes
- STAR outlines must cite real resume/portfolio evidence
- Use `@portfolio/projects-index.md` to find relevant projects; expand with `@portfolio/case-studies.md` for depth
- Keep language direct — no filler
