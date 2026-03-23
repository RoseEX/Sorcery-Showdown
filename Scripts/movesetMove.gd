class_name movesetMove
extends Node

var Projectile = SceneTree.new

enum move_types {
	Melee,
	Projectile,
	Counter,
}

@export_group("Move Info")

##Do i REALLY have to explain this to you.
@export var Move_Name : String
## Pick between different types such as Melee and Projectile.
@export var Move_Type : move_types
## Optional, although filling this helps with the "HELP ME" function.
@export var Move_Description : String

@export_group("Move Values")

@export var Damage : int
## How much damage your move does to Posture, which is 500 by default.
@export var Posture_Damage : int
## Do you want your move to go through block? Enable this.
@export var goesThroughBlock : bool 
## Length in frames, every character moves is animated in 30 fps.
@export var Move_Length : int

@export_group("Hitbox Stuff")

@export var Hitboxes : Array[HitboxData]

@export_group("Projectile Values (IGNORE IF MELEE)")

@export var Projectile_Scene : PackedScene
@export var Projectile_Spawn_Point : Node3D
@export var Projectile_Spawn_Delay : int

@export_group("Particles")

@export var Particles_Scene : PackedScene
@export var Particle_Spawn_Point : Node3D
@export var Particle_Spawn_Time : int

@export_group("Animation")

@export var Animation_Track : Animation
@export var Animation_Length : int
@export var Loop : bool
@export var Animation_Speed : int

@export_group("Sound")

@export var Move_SFX : AudioStream
@export var SFX_Start_Time : int
