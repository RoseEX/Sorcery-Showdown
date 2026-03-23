class_name CursedTechnique
extends Node

@export_group("Info")

@export var CTName : String
## Is this technique boosted by the Six Eyes? (Example: Limitless having less CE drain)
@export var SixEyesBoosted : bool = false
## Optional value, can leave empty if the CT is original content and doesn't have a planned OC.
@export var CTOwner : String
@export var CTDescription : String

@export_group("Combat Info")

@export var Moveset_Handler : MovesetHandler 
