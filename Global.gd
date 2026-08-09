extends Node

var minigames_done: int = 0
var lives: int = 5
var total_minigames: int = 4

func reset_game() -> void:
	minigames_done = 0
	lives = 5
	print("[Global] Game reset. Lives: ", lives, ", Minigames Done: ", minigames_done)
