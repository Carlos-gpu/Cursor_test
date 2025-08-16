extends Area2D

# Gravity simulation variables
var velocity = Vector2.ZERO
var fall_acceleration = 500.0  # pixels per second squared
var max_fall_speed = 800.0  # maximum fall speed

# Thrust variables
var thrust_force = 4000.0  # upward force when space is pressed

func _process(delta):
	# Check for space bar input and apply upward thrust
	if Input.is_action_pressed("ui_accept"):  # Space bar
		velocity.y -= thrust_force * delta
	
	# Apply gravity to velocity
	velocity.y += fall_acceleration * delta
	
	# Limit the maximum fall speed
	if velocity.y > max_fall_speed:
		velocity.y = max_fall_speed
	
	# Update position based on velocity
	position += velocity * delta
