# snake.gd

## Choix du français

Pour des raisons de facilités, le code a été partiellement traduit en français car le contexte le permet.
Rajouter une couche de complexité avec de l'anglais lors de la découverte n'apporte rien.

## Exercices à faire

### I - Modifier le meilleurs score par défaut

Au démarrage du jeu, le score par défaut est de 20 points. Cette valeur est stockée
dans une constante et initialisée à 20.

*La solution se trouve dans le fichier `src/globals/global.gd`*

*Il faut changer une valeur dans le fichier*

**Terminé lorsque le score affiché au lancement du jeu n'est plus 20.**


### II - Inverser les directions du serpent

*La solution se trouve dans le fichier `src/scenes/game/game.gd`*

*Il faut remplacer l'appel de fonction par une autre*

**Terminé lorsque:
- j'appuie sur la gauche, le serpent tourne à droite;
- j'appuie sur la droite, le serpent tourne à gauche.**

### III - Changer les points obtenus en mangeant un fruit

Actuellement, si je mange un fruit, je gagne 5 points.
Je veux pouvoir en gagner 25 à chaque fois.

*La solution se trouve dans le fichier `src/scenes/game/game.gd`*

**Terminé lorsque:
- Je gagne 25 points à chaque fruit mangé.**

### IV - Réduire la difficulté du jeu

À chaque fois que mon nouveau score atteint un multiplicateur de 25, le jeu accélère.
Maintenant que chaque fruit rapporte 25 points, le jeu accélère à chaque fois.

*La solution se trouve dans `src/scenes/game/game.gd`*

Il va falloir changer la formule de la condition dans la fonction `_quand_fruit_mange`

**Terminé lorsque: 
- le jeu accélère à chaque multiplicateur de 100.**

## Source

https://github.com/MCMLXXXV/godot-snake-game

## License

All art and source code are shared under the terms of the [Creative Commons CC0
1.0 Universal](LICENSE.md) license.

[godot]: https://godotengine.org/
[badge]: https://flat.badgen.net/badge/made%20with/Godot%204.6/478cbf
[phaser]: https://github.com/rblopes/phaser-3-snake-game
