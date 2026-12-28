# Power BI Dashboard — Sachin vs Kohli, V3 Format Jerseys

**Open first:** `Sachin_vs_Kohli_Format_Jerseys_V3.pbit`
**Also included:** `Sachin_vs_Kohli_Format_Jerseys_V3.pbix`
**Pages:** 5 · **Visuals:** 88 · **Size:** 1920×1080 per page · **Style:** dark-navy "Cricket Legends" stadium theme, gold accents, sidebar navigation, bigger readable fonts
**Statistics as of:** 19 December 2026

## Pages

| Page | Jersey | What it shows |
|------|--------|---------------|
| 1. Overall Comparison | India blue | Combined KPIs (Sachin 664/34,357/100 vs Kohli 573/28,867/88), format comparison, gap 5,490 runs / 12 centuries, verdict |
| 2. Test — White Jersey | White Test | 15,921/51×100/53.78 vs 9,230/30/46.85 — Sachin wins |
| 3. ODI — Blue Jersey | Blue ODI | 18,426/49/44.83 vs 15,449/57/58.74, chase avg 55.45 vs 90.28 — Kohli wins efficiency |
| 4. T20I — India T20 Jersey | India T20 | Sachin 1 match/10 runs vs Kohli 125/4,188/48.70 — Kohli wins |
| 5. IPL — MI vs RCB | Mumbai Indians vs RCB | 2,334/1×100/1 title vs 9,336/9×100/2 titles — Kohli wins + final conclusion |

## How to Open

1. Open **Power BI Desktop**.
2. Open the **`.pbit`** file — the data model loads automatically with the project data embedded; no CSV step needed.
3. Check all 5 pages and slicers.
4. **File → Save As `.pbix`** to keep your working copy.

> The included `.pbix` has the same V3 report design. If any chart asks for data, load the CSVs from the repo [`data/`](../data/) folder (**Get data → Text/CSV**, table names must match file names). The `.pbit` avoids this step and is the recommended file.

## Jersey Photos

Preview images in [`../images/`](../images/) show real per-format jersey photos (India blue, Test white, ODI blue, T20I, MI vs RCB). The PBIX/PBIT templating route cannot embed image visuals, so photos do not appear inside Power BI Desktop automatically — add them via **Insert → Image** if wanted. Photos are editorial and credited in the main README; check rights before commercial use.

## DAX Measures

In the `.pbit` model; recreate in the `.pbix` after loading the CSVs if needed:

```DAX
Total Runs        = SUM(combined_stats[runs])
Total Centuries   = SUM(combined_stats[centuries])
Runs Gap          = MAX(combined_stats[runs]) - MIN(combined_stats[runs])
Format Runs       = SUM(format_stats[runs])
Best Average      = MAX(format_stats[average])
Chase Average     = MAX(chase_stats[average])
```

## Notes

- Preview images are renders from the project CSV data, not Power BI screenshots.
- The dashboard was built on Linux and has not yet been verified in real Power BI Desktop — opening the `.pbit` and checking each page/slicer is the final confirmation.
- Kohli ODI/IPL statistics will change while he is active; update the CSVs and README numbers when refreshing.
