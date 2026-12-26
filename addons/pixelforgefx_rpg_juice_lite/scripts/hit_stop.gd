class_name HitStop
extends Node

static func trigger(tree: SceneTree, duration: float = 0.05, time_scale: float = 0.05) -> void:
	if tree == null:
		return
	Engine.time_scale = time_scale
	await tree.create_timer(duration, true, false, true).timeout
	Engine.time_scale = 1.0
