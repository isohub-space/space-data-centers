---
type: intel
tags: [sdc, intel/raw, eo/edge, player/nvidia, tech/software]
source: NVIDIA Blog
url: https://blogs.nvidia.com/blog/geonemo/
author: NVIDIA
published: 2026-12-01
captured: 2027-01-01
primary: this blog post (company primary; no documentation, licence or benchmarks opened)
---
# NVIDIA GeoNeMo — open toolkit for geospatial agents "from Earth to orbit"

## Reported (what the source says)
- **GeoNeMo**: open toolkit to build geospatial foundation models and agents across ground and orbit —
  agent skills/tools, **cuGeo** and **cuRF** libraries (geospatial and radar processing), a reference
  design, model-tuning tools.
- Pitched for agents "that run on satellites" for time-critical missions (wildfire detection, disaster
  response); states that observation-to-insight workflows today take **hours or days**.
- Onboard hardware named: **Jetson** edge platform (used by Loft Orbital and Aethero); no Jetson model,
  satellite or flight named.
- Partners/users named: Esri (co-engineering), AWS, Cesium, Leidos, MITRE, NCSA, **Planet Labs**, Loft
  Orbital, Aethero, Array Labs, Wherobots and others, plus US universities. **No European organisation
  is identified.**
- Search relays (snippet, not opened) place it within an NVIDIA "Space Computing Platform" = Kyber
  Galaxy (in-space inference) + Jetson (onboard) + GeoNeMo (software), announced at GTC Washington.

## Primary (what the underlying paper / filing says — where it differs)
- The post itself does not mention Kyber Galaxy; the three-part platform framing comes from NVIDIA's
  platform page (snippet, not opened). No speed-up, latency, TOPS or wattage figures; licence terms not
  given.

## Derived (our arithmetic — formula shown)
- None — no figures.

## Relevance to the Entrant
- The dominant GPU vendor now ships a free **software layer for onboard EO agents** — it commoditises the
  "platform" part of an in-orbit processing offer and raises the bar to EO-specific models, validated
  outputs and a European sovereign anchor ([[intel/wiki/eo-edge-compute-value-chain]]).

## Promote to
- [[intel/wiki/eo-edge-compute-value-chain]]
- [[intel/wiki/orbital-data-center-landscape]]
