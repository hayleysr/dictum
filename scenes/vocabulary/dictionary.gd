class_name PowerWordDictionary

# All of the power words in the game go here

var slash = Verb.new("slash", "𐡲𐡫𐡠𐡲𐡧", 5)
var slap = Verb.new("slap", "𐡲𐡫𐡠𐡯", 1)
var push = Verb.new("push", "𐡯𐡴𐡲𐡧", 2)
var know = Know.new()

var verbs: Array = [slash, slap, push]

var shield = Noun.new("shield", "𐡲𐡧𐡨𐡤𐡫𐡣", 2)
var wall = Noun.new("wall", "𐡶𐡠𐡫𐡫", 5)
var invincible = Noun.new("invincible", "𐡨𐡭𐡵𐡨𐡭𐡢𐡨𐡡𐡫𐡤", 10000)

var nouns: Array = [shield, wall, invincible]
