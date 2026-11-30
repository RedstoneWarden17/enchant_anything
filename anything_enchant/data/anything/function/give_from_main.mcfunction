summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},Tags:["inf_refund"],PickupDelay:0s}
data modify entity @e[type=item,tag=inf_refund,limit=1] Item set from storage anything:inv main
tag @e[type=item,tag=inf_refund] remove inf_refund
