---
type: intel
tags: [sdc, intel/raw, literature/arxiv, edge/eo, market/europe, market/nordic, hardware/fpga]
source: arXiv (eess.IV) — NTNU, Department of Electronic Systems, Trondheim
url: https://arxiv.org/abs/2612.22104
author: six authors, NTNU Department of Electronic Systems (Norwegian University of Science and Technology)
published: 2026-12-14
captured: 2026-12-19
primary: this preprint (abstract and full HTML v1 opened; last ~7% of the HTML not read)
---
# arXiv — Onboard Georeferencing on a CubeSat: In-Orbit Demonstration Enabling Location-Aware Data Reduction (HYPSO-2)

## Reported (what the source says)
- **In-orbit demonstration on HYPSO-2** (NTNU), SSO ~570 km (as of Nov 2026); 120-band hyperspectral
  pushbroom + RGB camera; **Zynq-7030** (dual Cortex-A9 @ 667 MHz + FPGA, 1 GB DDR3) *(primary)*.
- **Measured X-band effective downlink 4 Mbit/s** during the campaign *(primary)*.
- Campaign **2026-11-12 → 2026-11-25**; anomaly detection active 12–17 Nov, island tracking throughout
  *(primary)*.
- Pipeline: FPGA 1D-CNN labels sea/land/cloud → direct georeferencing → indirect correction (MEGSSI or
  contour matching) → crop to region of interest → CCSDS-123 compression *(primary)*.
- Georeferencing RMSE over 20 captures: **16.65 px** (direct, commanded attitude) → **0.59 px**
  (MEGSSI) / **0.94 px** (contour) — sub-pixel *(primary)*.
- **Full onboard pipeline 28.40 s mean** (σ 1.97, range 25.89–32.85 s): CNN 8.14 s, direct georef
  2.89 s, MEGSSI 9.60 s, contour 7.78 s *(primary)*.
- Data reduction, in orbit: Frying Pan Shoals 2026-11-13 **81.1 → 1.21 MB (98.5%)**; 2026-11-14
  67.2 → 1.18 MB (98.2%); Barbados 61.1 → 1.79 MB (97.1%); Hawaiian Islands 84.0 → 4.90 MB (94.2%).
  Ground-tested set: 909.7 → 43.2 MB (95.3%) over 12 captures *(primary)*.
- CCSDS-123 compression of a full cube ≈ **0.19 s on FPGA vs ≈ 400 s in software** on the CPU
  *(primary)*.
- No power figures reported *(primary)*.

## Primary (what the underlying paper / filing says — where it differs)
- The abstract's "up to 98.5%" is the **best single capture** (region = 1.63% of the image); the in-orbit
  range is 94.2–98.5%. Reduction is a **crop of the pixels** (the region of interest is still delivered
  as imagery), not a decision-only output.

## Derived (our arithmetic — formula shown)
- Downlink time per capture at 4 Mbit/s: full 81.1 MB × 8 ÷ 4 = **162 s**; cropped 1.21 MB × 8 ÷ 4 =
  **2.4 s**. With passes of 120–600 s, a full cube can take more than one pass; a crop fits dozens per pass.
- Onboard latency added (28.4 s) vs downlink saved (162 − 2.4 ≈ 160 s): processing **pays for itself
  ~5.6×** in link time on that capture (160 ÷ 28.4).
- FPGA vs CPU compression speed-up: 400 ÷ 0.19 ≈ **2,100×**.

## Relevance to the Entrant
- A **Nordic, measured, in-orbit** data point in the "deliver the pixels, smarter" mode: 94–98.5% fewer
  bytes **while still delivering imagery** of the region of interest — stronger than the 40–60% the
  vault had as the honest range for pixel-preserving modes, but only for **small, geolocated AOIs**
  (1–8% of the frame). Georeferencing accuracy is the enabler.
- The 4 Mbit/s measured link on a research CubeSat is the bottleneck in its purest form; NTNU is a
  plausible Nordic research partner and test platform.

## Promote to
- [[intel/wiki/eo-edge-compute-value-chain]]
