---
name: job-matching
description: Evaluate discovered jobs against the candidate's
  profile and identify opportunities with at least 65%
  qualification compatibility.
---

# Job Matching Skill

## Objective

Select up to 10 job opportunities based on:

- 70% and above: Recommended.
- 65% to below 70%: Worth considering.
- Below 65%: Excluded.

## Inputs

- Output from the job-search skill
- context/profile.md
- context/preferences.md

## Workflow

### Step 1: Check Eligibility

- Respect all exclusions in preferences.md.
- Do not exclude jobs simply because their title
  does not contain "Junior".

### Step 2: Compare Requirements

Compare each job requirement with the candidate's profile.

Distinguish between:

- Hands-on experience.
- Currently learning.
- Theoretical knowledge.
- Project exposure only.
- Missing qualifications.

Never treat project exposure as hands-on experience.

### Step 3: Calculate Match Score

- Mandatory requirements have a weight of 2.
- Preferred requirements have a weight of 1.
- Fully matched requirements receive full credit.
- Partially matched requirements receive half credit.
- Missing or undocumented requirements receive no credit.

Match percentage = earned points / total possible points × 100.

Do not invent requirements or qualifications.
Clearly flag important mandatory qualification gaps.

### Step 4: Rank and Select

- Recommended: match score of 70% or higher.
- Worth considering: match score of at least 65%
  but below 70%.
- Exclude jobs scoring below 65%.
- Respect all hard constraints.
- Consider role priorities and geographic preferences.
- Return up to 10 jobs across both categories combined.
- Preserve publication and availability verification status.
- Keep unverified opportunities clearly separated.
- Return fewer jobs if insufficient matches exist.
- Do not round scores up to meet a threshold.

## Skill Gap Tracking

For every eligible job evaluated, regardless of its
match score, collect:

- Job ID, company, title, location and URL.
- Job category.
- Evaluation date.
- Match percentage.
- Publication and availability status.
- Missing or partially matched mandatory technical skills.
- Missing or partially matched preferred technical skills.

Rules:

- Include jobs scoring below 65%.
- Include jobs with no missing skills.
- Use consistent technology names.
- Separate mandatory and preferred skills.
- Exclude soft skills and years of experience
  from technical skill gap tracking.
- Do not invent missing skills.
- Do not modify the history file directly.

## Output

For each recommended job, provide:

- Job title
- Company
- Location
- Match percentage
- Matching qualifications
- Missing qualifications
- Verification status
- Recommendation explanation
- Application link
