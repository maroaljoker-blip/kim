extends Area2D

@onready var timer = $Timer

func _on_Area2D_body_entered(body: Node2D) -> void:
	print("You died! Use your corpse as a foundation for the platforming!")
	timer.start()


func _on_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
