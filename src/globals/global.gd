## Keeps the game's global state.
extends Node

const MEILLEUR_SCORE_PAR_DEFAUT: int = 20

const CHEMIN_SCORE_RECORD : String = "user://high_score.json"

## Current game session score.
var score_actuel: int = 0:
    set = definir_le_score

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
func sauvegarder_score_record() -> void:
    if score_record == score_actuel:
        Data.save_json(CHEMIN_SCORE_RECORD, {score_record = score_record})


func definir_le_score(p_nouveau_score : int) -> void:
    score_actuel = p_nouveau_score
    score_record = maxi(score_actuel, score_record)
