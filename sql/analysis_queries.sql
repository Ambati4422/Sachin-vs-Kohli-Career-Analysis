-- Sachin vs Kohli SQL analysis
SELECT player, SUM(runs) AS intl_runs, SUM(centuries) AS centuries FROM format_stats GROUP BY player;
SELECT format, MAX(runs) AS best_runs FROM format_stats GROUP BY format;
SELECT record, leader, gap FROM records ORDER BY gap DESC;
SELECT player, year, international_runs FROM peak_years ORDER BY international_runs DESC;
SELECT player, runs, average FROM chase_stats WHERE chase_type='Successful chases';
-- Gap check: 34357-28867 = 5490 runs; 100-88 = 12 centuries
