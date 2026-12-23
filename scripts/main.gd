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
	_add_ground(root_area, Vector3(0, -0.2, 0), Vector3(120, 0.4, 120), Color("#24272b"))
	_add_glb("res://assets/imported/city/four_way_road_intersection.glb", Vector3(0, 0.05, 0), Vector3(9, 9, 9))
	_add_glb("res://assets/imported/city/asphalt_road_segment.glb", Vector3(0, 0.02, -23), Vector3(10, 10, 10))
	_add_glb("res://assets/imported/city/asphalt_road_segment.glb", Vector3(0, 0.02, 23), Vector3(10, 10, 10))
	_add_glb("res://assets/imported/city/city_block_corner_building.glb", Vector3(-25, 0, -15), Vector3(8, 8, 8))
	_add_glb("res://assets/imported/city/city_block_corner_building.glb", Vector3(25, 0, 16), Vector3(8, 8, 8))
	_add_glb("res://assets/imported/city/glass_skyscraper_tower.glb", Vector3(-28, 0, 25), Vector3(9, 9, 9))
	_add_glb("res://assets/imported/city/downtown_city_diorama.glb", Vector3(25, 0, -25), Vector3(9, 9, 9))
	_add_glb("res://assets/imported/traffic/black_city_car.glb", Vector3(-7, 0.1, 10), Vector3(2.4, 2.4, 2.4))
	_add_glb("res://assets/imported/traffic/black_city_car.glb", Vector3(8, 0.1, -10), Vector3(2.4, 2.4, 2.4))
	_add_glb("res://assets/imported/traffic/city_transit_bus.glb", Vector3(4, 0.1, 28), Vector3(2.8, 2.8, 2.8))
	_add_glb("res://assets/imported/npc/group_of_people.glb", Vector3(5, 0.1, -9), Vector3(1.5, 1.5, 1.5))
	_add_label(root_area, "DISTRITO NOCTURNO", Vector3(0, 6, -16))
	_add_label(root_area, "CASA DE DARCK", Vector3(-23, 5, 8))
	_add_label(root_area, "CLUB DE ADRY", Vector3(23, 5, 8))

func _build_home() -> void:
	_add_ground(root_area, Vector3.ZERO, Vector3(22, 0.25, 18), Color("#34383b"))
	var home := _add_glb("res://assets/imported/home/cozy_home_interiors_starter.glb", Vector3(0, 0.15, 0), Vector3.ONE)
	if home == null:
		_add_label(root_area, "MODELO DE CASA PENDIENTE", Vector3(0, 2, 0))
	else:
		_add_label(root_area, "HOGAR DE DARCK", Vector3(0, 4, 0))
	_add_label(root_area, "DORMITORIO / SALA / COCINA", Vector3(0, 0.5, 8))

func _build_club() -> void:
	_add_ground(root_area, Vector3.ZERO, Vector3(28, 0.25, 24), Color("#171719"))
	var club := _add_glb("res://assets/imported/club/nightclub_main_room.glb", Vector3(0, 0.15, -1), Vector3.ONE)
	if club == null:
		_add_label(root_area, "MODELO PRINCIPAL DEL CLUB PENDIENTE", Vector3(0, 2, 0))
	# Wings for the club's other public and restricted rooms. The infernal domain stays hidden.
	_add_box(root_area, Vector3(-10, 2, 0), Vector3(7, 4, 10), Color("#30252a"))
	_add_box(root_area, Vector3(10, 2, 0), Vector3(7, 4, 10), Color("#261d24"))
	_add_box(root_area, Vector3(0, 2, 10), Vector3(22, 4, 5), Color("#211b20"))
	_add_label(root_area, "ADRY | GENTLEMEN'S CLUB", Vector3(0, 5.5, 10))
	_add_label(root_area, "SALÓN PRINCIPAL / FIESTA", Vector3(0, 1.4, -2))
	_add_label(root_area, "ZONA DE ACOMPAÑANTES", Vector3(-10, 4.5, 0))
	_add_label(root_area, "PRIVADOS", Vector3(10, 4.5, 0))
	_add_label(root_area, "VIP / OFICINAS", Vector3(0, 4.5, 10))
	_add_label(root_area, "PASILLO DE SERVICIO RESTRINGIDO", Vector3(0, 1.5, -10))
	_add_glb("res://assets/imported/npc/security_guard.glb", Vector3(0, 0.2, 11), Vector3.ONE)
	_add_glb("res://assets/imported/npc/man_black_suit.glb", Vector3(7, 0.2, 3), Vector3.ONE)
	_add_glb("res://assets/imported/npc/businesswoman.glb", Vector3(-7, 0.2, 3), Vector3.ONE)
	_add_glb("res://assets/imported/npc/woman_casual.glb", Vector3(-10, 0.2, -3), Vector3.ONE)
	_add_glb("res://assets/imported/npc/group_of_people.glb", Vector3(0, 0.2, -4), Vector3(1.1, 1.1, 1.1))
	_add_label(root_area, "EL VELO SIGUE CERRADO", Vector3(0, 3.0, -12))

func _build_lighting() -> void:
	var camera := Camera3D.new()
	camera.position = Vector3(0, 17, 29)
	camera.look_at(Vector3.ZERO, Vector3.UP)
	camera.current = true
	root_area.add_child(camera)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -28, 0)
	sun.light_energy = 0.75 if active_area == CITY_SCENE else 0.45
	root_area.add_child(sun)
	var env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#777b88") if active_area == CITY_SCENE else Color("#30232c")
	environment.ambient_light_energy = 0.55
	env.environment = environment
	root_area.add_child(env)

func _add_glb(path: String, pos: Vector3, scale_value: Vector3) -> Node3D:
	if not ResourceLoader.exists(path):
		return null
	var packed := load(path) as PackedScene
	if packed == null:
		return null
	var instance := packed.instantiate()
	instance.position = pos
	instance.scale = scale_value
	root_area.add_child(instance)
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
	label.font_size = 32
	label.modulate = Color("#f2d6d8")
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	parent.add_child(label)
