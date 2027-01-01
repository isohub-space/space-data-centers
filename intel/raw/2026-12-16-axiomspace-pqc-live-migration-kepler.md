---
type: intel
tags: [sdc, intel/raw, player/axiom-space, player/kepler, space/orbital-compute, security/pqc]
source: Axiom Space (press release)
url: https://www.axiomspace.com/release/axiom-space-demonstrates-post-quantum-encrypted-ai-workload-orchestration-and-live-migration-on-kepler-satellites
author: Axiom Space
published: 2026-12-16
captured: 2027-01-01
primary: this release (company primary; no technical paper or telemetry published)
---
# Axiom Space — post-quantum-encrypted AI workload live-migrated between Kepler satellites

## Reported (what the source says)
- Axiom ran its in-house **post-quantum cryptography (PQC) and AI-workload orchestration software in
  orbit**, moving a **live, encrypted workload from one satellite to another without interruption**, on
  Kepler's optical data-relay network.
- Satellites establish keys directly with each other — no ground station or certificate authority —
  and a workload can move when its host has low power, overheats, loses its link or drifts out of
  position; handoffs do not wait for a ground contact window.
- Builds on the October milestone (ARC node-to-node and node-to-ground links; ground-based PQC demo —
  [[intel/raw/2026-10-06-axiomspace-arc-orbital-compute-pqc-update]]).
- **NOAA CRADA** signed: Axiom's orbital compute software to be deployed on NOAA's Near-Earth Orbit
  Network to assess compatibility with NOAA environmental satellites.
- Axiom is building an "orbital mesh" across constellations and compute platforms and **expects to
  deliver PQC orchestration and communication to customers in 2027**; cites the NEW HORIZON Act
  (commercial space-based cloud pilot) without claiming a role in it.

## Primary (what the underlying paper / filing says — where it differs)
- No primary beyond the release. **Not disclosed:** handoff time, data rate, workload size or model,
  number and identity of satellites, test duration, PQC algorithm, how "without interruption" was
  measured, prices, CRADA terms, named paying customers.
- Secondary coverage (snippet, not opened) stresses that a two-satellite handoff does not show
  network-scale migration.

## Derived (our arithmetic — formula shown)
- None — the release contains no figures.

## Relevance to the Entrant
- The only flying commercial ODC has moved from "links confirmed" to **workload mobility** — the pass-gap
  answer (migrate the job, not the data) that a single EO node cannot offer. The Entrant's
  differentiation cannot be "compute in orbit" alone; it has to be EO models and measured time-to-insight
  ([[intel/wiki/eo-edge-compute-value-chain]]).
- NOAA as a government software tenant is a template for a European institutional anchor (EUMETSAT/ESA).

## Promote to
- [[intel/wiki/orbital-data-center-landscape]]
- [[intel/wiki/eo-edge-compute-value-chain]]
