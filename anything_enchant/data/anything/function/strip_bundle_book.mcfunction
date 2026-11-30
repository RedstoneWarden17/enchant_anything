summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:bundle",count:1},Tags:["clean_bundle"],PickupDelay:0s}
data modify entity @e[type=item,tag=clean_bundle,limit=1] Item set from entity @s Inventory[{components:{"minecraft:bundle_contents":[{id:"minecraft:enchanted_book"}]}}]

clear @s *[minecraft:bundle_contents~{items:{contains:[{items:"minecraft:enchanted_book"}]}}] 1

data remove entity @e[type=item,tag=clean_bundle,limit=1] Item.components."minecraft:bundle_contents"[{id:"minecraft:enchanted_book"}]
tag @e[type=item,tag=clean_bundle] remove clean_bundle

function anything:spawn_book_bomb
