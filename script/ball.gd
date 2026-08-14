extends CharacterBody2D

var win_size : Vector2
#var to save the value of window size, in vector2 cuz its gonna be an x y of the window size
const START_SPEED : int = 500
#start speed for the ball which is 500 ox
const ACCEL : int = 50
#acceleration 
var speed : int
#the actual speed of the ball needs to be saved somewhere
var dir : Vector2
#direction using vector 2
const MAX_Y_VECTOR : float = 0.8
#max y vector which is only used on the new dir.y which basically instead of normal bounces physic
#the bounce are based on which part of the edge on the collider the ball hit, the more middle the straigther
#and the more edge the more weird angle

func _ready():
	win_size = get_viewport_rect().size
	#and here it is, the window size being taken with the get viewport built in function and then size
	#being taken on the ready built in function since we just need to call it once during starts
	
func new_ball():
	#randomize starts position and direction
	position.x = win_size.x / 2
	#aka ball spawn in middle x
	position.y = randi_range(200,win_size.y - 200)
	#but the y are kinda random
	speed = START_SPEED
	#set new ball speeed to start speed
	dir = random_direction()
	#and the dir will use the random dirction
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(dir * speed * delta)
	#the collision using move and collde built in function
	#which also btw this physic process is also built in godot func, you can tell that it starts with _
	#anw the parameter for the dir and speed while isnt exactly needed, it is good to be used here cuz
	#cuz the dir and speed which are int will be integrated with delta which is like 
	#time related to frame passing, so using those 3 parameter combined the collision will
	#will take account the ball speed, ball direction, and wheter its bad or good pc, it will look the same
	#thanks to delta, well i guess not look the same but processed the same
	var collider
	#local variable collider  that will be important for this specific function
	if collision :
		#because if collision aka if the ball colls hit another type of colls
		collider = collision.get_collider()
		#then the local variable collider will save the value of the collision var that uses
		#the built in get collider method that returns the collision attachd to the object
		#dont ask me why a method has () when i thought thats just a function thing
		
		#if ball hits paddle
		if collider == $"../Player" or collider == $"../CPU":
			
			#and if said collider is the cols of the player or cpu, both which for some reason
			#cant really be auto completed when typed, so you just gotta get used to 
			#dragging the node to this script instead of the normal autocorrect typing
			speed += ACCEL
			#add accel to speed so ball get faster on every bounce
			dir = new_direction(collider)
			#and set the dir to be the new direction we built below that ill explain along with its param
		#if hits wall
		else:
			dir = dir.bounce(collision.get_normal())
			#the bounce will be normal so its actually feel nice to play

func random_direction():
	#and here is the random direction we use on the new ball
	var new_dir := Vector2()
	#set a local variable using vector 2
	new_dir.x = [1,-1].pick_random()
	#and for the x set it to either 1 or -1 aka to player or to cpu
	new_dir.y = randf_range(1,-1)
	#and for the range will take float between 1 to -1, yes i know if it somehow hit 1 then
	#it will just bounce infinitely but cmon thats like infinitely small since float goes all the way to 
	#idk how many 0.0000000000000.....
	return new_dir.normalized()
	#and then it will return the new dir variable but normalized so it doesnt move weirdly

func new_direction(collider):
	#this is the new direction that paddle uses, its using collider parameter cuz
	#we want this to work for for player and cpu paddle, its either
	#either this one func or 2 different function that almost same for cpu and for player
	#but well with this one we could just add more collider to get idk p2 p3 p4 cpu 2 cpu 3
	var ball_y = position.y
	#make a local variable that store the ball y position
	
	var pad_y = collider.position.y
	#then make another variable to take the collider y pos into variable
	var dist = ball_y - pad_y
	#and for the distance will be the ball y - pad y aka
	#aka the further the ball from the middle paddle, the bouncier it is
	var new_dir := Vector2()
	#another local variable called new dir
	
	#flip the horizontal direction
	if dir.x > 0:
		new_dir.x = -1
		#this is where the new dir is used
	else:
		new_dir.x = 1
	#remember that when ball moves right and left its actually moving by
	#by either reducing or increasing its x position coordiante, hence the 1 and -1
	new_dir.y = (dist / (collider .p_height /2)) * MAX_Y_VECTOR
	#and the y for the new dir uses the p height divided by 2 times max y vector
	#the p height divided by 2 so if its right in the middle it will bounce perfectly straight aka y y
	return new_dir.normalized()
	#and then return the value of new dir normalized
