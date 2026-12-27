extends MarginContainer


func _on_game_over_timeout() -> void:
    get_tree().change_scene_to_file("uid://bywxe1ldtf0mh")


func _quand_fruit_mange() -> void:
    Global.score_actuel = Global.score_actuel + 5
    if Global.score_actuel % 25 == 0:
        %Grid.accelerer_vitesse_jeu()
    %Points.compteur_points = Global.score_actuel


func _on_grid_game_over() -> void:
    Global.sauvegarder_score_record()
    %Pause.disabled = true
    %Points.blink_count()
    $GameOver.start()


func _on_pause_toggled(value: bool) -> void:
    %Grid.jeu_en_pause = value
    %Grid.visible = not value
    %PauseOverlay.visible = value


func _on_start_timeout() -> void:
    %Pause.disabled = false
    %StartOverlay.visible = false
    %Grid.visible = true
    %Grid.start()


func _quand_appuye_tourner_a_gauche() -> void:
    %Grid.tourner_a_gauche_serpent()


func _quand_appuye_tourner_a_droite() -> void:
    %Grid.tourner_a_droite_serpent()


func _ready() -> void:
    Global.score_actuel = 0
