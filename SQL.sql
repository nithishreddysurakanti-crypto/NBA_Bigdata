## Avg points by Season


    SELECT
      season,
      AVG(pts) AS avg_pts
    FROM nba_final.default.clean_nba_players
    GROUP BY season
    ORDER BY season


    SELECT
      team_abbreviation,
      AVG(net_rating) AS avg_net_rating
    FROM nba_final.default.clean_nba_players
    GROUP BY team_abbreviation
    ORDER BY avg_net_rating DESC
