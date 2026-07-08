-- P001 - Club Brugge Scouting Framework
-- Initial database model based on data requirements

CREATE TABLE competitions (
    competition_id INT NOT NULL,
    season_id INT NOT NULL,
    competition_name NVARCHAR(255) NOT NULL,
    country NVARCHAR(100),

    CONSTRAINT pk_competitions PRIMARY KEY (competition_id, season_id)
);

CREATE TABLE teams (
    team_id INT NOT NULL,
    competition_id INT NOT NULL,
    season_id INT NOT NULL,
    team_name NVARCHAR(255) NOT NULL,

    CONSTRAINT pk_teams PRIMARY KEY (team_id, competition_id, season_id),

    CONSTRAINT fk_teams_competitions
        FOREIGN KEY (competition_id, season_id)
        REFERENCES competitions (competition_id, season_id)
);

CREATE TABLE players (
    player_id INT NOT NULL,
    team_id INT,
    player_name NVARCHAR(255) NOT NULL,
    position NVARCHAR(100),
    age INT,
    height DECIMAL(5,2),
    weight DECIMAL(5,2),
    nationality NVARCHAR(100),
    preferred_foot NVARCHAR(50),

    CONSTRAINT pk_players PRIMARY KEY (player_id)
);

CREATE TABLE matches (
    match_id INT NOT NULL,
    competition_id INT NOT NULL,
    season_id INT NOT NULL,
    home_team_id INT,
    away_team_id INT,
    match_date DATE,
    home_score INT,
    away_score INT,

    CONSTRAINT pk_matches PRIMARY KEY (match_id),

    CONSTRAINT fk_matches_competitions
        FOREIGN KEY (competition_id, season_id)
        REFERENCES competitions (competition_id, season_id)
);

CREATE TABLE events (
    event_id NVARCHAR(100) NOT NULL,
    match_id INT NOT NULL,
    team_id INT,
    player_id INT,
    event_type NVARCHAR(100) NOT NULL,
    minute INT,
    second INT,
    location_x DECIMAL(6,2),
    location_y DECIMAL(6,2),
    outcome NVARCHAR(100),
    related_player_id INT,

    CONSTRAINT pk_events PRIMARY KEY (event_id),

    CONSTRAINT fk_events_matches
        FOREIGN KEY (match_id)
        REFERENCES matches (match_id),

    CONSTRAINT fk_events_players
        FOREIGN KEY (player_id)
        REFERENCES players (player_id)
);