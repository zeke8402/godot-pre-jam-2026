# globals/GameState.gd
extends Node

signal score_changed(new_score: int)
signal health_changed(player_index: int, new_health: int)
signal player_died(player_index: int)
signal game_over

const MAX_HEALTH := 5
const NUM_PLAYERS := 1

var score := 0
var player_health: Array[int] = []

func _ready() -> void:
	player_health.resize(NUM_PLAYERS)
	player_health.fill(MAX_HEALTH)

func add_score(amount: int) -> void:
	score += amount
	emit_signal("score_changed", score)

func take_damage(player_index: int, amount: int) -> void:
	player_health[player_index] = max(0, player_health[player_index] - amount)
	emit_signal("health_changed", player_index, player_health[player_index])
	if player_health[player_index] == 0:
		emit_signal("player_died", player_index)
		_check_game_over()

func _check_game_over() -> void:
	for health in player_health:
		if health > 0:
			return
	emit_signal("game_over")

func reset() -> void:
	player_health.fill(MAX_HEALTH)
	score = 0
