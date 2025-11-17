
extends Node3D
class_name GltfImporter

func iterate(node : Node = self):
	if node != null:
		
		if node.has_meta("extras"):
			if node.get_meta("extras")["name"] == "free_camera":
				
				var fc : FreeCamera = FreeCamera.new()
				node.get_parent().add_child(fc,true)
				fc.global_position = node.global_position
				fc.global_rotation = node.global_rotation
				fc.fov = 90.0
				fc.owner = node.owner
				
				node.queue_free()
				return
				
		
		for child in node.get_children():
			iterate(child)

func _ready() -> void:
	
	iterate()
