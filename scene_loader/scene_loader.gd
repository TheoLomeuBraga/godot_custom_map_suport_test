extends Node

func _ready() -> void:
	var success : bool = ProjectSettings.load_resource_pack(OS.get_executable_path().get_base_dir().path_join("mod.zip"))
	if success:
		print(OS.get_executable_path().get_base_dir().path_join("mod.zip"))
		var n : GltfImporter = load("res://mod.tscn").instantiate()
		add_child(n)
		n.set_script(load("res://custom_importer/gltf_inporter.gd"))
		n.iterate()
		
	else:
		add_child(load("res://base_map/level_designe.tscn").instantiate())
