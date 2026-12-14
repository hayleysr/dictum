class_name PowerWordDictionary

# All of the power words in the game go here

var slash = Verb.new("slash", 5)
var slap = Verb.new("slap", 1)
var push = Verb.new("push", 2)
var know = Know.new()

@export var verbs: Array = [slash, slap, push]

var shield = Noun.new("shield", 2)
var wall = Noun.new("wall", 5)
var invincible = Noun.new("invincible", 10000)

@export var nouns: Array = [shield, wall, invincible]
