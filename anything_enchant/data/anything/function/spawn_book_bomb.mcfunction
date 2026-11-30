summon minecraft:item_display ~ ~1 ~ {Tags:["dup_book_bomb","new_bomb"],Glowing:1b,glow_color_override:16733525,item:{id:"minecraft:enchanted_book",count:1,components:{"minecraft:enchantment_glint_override":true}}}
scoreboard players set @e[type=minecraft:item_display,tag=new_bomb,limit=1] bomb_timer 60
tag @e[type=minecraft:item_display,tag=new_bomb] remove new_bomb
playsound minecraft:entity.tnt.primed master @a ~ ~ ~ 1 1.2
