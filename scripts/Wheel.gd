extends RigidBody2D

signal spin_completed(section: int)

var is_spinning = false
var sections = 12  # Ajusta según tu ruleta
var current_section = 0

@onready var sprite = $Sprite2D
@onready var area = $Area2D

func _ready():
    # Configurar física
    angular_damp = 0.8
    gravity_scale = 0
    mass = 10
    
    # Conectar señales
    body_entered.connect(_on_body_entered)

func spin():
    if is_spinning:
        return
        
    is_spinning = true
    var spin_force = randf_range(20, 40)
    apply_torque_impulse(spin_force)

func _on_body_entered(body):
    if is_spinning and linear_velocity.length() < 10:
        is_spinning = false
        current_section = calculate_current_section()
        spin_completed.emit(current_section)

func calculate_current_section() -> int:
    var angle_deg = rad_to_deg(rotation) % 360
    if angle_deg < 0:
        angle_deg += 360
    return int((angle_deg / 360.0) * sections)
