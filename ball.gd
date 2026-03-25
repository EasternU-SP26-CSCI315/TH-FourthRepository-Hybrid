extends Area2D
@export var speed = 200
@export var is_an_enemy = false
# Player movement
func _ready():
	if is_an_enemy:
		random_movement()
		
func _process(delta):
	if not is_an_enemy:
		player_movement(delta)
		
func player_movement(delta):
	var direction = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1
		
	if direction != Vector2.ZERO:
		direction = direction.normalized()
	position += direction * speed * delta
	
	#Enemy movement
func random_movement():
		while true:
			var screen = get_viewport_rect().size
			var target = Vector2(randf_range(0,screen.x), randf_range(0,screen.y))
			
			var tween = create_tween()
			tween.tween_property(self, "position", target, randf_range(1.0,2.0))
			
			await tween.finished

func _on_body_entered(body: Node2D) -> void:
	if body is Area2D:
			if body.is_an_enemy != is_an_enemy:
				game_over()

func game_over():
	get_tree().paused = true
	print("Game Over")
