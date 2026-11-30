data modify entity @s pickup set value 0b
execute at @p run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:trident",count:1},Tags:["inf_refund"],PickupDelay:0s}
data modify entity @e[type=item,tag=inf_refund,limit=1] Item set from entity @s item
tag @e[type=item,tag=inf_refund] remove inf_refund
