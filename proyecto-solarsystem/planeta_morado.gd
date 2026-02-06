extends Sprite2D

@export var centro_sprite: Sprite2D
@export var mi_timer: Timer
@export var radio: float = 100.0

func _process(_delta):
	if mi_timer and centro_sprite:
		var progreso = (mi_timer.wait_time - mi_timer.time_left) / mi_timer.wait_time
		
		var angulo = progreso * 2.0 * PI
		
		# 3. Calculamos la nueva posición relativa al centro
		var nueva_posicion = Vector2(
			cos(angulo) * radio,
			sin(angulo) * radio
		)
		
		# 4. Aplicamos la posición sumándola a la del centro
		global_position = centro_sprite.global_position + nueva_posicion
