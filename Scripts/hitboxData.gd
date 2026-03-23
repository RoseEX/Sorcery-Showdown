class_name HitboxData
extends Node

enum hitboxTypes {
	SingleHit,
	MultiHit,
	Parry,
	Grab
}

@export var Hitbox_Node : CollisionShape3D
@export var Hitbox_Start_Time : int
@export var Hitbox_End_Time : int
@export var Hitbox_Type : hitboxTypes
