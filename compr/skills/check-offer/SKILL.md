---
name: check-offer
description: Decide whether an asking price or a proposed offer works for a property, using a Compr underwrite. Use when the user names a price and asks if the numbers work, what the spread is, or what to offer.
---

# Check an offer against the numbers

1. Get the address (street, city, state, zip) and the price being tested.
2. If the team already has a report, `search` the address and `fetch` it. Otherwise run
   `underwrite_address` once (see the underwrite-deal skill).
3. Compare the price with `max_offer` and with each entry in `exit_offers`.

## What to say

- State the gap: the price minus the max offer, as a number and as a share of ARV.
- Name which exits still work at that price (offer at or above the price) and which do not.
- If the price is above every exit, say the deal does not work at that price and give the
  highest exit offer as the counter.
- If `needs_review` is true, say the engine wants a person to check it before any offer
  goes out, and list the review reasons.
- Give the report link.

Use the engine's figures as they are. Do not adjust ARV, rehab or the offer yourself; if the
user believes a figure is wrong, point them at the report where it can be edited and re-run.
