extends Node2D
@export var enemy_scene: PackedScene

func _ready():
	$timer.timeout.connect(spawn_enemy)
	
func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	var screen = get_viewport_rect().size
	enemy.position = Vector2(randf_range(0,screen.x), randf_range(0,screen.y))
	
	enemy.is_an_enemy = true
	add_child(enemy)
