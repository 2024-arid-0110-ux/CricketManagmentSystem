SCREENS = {
    "Users": (
        "Users", "user_id", "sp_InsertUser",
        [
            ("username", "Username", "text", True),
            ("password", "Password", "password", True),
            ("role", "Role", ["Admin", "Manager", "Coach", "Scorer", "User"], True),
            ("email", "Email", "text", False),
        ],
    ),
    "Players": (
        "Players", "player_id", "sp_InsertPlayer",
        [
            ("first_name", "First name", "text", True),
            ("last_name", "Last name", "text", True),
            ("email", "Email", "text", False),
            ("phone_number", "Phone number", "text", False),
            ("age", "Age", "int", False),
            ("role", "Player role", ["Batsman", "Bowler", "All Rounder", "Wicket Keeper"], False),
        ],
    ),
    "Teams": (
        "Teams", "team_id", "sp_InsertTeam",
        [
            ("team_name", "Team name", "text", True),
            ("coach_name", "Coach name", "text", False),
            ("city", "City", "text", False),
            ("country", "Country", "text", False),
            ("user_id", "Manager user", "fk:Users", False),
        ],
    ),
    "Team Players": (
        "TeamPlayers", "team_player_id", "sp_InsertTeamPlayer",
        [
            ("team_id", "Team", "fk:Teams", True),
            ("player_id", "Player", "fk:Players", True),
            ("jersey_number", "Jersey number", "int", False),
        ],
    ),
    "Matches": (
        "Matches", "match_id", "sp_InsertMatch",
        [
            ("team1_id", "Team 1", "fk:Teams", True),
            ("team2_id", "Team 2", "fk:Teams", True),
            ("venue", "Venue", "text", False),
            ("match_date", "Match date (YYYY-MM-DD)", "date", False),
            ("status", "Status", ["Scheduled", "In Progress", "Completed", "Cancelled"], False),
            ("toss_winner", "Toss winner", "fk:Teams", False),
        ],
    ),
    "Match Scheduling": (
        "MatchScheduling", "schedule_id", "sp_InsertMatchSchedule",
        [
            ("match_id", "Match", "fk:Matches", True),
            ("team1_id", "Team 1", "fk:Teams", True),
            ("team2_id", "Team 2", "fk:Teams", True),
            ("match_date", "Match date (YYYY-MM-DD)", "date", False),
            ("venue", "Venue", "text", False),
        ],
    ),
    "Match Results": (
        "MatchResults", "result_id", "sp_InsertMatchResult",
        [
            ("match_id", "Match", "fk:Matches", True),
            ("winner_team_id", "Winner team", "fk:Teams", False),
            ("runs_scored", "Runs scored", "int", False),
            ("wickets", "Wickets", "int", False),
            ("man_of_the_match", "Man of the match", "fk:Players", False),
        ],
    ),
    "Player Performance": (
        "MatchPlayerPerformance", "performance_id", "sp_InsertPerformance",
        [
            ("match_id", "Match", "fk:Matches", True),
            ("player_id", "Player", "fk:Players", True),
            ("runs", "Runs", "int", False),
            ("wickets", "Wickets", "int", False),
            ("catches", "Catches", "int", False),
            ("overs", "Overs", "decimal", False),
        ],
    ),
    "Player Stats": (
        "PlayerStats", "player_stat_id", "sp_InsertPlayerStat",
        [
            ("player_id", "Player", "fk:Players", True),
            ("match_id", "Match", "fk:Matches", True),
            ("runs", "Runs", "int", False),
            ("wickets", "Wickets", "int", False),
            ("catches", "Catches", "int", False),
            ("overs", "Overs", "decimal", False),
        ],
    ),
    "Reports": (
        "Reports", "report_id", "sp_InsertReport",
        [
            ("report_type", "Report type", "text", False),
            ("generated_date", "Generated date (YYYY-MM-DD)", "date", True),
            ("team_performance", "Team performance", "text", False),
            ("match_history", "Match history", "text", False),
        ],
    ),
}

LOOKUPS = {
    "Users": "SELECT user_id, username FROM Users ORDER BY user_id",
    "Players": "SELECT player_id, first_name + ' ' + last_name FROM Players ORDER BY player_id",
    "Teams": "SELECT team_id, team_name FROM Teams ORDER BY team_id",
    "Matches": "SELECT match_id, 'Match ' + CAST(match_id AS VARCHAR(10)) FROM Matches ORDER BY match_id",
}
