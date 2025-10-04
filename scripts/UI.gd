extends CanvasLayer

signal spin_pressed

var score = 0

@onready var score_label = $ScoreLabel
@onready var spin_button = $SpinButton
@onready var timer_label = $TimerLabel
@onready var timer = $Timer

func _ready():
    update_score(0)
    timer.timeout.connect(_on_timer_timeout)

func update_score(points: int):
    score += points
    score_label.text = "Puntos: %d" % score

func _on_spin_button_pressed():
    spin_button.disabled = true
    spin_pressed.emit()

func _on_timer_timeout():
    # Actualizar contador
    pass

func enable_spin_button():
    spin_button.disabled = false
