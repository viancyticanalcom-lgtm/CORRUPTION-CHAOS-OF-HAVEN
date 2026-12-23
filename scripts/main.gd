extends Node3D

const CITY_SCENE := "CITY"
const HOME_SCENE := "CASA DE DARCK"
const CLUB_SCENE := "CLUB DE ADRY"

var active_area := CITY_SCENE
var root_area: Node3D

func _ready() -> void:
	_build_ui()
	show_area(CITY_SCENE)

func show_area(area_name: String) -> void:
	active_area = area_name
	if is_instance_valid(root_area):
		root_area.queue_free()
	root_area = Node3D.new()
	root_area.name = area_name
	add_child(root_area)
	match area_name:
		CITY_SCENE:
			_build_city()
		HOME_SCENE:
			_build_home()
		CLUB_SCENE:
			_build_club()
		_build_lighting()

func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	layer.add_child(panel)
	var row := HBoxContainer.new()
	panel.add_child(row)
	for label in [CITY_SCENE, HOME_SCENE, CLUB_SCENE]:
		var button := Button.new()
		button.text = label
		button.pressed.connect(show_area.bind(label))
		row.add_child(button)

func _build_city() -> void:
	_add_ground(root_area, Vector3(0, -0.15, 0), Vector3(100, 0.3, 100), Color("#25282c"))
	_add_ground(root_area, Vector3(0, 0.02, 0), Vector3(18, 0.08, 100), Color("#111317"))
	_add_ground(root_area, Vector3(0, 0.03, 0), Vector3(100, 0.08, 18), Color("#111317"))
	for i in range(-4, 5):
		for j in range(-4, 5):
			if abs(i) < 2 and abs(j) < 2:
				continue
			var h := 8.0 + float(abs(i * 7 + j * 11) % 5) * 2.2
			var building := _make_building(Vector3(8.5, h / 2.0, 8.5), Vector3(7.0, h, 7.0), Color("#343a43") if (i + j) % 2 == 0 else Color("#45464b"))
			building.position = Vector3(i * 11.0, 0, j * 11.0)
			root_area.add_child(building)
	_add_label(root_area, "DISTRITO NOCTURNO", Vector3(0, 5, -13))
	_add_label(root_area, "CASA DE DARCK", Vector3(-22, 3, 11))
	_add_label(root_area, "CLUB DE ADRY", Vector3(22, 3, 11))

func _build_home() -> void:
	_add_ground(root_area, Vector3.ZERO, Vector3(18, 0.3, 14), Color("#34383b"))
	var home_asset := load("res://assets/imported/home/cozy_home_interiors_starter.glb") if ResourceLoader.exists("res://assets/imported/home/cozy_home_interiors_starter.glb") else null
	if home_asset is PackedScene:
		var home_instance := home_asset.instantiate()
		home_instance.position = Vector3(0, 0.2, 0)
		root_area.add_child(home_instance)
	_add_box(root_area, Vector3(0, 2, 0), Vector3(10, 4, 8), Color("#77736e"))
	_add_box(root_area, Vector3(0, 4.2, 0), Vector3(10.5, 0.35, 8.5), Color("#24282d"))
	_add_box(root_area, Vector3(0, 1.5, 4.08), Vector3(2.2, 2.7, 0.15), Color("#292d32"))
	_add_box(root_area, Vector3(-2.5, 1.8, -1.8), Vector3(3.2, 0.7, 1.1), Color("#4b4140"))
	_add_box(root_area, Vector3(2.2, 1.2, -2.1), Vector3(2.0, 0.12, 1.5), Color("#5a5149"))
	_add_label(root_area, "HOGAR DE DARCK", Vector3(0, 5, 0))

func _build_club() -> void:
	_add_ground(root_area, Vector3.ZERO, Vector3(24, 0.3, 22), Color("#171719"))
	var club_asset := load("res://assets/imported/club/nightclub_main_room.glb") if ResourceLoader.exists("res://assets/imported/club/nightclub_main_room.glb") else null
	if club_asset is PackedScene:
		var club_instance := club_asset.instantiate()
		club_instance.position = Vector3(0, 0.2, -1)
		root_area.add_child(club_instance)
		_add_label(root_area, "ZONAS PRIVADAS / VIP / OFICINAS", Vector3(0, 1.8, 7))
		_add_label(root_area, "CORREDOR DE SERVICIO RESTRINGIDO", Vector3(0, 1.8, -8))
		_add_label(root_area, "EL VELO SIGUE CERRADO", Vector3(0, 3.0, -11))
		return
	_add_box(root_area, Vector3(0, 3.5, 0), Vector3(18, 7, 14), Color("#242326"))
	_add_box(root_area, Vector3(0, 7.1, 0), Vector3(18.5, 0.35, 14.5), Color("#101014"))
	_add_box(root_area, Vector3(0, 2.2, 7.08), Vector3(7, 4.4, 0.18), Color("#09090b"))
	_add_box(root_area, Vector3(0, 4.5, 7.2), Vector3(3.8, 0.4, 0.12), Color("#8b2038"), true)
	_add_label(root_area, "ADRY | GENTLEMEN'S CLUB", Vector3(0, 6.2, 7.4))
	_add_label(root_area, "RECEPCIÓN", Vector3(-6, 1.5, 5))
	_add_label(root_area, "SALÓN PRINCIPAL", Vector3(0, 1.5, -1))
	_add_label(root_area, "ZONA PRIVADA", Vector3(6, 1.5, -4))
	_add_label(root_area, "VIP / OFICINAS", Vector3(6, 1.5, 4))
	_add_label(root_area, "SERVICIO RESTRINGIDO", Vector3(-6, 1.5, -5))
	# The infernal domain is deliberately absent until the narrative veil event.

func _build_lighting() -> void:
	var camera := Camera3D.new()
	camera.position = Vector3(0, 13, 22)
	camera.look_at(Vector3.ZERO, Vector3.UP)
	camera.current = true
	root_area.add_child(camera)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -28, 0)
	sun.light_energy = 0.65 if active_area == CITY_SCENE else 0.35
	root_area.add_child(sun)
	var env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#777b88") if active_area == CITY_SCENE else Color("#30232c")
	environment.ambient_light_energy = 0.45
	env.environment = environment
	root_area.add_child(env)

func _make_building(pos: Vector3, size: Vector3, color: Color) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.position = pos
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.72
	instance.material_override = mat
	return instance

func _add_ground(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> void:
	_add_box(parent, pos, size, color)

func _add_box(parent: Node3D, pos: Vector3, size: Vector3, color: Color, emissive := false) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.position = pos
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.65
	if emissive:
		mat.emission_enabled = true
		mat.emission = color
		mat.emission_energy_multiplier = 1.4
	node.material_override = mat
	parent.add_child(node)

func _add_label(parent: Node3D, text_value: String, pos: Vector3) -> void:
	var label := Label3D.new()
	label.text = text_value
	label.position = pos
	label.font_size = 36
	label.modulate = Color("#f2d6d8")
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	parent.add_child(label)
