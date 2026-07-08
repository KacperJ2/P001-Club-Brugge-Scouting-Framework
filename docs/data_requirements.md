# Data Requirements

## Purpose

This document defines which data is required to build the scouting framework.

The framework needs data for two main purposes:

1. Team analysis
2. Player scouting

---

## Required Entities

### Competitions

Required fields:

- competition_id
- competition_name
- country
- season_id

### Teams

Required fields:

- team_id
- team_name
- competition_id
- season_id

### Players

Required fields:

- player_id
- player_name
- team_id
- position
- age
- height
- weight
- nationality
- preferred_foot

### Matches

Required fields:

- match_id
- competition_id
- season_id
- home_team_id
- away_team_id
- match_date
- home_score
- away_score

### Events

Required fields:

- event_id
- match_id
- team_id
- player_id
- event_type
- minute
- second
- location_x
- location_y
- outcome
- related_player_id

---

## Analysis Requirements

The data must allow us to analyse:

- chance creation
- defensive actions
- passing progression
- passing accuracy
- ball recoveries
- turnovers
- shot quality
- pressure
- player involvement by zone
- team weaknesses by position

---

## Scouting Requirements

The data must allow us to compare players based on:

- role
- position
- age profile
- technical output
- defensive contribution
- attacking contribution
- possession value
- tactical fit