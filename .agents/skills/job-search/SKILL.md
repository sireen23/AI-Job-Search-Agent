---
name: job-search
description: Discover, verify, filter, and extract job
  opportunities using the candidate's search preferences
  and approved sources. Use when performing a job search.
---

# Job Search Skill

## Objective

Discover relevant job opportunities and produce
a structured list of candidates for further evaluation.

## Inputs

- context/preferences.md
- context/sources.md
- data/seen_jobs.json

## Required Tools

- Live web search
- Web page access

If live web search is unavailable, report the limitation
and do not fabricate results.

## Workflow

### Step 1: Load Context

- Read the search preferences.
- Read the approved search sources.
- Identify target roles, geographic restrictions,
  experience requirements, and exclusions.

### Step 2: Search for Opportunities

- Search all four target job categories.
- Construct search queries in Hebrew and English.
- Search across all three source categories:
  - Job platforms.
  - Recruitment companies.
  - Direct company career pages.
- Explore additional permitted sources.
- Do not stop searching after discovering 10 jobs.
- Record the sources searched and their accessibility.

### Step 3: Extract Job Information

For each discovered opportunity, extract:

- Job ID (if available)
- Job title
- Company
- Location
- Job category
- Experience requirements
- Employment type
- Work arrangement
- Publication date
- Discovery date
- Job URL
- Source
- Required qualifications
- Preferred qualifications

Mark unavailable information as unknown.
Never assume missing information.

### Step 4: Verify Job Listings

- Verify that the position is still open.
- Prefer the original employer listing.
- Check publication dates using reliable evidence.
- Distinguish publication dates from discovery dates.
- Do not treat reposting or indexing dates as confirmed
  original publication dates.
- Respect website access restrictions.

Classify each listing as:

- Verified recent: Published within the requested period.
- Date unverified: Open position with unknown or
  insufficiently verified publication date.
- Outdated: Published outside the requested period.
- Closed: No longer accepting applications.
- Availability unverified: Unable to confirm open status.

Exclude outdated and closed positions.
Keep date-unverified positions separately.
Do not present unverified availability as confirmed.

### Step 5: Apply Eligibility Filters

Apply the hard constraints from context/preferences.md.

- Exclude senior and management positions.
- Apply geographic restrictions and remote exceptions.
- Apply experience requirements.
- Exclude unrelated job categories.

Do not reject jobs based on individual candidate
skill gaps. Personal qualification matching belongs
to the job-matching skill.

### Step 6: Remove Duplicates

- Compare company, job title, location, and job ID.
- Identify duplicate listings across different sources.
- Prefer original employer listings.
- Retain distinct vacancies with different job IDs.
- Job IDs from different platforms may refer to
  the same vacancy. Do not rely solely on job IDs
  when identifying duplicates.
  - Read data/seen_jobs.json.
- Exclude previously recommended jobs.
- Compare job IDs, URLs, company, title and location.
- Do not modify the history file during discovery.

## Output

Return:

1. Verified recent job opportunities.
2. Opportunities with unverified publication dates.
3. Opportunities with unverified availability.
4. Sources searched and accessibility status.
5. Excluded opportunities and exclusion reasons.
6. Search limitations.

Use consistent fields for every job.

Do not rank jobs against the candidate's technical
qualifications.

## Do not apply to jobs or disclose personal candidate data.
