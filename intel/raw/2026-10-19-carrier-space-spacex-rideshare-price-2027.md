---
type: intel
tags: [sdc, intel/raw, space/launch, launch/rideshare, timeseries]
source: Carrier Space (launch-brokerage blog) — figures sourced to SpaceX's rideshare booking-tool price API
url: https://carrier-space.com/news/spacex-rideshare-price-per-kg-by-year
author: Carrier Space (no byline shown)
published: 2026-10-19
captured: 2026-12-19
primary: SpaceX rideshare price configuration, https://api-rideshare.spacex.com/api/v2/price (opened 2026-12-19)
---
# Carrier Space — SpaceX rideshare price per kg by year, 2023–2027

## Reported (what the source says)
- SpaceX publishes one price per kg per year in its booking tool: **2023 $5,500 · 2027 $7,500**, rising
  $500/yr *(reported)*; 2024–2026 = $6,000 / $6,500 / $7,000 by that sequence.
- Minimum billed mass: quarter plate 50 kg, half 100 kg, full 200 kg, XL 300 kg → at 2027 prices
  **$375,000** (50 kg) and $750,000 (100 kg) minimum *(reported)*.
- Price year: launch-year price applies unless paid up front, in which case the payment year's price
  applies (the article's intro and body disagree on this) *(reported)*.

## Primary (what the underlying paper / filing says — where it differs)
- The SpaceX price API (opened 2026-12-19) lists per-kg values **550,000 / 600,000 / 650,000 /
  700,000 / 750,000 for 2023–2027** — read as **US cents** per kg, i.e. **$5,500 → $7,500/kg**; the
  unit is not labelled in the API, so the cents reading is ours, consistent with the vault's 2026 value
  of $7,000/kg ([[intel/raw/2026-02-27-newspaceeconomy-rideshare-pricing-2026]]) *(primary)*.
- Plate minima 50/100/200/300 kg and maxima 300/452/831/831 kg; **no orbit-specific surcharge** field
  *(primary)*.
- Search snippets (not opened — 403) report a 2026-11-24 change: SpaceX moving rideshare sales to a
  **wholesale model via intermediaries**, and no reservations taken for launches after 2028 (snippet,
  not opened).

## Derived (our arithmetic — formula shown)
- 2026 → 2027: (7,500 − 7,000) ÷ 7,000 = **+7.1%**.
- 2019 → 2027: 7,500 ÷ 5,000 = **+50%** in 8 years ≈ 5.2%/yr (1.5^(1/8) − 1).
- 50 kg EO node at 2027 list: 50 × 7,500 = **$375k**; 150 kg node: **$1.125M**.

## Relevance to the Entrant
- Small-payload price keeps rising while the heavy-lift narrative promises $200/kg. The Entrant's
  launch line should be budgeted at ≥ $7,500/kg for 2027 flights, and a broker margin on top if the
  wholesale shift is confirmed.

## Promote to
- [[intel/wiki/orbital-compute-launch-economics]]
- [[intel/wiki/indicators]]
