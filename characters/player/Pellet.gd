# globals/Pellet.gd
class_name Pellet
extends Area3D

var speed := 20.0
var direction := Vector3.ZERO
var distance_limit := 3000.0
var damage := 1

var _distance_traveled := 0.0

func _ready() -> void:
	# Mesh
	var mesh_instance := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.15
	sphere.height = 0.3
	mesh_instance.mesh = sphere
	var material := StandardMaterial3D.new()
	material.albedo_color = Color.BLACK
	mesh_instance.mesh = sphere
	mesh_instance.material_override = material
	
	add_child(mesh_instance)

	# Collision
	var collision := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.15
	collision.shape = shape
	add_child(collision)
	
	
	
	# Signal
	body_entered.connect(_on_body_entered)

func init(dir: Vector3) -> void:
	print('instantiating')
	direction = dir.normalized()

func _process(delta: float) -> void:
	var step = direction * speed * delta
	print("delta: ", delta, " speed: ", speed)
	global_position += step
	_distance_traveled += step.length()
	if _distance_traveled >= distance_limit:
		queue_free()

func _on_body_entered(body: Node) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
	queue_free()
