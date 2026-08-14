extends StaticBody2D

var ball_pos : Vector2
#ball pos needs to be know by the cpu so it can actually know where it is
var dist : int
#dist for distance
var move_by : int
#move by so the cpu know how far to move their paddle
var win_height : int
#the win height aka the window height as per usual
var p_height : int
#p height aka the paddle height


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	win_height = get_viewport_rect().size.y
	p_height = $ColorRect.get_size().y
	#same old get y size and stuff for the height 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#move paddle towards the ball
	ball_pos =  $"../Ball".position
	dist = position.y - ball_pos.y
	
	if abs(dist) > get_parent().PADDLE_SPEED * delta:
		move_by = get_parent().PADDLE_SPEED * delta * (dist/abs(dist))
	else:
		move_by = dist
	
	position.y -= move_by
	position.y = clamp(position.y, p_height / 2 ,win_height - p_height/2)
	#yes, this is basically the math youll need to move the paddle towards the ball properly
	#this is why progammer need to be somewhat decent on math
