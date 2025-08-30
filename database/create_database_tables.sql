-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS ipl_2025;
USE ipl_2025;

-- Matches Table
CREATE TABLE matches (
    match_id INT PRIMARY KEY,
    date DATE,
    venue VARCHAR(255),
    venue_simple VARCHAR(100),
    team1 VARCHAR(50),
    team2 VARCHAR(50),
    stage VARCHAR(50),
    toss_winner VARCHAR(50),
    toss_decision VARCHAR(20),
    first_ings_score INT,
    first_ings_wkts INT,
    second_ings_score INT,
    second_ings_wkts INT,
    match_result VARCHAR(20),
    match_winner VARCHAR(50),
    wb_runs INT,
    wb_wickets INT,
    balls_left INT,
    player_of_the_match VARCHAR(100),
    top_scorer VARCHAR(100),
    highscore INT,
    best_bowling VARCHAR(100),
    best_bowling_figure VARCHAR(50),
    result_type VARCHAR(20),
    season YEAR
);

-- Deliveries Table
CREATE TABLE deliveries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    match_id INT,
    innings INT,
    over_num INT,
    ball_num INT,
    batting_team VARCHAR(50),
    bowling_team VARCHAR(50),
    striker VARCHAR(100),
    non_striker VARCHAR(100),
    bowler VARCHAR(100),
    runs_off_bat INT,
    extras INT,
    total_runs INT,
    wicket_type VARCHAR(50),
    player_dismissed VARCHAR(100),
    fielder VARCHAR(100),
    venue_simple VARCHAR(100),
    match_date DATE,
    team1 VARCHAR(50),
    team2 VARCHAR(50),
    is_wicket BOOLEAN,
    FOREIGN KEY (match_id) REFERENCES matches(match_id)
);

-- Orange Cap Table
CREATE TABLE orange_cap (
    position INT,
    batsman VARCHAR(100),
    team VARCHAR(50),
    matches INT,
    innings INT,
    not_outs INT,
    runs INT,
    highest_score INT,
    average DECIMAL(10,2),
    balls_faced INT,
    strike_rate DECIMAL(10,2),
    hundreds INT,
    fifties INT,
    ducks INT,
    fours INT,
    sixes INT
);

-- Purple Cap Table
CREATE TABLE purple_cap (
    position INT,
    bowler VARCHAR(100),
    team VARCHAR(50),
    matches INT,
    innings INT,
    balls_bowled INT,
    overs_bowled DECIMAL(10,1),
    maidens INT,
    runs_conceded INT,
    wickets INT,
    best_bowling_figure VARCHAR(50),
    economy_rate DECIMAL(10,2),
    four_wicket_hauls INT,
    five_wicket_hauls INT
);

SELECT 'Database and tables created successfully!' AS Status;


-- Check record counts
SELECT 'Matches' as Table_Name, COUNT(*) as Record_Count FROM matches
UNION ALL
SELECT 'Deliveries', COUNT(*) FROM deliveries
UNION ALL
SELECT 'Orange Cap', COUNT(*) FROM orange_cap
UNION ALL
SELECT 'Purple Cap', COUNT(*) FROM purple_cap;

-- Sample data check
SELECT * FROM matches LIMIT 70;
SELECT * FROM deliveries LIMIT 17184;
SELECT * FROM orange_cap LIMIT 5;
SELECT * FROM purple_cap LIMIT 5;


USE ipl_2025;

-- Check if data exists
SELECT COUNT(*) AS matches_count FROM matches;
SELECT COUNT(*) AS deliveries_count FROM deliveries;
SELECT COUNT(*) AS orange_cap_count FROM orange_cap;
SELECT COUNT(*) AS purple_cap_count FROM purple_cap;

-- Check sample data
SELECT * FROM matches LIMIT 5;
SELECT * FROM deliveries LIMIT 5;