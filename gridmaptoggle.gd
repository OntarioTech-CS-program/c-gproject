extends Node

@export var grid_map : GridMap
var materials :Array[Material] 

@export var meshes : Array[Mesh]

var diffuse_enabled = true
var specular_enabled = true
var albedo_enabled = true

@export var shader : VisualShader
@export var shader_ambient_disabled : VisualShader

var ambient = true

func _ready() -> void:
	var mesh_library = grid_map.mesh_library
	
	
	for mesh in meshes:
		for j in range(2):
			var shader_material = mesh.surface_get_material(j) as ShaderMaterial
			if shader_material and !materials.has(shader_material):
				materials.append(shader_material)
	# Get a mesh from the library.
	for i in range(6):
		var mesh = mesh_library.get_item_mesh(i)
		for j in range(2):
			var shader_material = mesh.surface_get_material(j) as ShaderMaterial
			if shader_material and !materials.has(shader_material):
				materials.append(shader_material)

func _process(delta: float):
	if Input.is_action_just_pressed("1"):
		for material in materials:
			material.set_shader_parameter("albedo",!material.get_shader_parameter("albedo"))
	if Input.is_action_just_pressed("2"):
		for material in materials:
			material.set_shader_parameter("diffuse",!material.get_shader_parameter("diffuse"))
	if Input.is_action_just_pressed("3"):
		ambient = !ambient
		for material in materials:
			if ambient:
				material.shader = shader
			else:
				material.shader = shader_ambient_disabled
	if Input.is_action_just_pressed("5"):
		for material in materials:
			material.set_shader_parameter("Wrap",!material.get_shader_parameter("Wrap"))
	if Input.is_action_just_pressed("8"):
		for material in materials:
			material.set_shader_parameter("normals",!material.get_shader_parameter("normals"))
