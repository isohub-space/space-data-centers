---
type: intel
tags: [sdc, intel/raw, regulation/fcc, player/spacex, space/orbital-compute, space/debris]
source: FCC Space Bureau — Order and Authorization DA 26-1273 (text version of the order)
url: https://docs.fcc.gov/public/attachments/DA-26-1273A1.txt
author: FCC Space Bureau (delegated authority)
published: 2026-11-25
captured: 2026-12-19
primary: this order (opened; text version — the PDF was fetched but not machine-readable here)
---
# FCC — SpaceX "Starmind" orbital data-centre system granted in part, deferred in part (DA 26-1273)

## Reported (what the source says)
- Adopted and released **2026-11-25**, effective on release; ICFS file **SAT-LOA-20260108-00016**,
  call sign S00798; system name "SpaceX Orbital Data Center System (Starmind)" *(primary)*.
- Authorises up to **1,000,000 NGSO satellites** in 50 km-wide shells between **500 and 1,002 km**,
  30° and sun-synchronous inclinations. Nominal bands from SpaceX's 2026-05-29 letter: 550–568 km
  (26–32°), 565–585 km (97.7°), 686–718 km (30°), 707–744 km (97.2°), 946–978 km (30°), 967–1,002 km
  (99.4°) *(primary)*.
- Primary communications are **optical links** (to Starlink); radio limited to Ka-band TT&C on an
  unprotected, non-interference basis, 18.8–19.3 GHz down / 28.6–29.1 GHz up *(primary)*.
- **Debris:** the plan complies for satellites **below 600 km**; before deploying any Starmind satellite
  **above 600 km** SpaceX must file a modification with its final debris-mitigation plan. The request
  to dispose of satellites to Earth-disposal or heliocentric orbits instead of re-entry is **deferred**
  *(primary)*.
- **Milestones** (Part 100 schedule applied by waiver): 1 satellite by 2033-11-25; 10% by 2035-11-25;
  50% by 2038-11-25; remainder by 2040-11-25. Licence term 15 years from the first satellite in
  operation *(primary)*.
- **NEPA:** relies on the Commission's **October 2026 NEPA Order (FCC 26-64)**, which concluded that
  Commission-licensed space operations are not a major Federal action (extraterritorial); re-entry
  concerns called speculative; launch effects left to the FAA *(primary)*.
- Petitions to deny from Viasat, Kuiper Systems (Amazon Leo) and the American Astronomical Society
  **denied** *(primary)*.
- No per-satellite power or mass appears in the order *(primary)*.

## Primary (what the underlying paper / filing says — where it differs)
- This is the primary. Internal inconsistency: the grant gives the filing date as 2026-01-30, the
  background section as 2026-01-20.
- Press summaries ("FCC approves 1 million data-centre satellites") omit that **four of six nominal
  altitude bands are above 600 km** and cannot be deployed until a further modification is approved,
  and that the first-satellite milestone is **2033**, not 2027.

## Derived (our arithmetic — formula shown)
- Share of nominal altitude bands deployable on this grant alone: 2 of 6 = **33%** (bands below 600 km).
- Implied deployment rate to meet the 10% milestone: 100,000 satellites between 2033-11 and 2035-11 =
  **~50,000 satellites/yr** (100,000 ÷ 2). The 50% milestone needs 400,000 more in 3 years ≈
  **133,000/yr** (400,000 ÷ 3).
- Of the 1,239,600 satellites in the four FCC-accepted data-centre applications
  ([[intel/raw/2026-10-01-wilmerhale-orbital-data-centers-legal-reality]]), **81%** now hold a
  (conditioned) licence (1,000,000 ÷ 1,239,600).

## Relevance to the Entrant
- The regulatory door for GW-class orbital compute is now open in the US, on a **2033–2040 milestone
  clock** — the licence does not change the launch-capacity arithmetic in
  [[intel/wiki/orbital-compute-launch-economics]].
- The FCC's NEPA position (FCC 26-64) removes one US environmental hurdle; the European route runs
  through the EU Space Act instead. Debris disposal is the condition the FCC did **not** wave through —
  a small, low-altitude, re-entering EO node sits on the easy side of that line.

## Promote to
- [[intel/wiki/orbital-data-center-landscape]]
- [[intel/wiki/orbital-compute-physical-constraints]]
