from datetime import date
from decimal import Decimal, InvalidOperation

def clean(value, label, kind="text", required=False):
    value = value.strip() if isinstance(value, str) else value
    if value == "":
        if required:
            raise ValueError(f"{label} is required.")
        return None

    try:
        if kind == "int":
            number = int(value)
            if number < 0:
                raise ValueError
            return number
        if kind == "decimal":
            number = Decimal(str(value))
            if number < 0:
                raise ValueError
            return float(number)
        if kind == "date":
            return date.fromisoformat(str(value)).isoformat()
        return str(value)
    except (ValueError, InvalidOperation):
        if kind == "date":
            raise ValueError(f"Enter {label} in YYYY-MM-DD format.")
        if kind in ("int", "decimal"):
            raise ValueError(f"Enter a valid {kind} value for {label}.")
        raise

def check_rules(table, data, teams=None):
    if table == "Matches":
        if data.get("team1_id") == data.get("team2_id"):
            raise ValueError("Team 1 and Team 2 must be different.")
        if data.get("toss_winner") and data["toss_winner"] not in (data.get("team1_id"), data.get("team2_id")):
            raise ValueError("The toss winner must be either Team 1 or Team 2.")

    if table in ("MatchScheduling", "MatchResults") and teams:
        if table == "MatchScheduling" and data.get("team1_id") == data.get("team2_id"):
            raise ValueError("The two teams in a schedule must be different.")
        if table == "MatchResults" and data.get("winner_team_id") not in (None, teams[0], teams[1]):
            raise ValueError("The winner must be one of the two teams in the selected match.")
