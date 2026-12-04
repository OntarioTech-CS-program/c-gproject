extends RichTextLabel

@export var counter : int = 3

func _ready() -> void:
	pass # Replace with function body.


func update():
	counter-=1
	text = "Orbs Left: " + str(counter)
	
	if counter == 0:
		get_tree().quit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_static_body_3d_body_entered(body: Node3D) -> void:
	update()
