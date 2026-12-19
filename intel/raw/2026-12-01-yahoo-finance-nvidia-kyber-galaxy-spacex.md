---
type: intel
tags: [sdc, intel/raw, player/nvidia, player/spacex, hardware/gpu, space/orbital-compute]
source: Yahoo Finance
url: https://finance.yahoo.com/technology/article/nvidia-debuts-space-based-ai-server-for-orbital-data-centers-at-gtc-dc-event-100000888.html
author: Yahoo Finance technology desk
published: 2026-12-01
captured: 2026-12-19
primary: none opened — Nvidia newsroom item not located; SpaceNews (2026-12-01) and DCD versions paywalled / 403
---
# Yahoo Finance — Nvidia debuts "Kyber Galaxy", an orbital AI rack designed with SpaceX (GTC DC)

## Reported (what the source says)
- **Kyber Galaxy**: an AI data-centre rack for orbital data centres, announced at GTC DC
  (2026-12-01); a shrunken version of the terrestrial **Vera Rubin NVL72** *(reported)*.
- Nvidia's datacentre lead: "about **one-third the size** of a standard NVL72 rack" with "**the same
  power and capabilities**"; redesign covered the compute tray, interconnect, and power distribution
  *(reported, company claim)*.
- "Designed in partnership with SpaceX"; **launches begin in 2027** *(reported)*.
- **No GPU count, kW rating or mass** given *(reported)*.

## Primary (what the underlying paper / filing says — where it differs)
- Not opened. March 2026 GTC positioned the Rubin "Space-1" module for **late 2028**
  ([[intel/raw/2026-03-17-theregister-nvidia-vera-rubin-space-1]]) and listed Starcloud, Cowboy, Axiom,
  Kepler, Planet and Sophia as partners — **SpaceX was not among them**; Kyber Galaxy is a separate,
  rack-scale product tied to SpaceX.

## Derived (our arithmetic — formula shown)
- "Same power" as an NVL72 in one-third the volume means ~3× volumetric power density (1 ÷ ⅓); the
  heat still has to be radiated — at the vault's 0.95–2.5 m²/kW range
  ([[intel/wiki/orbital-compute-physical-constraints]] §2), every 100 kW needs **95–250 m²** of radiator
  regardless of rack size (100 × 0.95; 100 × 2.5). NVL72 power is not given by the source; 100 kW is an
  illustrative unit.

## Relevance to the Entrant
- The GPU vendor now ships a SpaceX-specific orbital rack: tier A is vertically closing around
  SpaceX + Nvidia. The kW-class EO edge (Jetson/Orin, IGX Thor) remains an open, multi-vendor layer —
  where the Entrant buys.

## Promote to
- [[intel/wiki/orbital-data-center-landscape]]
