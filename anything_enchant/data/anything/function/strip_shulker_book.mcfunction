summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:shulker_box",count:1},Tags:["clean_shulker"],PickupDelay:0s}
data modify entity @e[type=item,tag=clean_shulker,limit=1] Item set from entity @s Inventory[{components:{"minecraft:container":[{item:{id:"minecraft:enchanted_book"}}]}}]

clear @s *[minecraft:container~{items:{contains:[{items:"minecraft:enchanted_book"}]}}] 1

data remove entity @e[type=item,tag=clean_shulker,limit=1] Item.components."minecraft:container"[{item:{id:"minecraft:enchanted_book"}}]
tag @e[type=item,tag=clean_shulker] remove clean_shulker

function anything:spawn_book_bomb
