---
type: intel
tags: [sdc, intel/raw, space/orbital-compute, tech/constellation-design, tech/radiation, literature/arxiv]
source: arXiv (math.OC) — KAIST and Sejong University, 4 authors
url: https://arxiv.org/abs/2612.22339
author: 4 authors (KAIST, Sejong University)
published: 2026-12-14
captured: 2027-01-01
primary: this preprint (v1 2026-12-14, v2 2026-12-18; abstract and HTML full text opened, first ~70% read)
---
# Joint Constellation Design for a Dual-Layer Orbital Data Center Providing LLM Inference Services

## Reported (what the source says)
- Jointly designs a **Walker-Delta relay layer** and a **single dawn-dusk SSO computing plane** for LLM
  inference, as a multi-objective MILP coupling orbit geometry, constellation size, time-dependent
  routing and workload allocation; a relaxation gives a lower bound *(primary)*.
- Abstract: in a one-year case study the dual layer meets full modelled demand and the mean-latency
  requirement; at baseline weights its **deployment cost index is 37.65% lower** than a Walker-Delta-only
  design, at **+0.154 s** mean end-to-end latency *(primary)*.
- Assumptions: each computing satellite carries **2 × H100 SXM 80 GB**, one Llama 3.2 3B copy per GPU,
  no batching; compute allocation **32.61 kg and 2,550 W** (DGX H100 scaled by 2/8) *(primary)*.
- **Radiation:** annual dose limit ≈ 1.195 krad(Si) (AE8/AP8, SHIELDOSE-2); ≈ **4 mm Al** shielding at
  870 km (5 mm at the reference limit); **33–93 spare satellites** for single-event losses depending on
  scenario; satellite allocated mass ≈ **572 kg** *(primary)*.
- Full-demand design: compute plane at **870 km, 3,400 operational satellites**; relay at 2,000 km,
  **135 satellites** (15 × 9, 100°); **215 Falcon 9-class launches** (200 compute + 15 relay, 17 compute
  satellites per launch); mean latency **4.72 s** vs ≤ 5 s requirement *(primary)*.
- Demand: **3,000 requests/s** over 74 ground sites, 512 in / 256 out tokens; GPU service time 1.7 s,
  utilisation capped at 75% *(primary)*.
- Cost is a dimensionless index; **no $/kg or $ figure** is given *(primary)*.

## Primary (what the underlying paper / filing says — where it differs)
- This is the primary; no press coverage found. The last ~30% of the HTML (comparison section) was not
  read, so the setup behind the 37.65% figure is taken from the abstract only.

## Derived (our arithmetic — formula shown)
- Specific mass on a compute-power basis: 572 kg ÷ 2.55 kW ≈ **224 kg/kW** — about 4× the top of the
  5–59 kg/kW range in [[intel/wiki/orbital-compute-physical-constraints]]; bus power is not given, so this
  is an upper bound on the whole-satellite figure.
- Fleet compute: 3,400 × 2 = 6,800 H100s ≈ 3,400 × 2.55 kW ≈ **8.7 MW** of compute allocation, serving a
  3-billion-parameter model — 215 launches for < 10 MW.
- Throughput check: 6,800 GPUs × 0.75 ÷ 1.7 s ≈ **3,000 requests/s**, matching the demand (consistent).

## Relevance to the Entrant
- An independent academic design lands at **~0.2 t per kW** and 215 launches for under 10 MW of
  inference — another data point that GW-class general inference does not close on today's launchers,
  while a single kW-class EO node is one rideshare slot.
- Radiation is treated as a spares-and-shielding budget (4 mm Al, tens of spare satellites), not a
  show-stopper for COTS H100s — consistent with the inference-tolerates-faults line in the constraints
  note.

## Promote to
- [[intel/wiki/orbital-compute-physical-constraints]]
