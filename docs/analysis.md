# Analysis - Contact Center Operations (Jun 10 - Dec 6, 2026)

*All figures computed from the synthetic dataset in `/data`. Targets: SL 80/20,
abandon < 5%, occupancy 75-85%, CSAT >= 4.2.*

## Headline
- **467,619 calls offered**, 446,366 handled over ~6 months across 5 queues and 42 agents.
- **Service level 78.2%** - 1.8 pts below the 80% target.
- **Abandon rate 4.5%** - inside the 5% target, but uneven across queues.
- **ASA 15.9s** against a 20s target. Speed to answer is healthy; the SL miss is a
  distribution problem (peaks), not a chronic staffing gap.
- **Occupancy 73%** - slightly below the 75-85% band: there is capacity to absorb peaks
  if schedules are re-aligned.
- **CSAT 4.25 / 5** and **FCR 78%** - quality is holding while volume grows.

## What the data says
1. **The 11:00 interval is the pressure point.** The day-of-week x interval heatmap
   shows offered volume peaking mid-morning (11:00) with a second, smaller peak around
   17:00-18:00. SL erosion concentrates in those windows rather than spread across the day.
2. **Abandonment is a front-line-queue problem.** Customer Care (4.9%), Technical
   Support (4.9%) and Billing (4.8%) carry nearly all abandonment; VIP Desk sits at 0.9%.
   Skills-based overflow routing from VIP/Retention to front-line queues during peaks
   is the cheapest fix.
3. **Volume is growing ~0.4% per week** while headcount is flat. Without action the SL
   gap widens; the trend line on page 1 is the early-warning.
4. **FCR and tenure move together.** Senior agents resolve more on first contact at a
   lower AHT - the agent scatter (AHT vs CSAT) shows the L1 cluster dragging both.

## Recommendations
- Re-stagger shifts so peak coverage lands 10:30-12:30 and 16:30-19:00; current
  occupancy of 73% says the hours exist.
- Introduce overflow routing to VIP/Retention agents above a 30s queue threshold.
- Coach the high-AHT / low-FCR quadrant (page 3 scatter) with call drivers from the
  decomposition tree.
- Watch Billing: abandon rate near target with the lowest complexity - a candidate for
  IVR self-service deflection.
