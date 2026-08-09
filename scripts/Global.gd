extends Node

var minigames_done: int = 0
var lives: int = 5
var total_minigames: int = 4 # Minigames in total rotation (minigame_1, Minigame_2, minigame_3, minigame_4)

func reset_game() -> void:
	minigames_done = 0
	lives = 5
	print("[Global] Game reset. Lives: ", lives, ", Minigames Done: ", minigames_done)
