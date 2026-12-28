# Data Dictionary

Statistics as of **19 December 2026**. Sachin Tendulkar 1989–2013; Virat Kohli 2008–present (T20I retired 29 Jun 2024, Test retired 12 May 2025, ODI/IPL active at as-of date).

## Core tables

| File | Grain | Columns |
|------|-------|---------|
| `combined_stats.csv` | One row per player | player, matches, innings, not_outs, runs, average, centuries, fifties, fours, sixes, catches, wickets — Test+ODI+T20I totals, verified = sum of formats |
| `format_stats.csv` | Player × format (Test/ODI/T20I) | player, format, matches, innings, not_outs, runs, highest, average, strike_rate, centuries, fifties, fours, sixes, catches, wickets |
| `ipl_stats.csv` | One row per player | player, team, matches, innings, not_outs, runs, highest, average, strike_rate, centuries, fifties, fours, sixes, catches, titles |
| `chase_stats.csv` | Player × chase type | player, chase_type (All ODI chases / Successful chases), innings_or_matches, runs, average, centuries, fifties |
| `records.csv` | One row per record | record, leader, leader_value, other_player, other_value, gap |
| `achievements_timeline.csv` | One row per milestone | year, player, achievement (1989 → 2026) |
| `peak_years.csv` | Player × peak calendar year | player, year, international_runs, centuries (verified peak years only) |

## Chart-ready tables (Power BI)

`overview_chart.csv`, `format_runs_chart.csv`, `average_chart.csv`, `centuries_chart.csv`, `strike_rate_chart.csv`, `chase_chart.csv`, `ipl_chart.csv`, `gap_chart.csv`, `peak_chart.csv` — each with columns: category, sachin, kohli.

## Notes

- Averages are runs per dismissal; strike rate is runs per 100 balls.
- `highest` uses `*` for not-out innings (e.g. `248*`).
- Kohli ODI/IPL figures will change while he is active.
