class_name RPGStateMachine
extends Node

@export var initial_state: RPGState
var current_state: RPGState

func _ready() -> void:
	for child in get_children():
		if child is RPGState:
			child.transitioned.connect(_on_transitioned)
	if initial_state:
		current_state = initial_state
		current_state.enter()

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _on_transitioned(next_name: String) -> void:
	var next_state := get_node_or_null(next_name) as RPGState
	if next_state == null or next_state == current_state:
		return
	if current_state:
		current_state.exit()
	current_state = next_state
	current_state.enter()
