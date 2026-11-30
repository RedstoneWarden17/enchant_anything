# Called from the placed_block advancement. Revoke it first so it can trigger again.
advancement revoke @s only anything:aa_airlock

# Only process placements made while the player had an Aqua Affinity item held.
execute if entity @s[tag=holding_aa] run function anything:aa_airlock_clear_ray
