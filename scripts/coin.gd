## Coin pickup area.
## On player overlap, applies a scale boost to the player and removes the coin.
extends Area2D

## Uniform scale boost applied to the player on pickup.
@export var scale_boost: float = 0.1

## Signal handler: triggered when a physics body enters this area.
func _on_body_entered(body: Node2D) -> void:
	# Apply a uniform scale increase.
	body.scale *= 1.0 + scale_boost
	
	# Remove the coin after pickup.
	queue_free()
