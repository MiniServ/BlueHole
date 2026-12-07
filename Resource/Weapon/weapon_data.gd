extends Resource

class_name WeaponData

static var weapons: Dictionary = {
	"aura": preload("res://Resource/Weapon/aura.gd").new(),
	"auto": preload("res://Resource/Weapon/autonomous.gd").new(),
	"direct": preload("res://Resource/Weapon/directional.gd").new(),
	"fall": preload("res://Resource/Weapon/fall.gd").new(),
	"homing": preload("res://Resource/Weapon/homing.gd").new(),
	"orbit": preload("res://Resource/Weapon/orbit.gd").new(),
	"random": preload("res://Resource/Weapon/random.gd").new(),
	"target": preload("res://Resource/Weapon/targeted.gd").new(),
	"throw": preload("res://Resource/Weapon/throw.gd").new(),
}
