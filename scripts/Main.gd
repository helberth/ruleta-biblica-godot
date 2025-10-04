extends Node2D

@onready var wheel = $Wheel
@onready var ui = $UI
@onready var audio_player = $AudioStreamPlayer

func _ready():
    # Conectar señales
    wheel.spin_completed.connect(_on_spin_completed)
    ui.spin_pressed.connect(_on_spin_pressed)
    
    # Cargar sonidos
    var spin_sound = preload("res://assets/sounds/wheel_spin.wav")
    audio_player.stream = spin_sound

func _on_spin_pressed():
    if not wheel.is_spinning:
        wheel.spin()
        audio_player.play()

func _on_spin_completed(section: int):
    print("Sección seleccionada: ", section)
    ui.update_score(calculate_points(section))

func calculate_points(section: int) -> int:
    # Lógica para calcular puntos basada en la sección
    return section * 10
