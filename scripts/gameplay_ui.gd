extends CanvasLayer

var time = 0.0

func _process(delta: float) -> void:
	time += delta
	$Label.text = str(int(time))
