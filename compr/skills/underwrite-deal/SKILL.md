---
name: underwrite-deal
description: Underwrite a US single-family property by address with Compr. Use when the user gives a property address and wants an ARV, a rehab estimate, a max offer, comps, or a go/no-go on a deal.
---

# Underwrite a deal

Use the Compr `underwrite_address` tool. It creates a new report and uses one run of the
workspace's monthly quota, so call it once per address.

## Before calling

1. You need all four parts: `street`, `city`, two-letter `state`, `zip`. If any is missing,
   ask the user. Never guess a zip or a city.
2. Photo links (`photos`) are optional but improve the condition grade. A listing link, a
   Google Drive or Dropbox folder, or direct image URLs all work.
3. If the user asks about an address the team may have run recently, call `search` first and
   offer the existing report; a re-run of the same address inside 30 days returns the saved one.

## Calling

Call `underwrite_address` once. Runs take under 60 seconds on most deals and up to 5 minutes
on heavy photo sets. Do not retry after a timeout: call `search` with the address instead,
and open the report with `fetch` if it is there.

## Reading the result

Report, in this order:

1. **Max offer** (`max_offer`) and the exit it assumes.
2. **ARV** with the low and high of the range.
3. **Rehab estimate** and the condition grade.
4. **Offer per exit** (`exit_offers`): wholesale, novation, listing, rehab, rental, brrrr.
5. **Confidence** and every review reason. If `needs_review` is true, say so plainly and name
   the reasons before any number.
6. **Red flags** from the photos, by severity.
7. The **report link** (`report_url`).

Round money to the nearest thousand in prose. Present the engine's numbers; do not
re-derive them.

## When the tool returns an error

The error text says what to do (missing field, plan or quota, engine busy). Repeat it to the
user in plain words. Do not invent a figure to fill the gap.
