---
name: skill-gap-analysis
description: Analyze historical job qualification gaps,
  identify frequently requested missing technical skills,
  and recommend weekly learning priorities.
---

# Skill Gap Analysis

## Inputs

- data/skills_history.json
- context/profile.md
- context/preferences.md

## Workflow

### Step 1: Load Data

- Read the skill gap history.
- Select jobs evaluated during the last 7 days.
- Count each unique vacancy only once.
- Include all evaluated jobs regardless of match score.
- Report insufficient data when applicable.

### Step 2: Analyze Missing Skills

- Normalize equivalent technology names.
- Count how many unique jobs require each missing skill.
- Separate mandatory and preferred skills.
- Analyze each job category separately.
- Exclude skills already acquired according to profile.md.

### Step 3: Calculate Frequency

Frequency = jobs requiring the missing skill /
total unique jobs evaluated × 100.

Use the relevant category total when calculating
category-specific frequencies.

### Step 4: Prioritize Learning

Consider:

- Frequency across evaluated jobs.
- Mandatory versus preferred requirements.
- Candidate's career priorities.
- Candidate's existing knowledge.

Recommend up to 5 technical skills to learn next.

## Output

- Analysis period.
- Total unique jobs evaluated.
- Top 10 missing technical skills.
- Mandatory and preferred requirement counts.
- Skill gaps by job category.
- Top 5 learning priorities with brief explanations.

Do not invent statistics.
Do not present the results as statistics for the
entire high-tech market.
Do not modify the candidate profile or history.
