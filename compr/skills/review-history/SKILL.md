---
name: review-history
description: Find and open the team's past Compr reports. Use when the user asks what has been run, wants a report for an address or zip, or wants to compare recent deals.
---

# Review past reports

Both tools are read-only and use no quota.

1. `search` takes one `query`: an address, a street name, a city, a zip, a state, or a report id.
   It returns the newest matching reports with the ARV and max offer in each title.
2. `fetch` takes the `id` of one result and returns the report: property facts, ARV with range,
   rehab estimate, max offer, offer per exit, confidence and review reasons, red flags, and the
   comparable sales behind the ARV.

## Presenting a list

A short table: address, ARV, max offer, condition grade, review needed. Newest first.

## Presenting one report

Lead with the max offer and ARV, then rehab, then the exits, then confidence and flags, then
the comps (address, sale price, sale date, sqft, distance, adjusted price, whether it counted
toward ARV). End with the report link.

If nothing matches, say so and offer to run a new underwrite.
