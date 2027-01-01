---
type: intel
tags: [sdc, intel/raw, regulation/fcc, player/starcloud, space/orbital-compute, space/debris]
source: FCC Space Bureau — Memorandum Opinion and Order and Authorization DA 26-1400 (PDF, opened)
url: https://docs.fcc.gov/public/attachments/DA-26-1400A1.pdf
author: FCC Space Bureau (delegated authority)
published: 2026-12-31
captured: 2027-01-01
primary: this order (opened; 8-page PDF)
---
# FCC — Starcloud 88,000-satellite orbital data-centre system granted with conditions (DA 26-1400)

## Reported (what the source says)
- Adopted and released **2026-12-31**, effective on release; ICFS file **SAT-LOA-20260202-00073**
  (filed 2026-02-04, accepted for filing 2026-03-13), call sign S00803 *(primary)*.
- Authorises up to **88,000 NGSO satellites** "to operate as a distributed data center in space", in
  five 50 km shells between **600 and 850 km**, sun-synchronous: 615–625 km, 650–670 km, 700–720 km,
  730–750 km, 810–850 km (97.9–98.9°) *(primary)*.
- Routing relies "nearly exclusively on optical links"; radio limited to **backup and emergency Ka-band
  TT&C** (18.8–19.3 GHz down / 28.6–29.1 GHz up) on an unprotected, non-interference basis; Starcloud
  estimates no more than **200 satellites** would use Ka-band at any one time, and commits to de-orbit
  satellites that cannot restore optical connectivity *(primary)*.
- **Debris:** the application meets existing debris rules and seeks no debris waiver; the Bureau declines
  to impose additional conditions. Unlike the SpaceX Starmind grant, **no altitude band is deferred**
  *(primary; comparison with [[intel/raw/2026-11-25-fcc-spacex-starmind-odc-grant]])*.
- **New condition:** Starcloud must report "as soon as practicable" any issue preventing a satellite from
  holding, raising or lowering its orbit — imposed "out of an abundance of caution following anomalies on
  Starcloud's experimental satellite, Starcloud-1", which Starcloud has committed to rectify (letter of
  2026-12-21); anomaly not described *(primary)*.
- **Semi-annual reports** (by 1 Jan and 1 Jul): conjunctions and manoeuvres, satellites removed,
  re-entered, launched, and using Ka-band *(primary)*.
- **Waivers granted:** processing-round rules, **surety bond** (s. 25.165), and the Part 25 milestones
  replaced by the Part 100 schedule: **1 satellite by 2033-12-30; 10% by 2035-12-30; 50% by
  2038-12-30; all by 2040-12-30**. Licence term 15 years from the first satellite in operation
  *(primary)*.
- **NEPA:** no further environmental review, relying on the October 2026 NEPA Order (FCC 26-64,
  rel. 2026-10-01, paras 62–69) and the Starmind order; a petition by DarkSky International,
  Environment America and PEER for a programmatic EIS on orbital data-centre applications is
  **denied**; a consolidated petition for reconsideration, stay and cumulative orbital-safety review
  filed by an individual is **denied** *(primary)*.
- Commenters on debris/astronomy include the American Astronomical Society, Viasat and the Center for
  Space Environmentalism; Starcloud committed to coordinate with the NSF on astronomy *(primary)*.
- No per-satellite power, mass or compute figure appears in the order *(primary)*.

## Primary (what the underlying paper / filing says — where it differs)
- This is the primary. Press summaries (snippet, not opened) describe it as a "Report and Order"; it is a
  Bureau-level Memorandum Opinion and Order and Authorization.
- The consolidated orbital-safety petition (filed 2026-12-11) lists **five** ICFS data-centre files:
  SAT-LOA-20260108-00016 (SpaceX Starmind), -20260202-00073 (Starcloud), -20260310-00118,
  -20260323-00135 and **-20260624-00251** *(primary)*. WilmerHale counted four accepted for review on
  2026-10-01 ([[intel/raw/2026-10-01-wilmerhale-orbital-data-centers-legal-reality]]); the fifth file,
  dated 2026-06-24, is not identified in the order.

## Derived (our arithmetic — formula shown)
- Milestone counts: 10% = 8,800 satellites by 2035-12; 50% = 44,000 by 2038-12 → implied
  (44,000 − 8,800) ÷ 3 ≈ **11,700 satellites/yr** between the two milestones.
- Licensed share of the four FCC-accepted data-centre applications: (1,000,000 + 88,000) ÷ 1,239,600 =
  **88%** (was 81% after Starmind alone).
- Satellites flown by Starcloud as of the order: 1 (Starcloud-1) vs 88,000 authorised → ratio 1 : 88,000.

## Relevance to the Entrant
- The two largest GW-class applicants now both hold conditioned US licences on the same **2033–2040
  clock**, with no surety bond behind either. Licences are not the constraint; launch and flown hardware
  are ([[intel/wiki/orbital-compute-launch-economics]]).
- The first regulatory reference to an on-orbit anomaly of a flown COTS-GPU satellite (Starcloud-1) is a
  manoeuvrability condition — the reliability question the Entrant's kW node will also be asked.

## Promote to
- [[intel/wiki/orbital-data-center-landscape]]
