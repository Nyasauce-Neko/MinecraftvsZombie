class_name ExplodeParticle
extends GPUParticles2D
func _init() -> void:
	finished.connect(queue_free)
