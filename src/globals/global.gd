## Keeps the game's global state.
extends Node

const MEILLEUR_SCORE_PAR_DEFAUT: int = 20

const CHEMIN_SCORE_RECORD : String = "user://high_score.json"

## Current game session score.
var score_actuel: int = 0:
    set(value):
        score_actuel = value
        score_record = maxi(score_actuel, score_record)

## This game's highest recorded score.
@onready
var score_record: int = load_high_score()


## Restores the high score value from the game data file.
func load_high_score() -> int:
    var data = Data.load_json(CHEMIN_SCORE_RECORD)
    if data is Dictionary:
        var value = data.get("high_score")
        if value is float:  # NOTE: JSON numbers are always `float`.
            return int(value)
    return MEILLEUR_SCORE_PAR_DEFAUT


## Stores the high score value in the game data file.
func save_high_score() -> void:
    if score_record == score_actuel:
        Data.save_json(CHEMIN_SCORE_RECORD, {score_record = score_record})
