data modify storage anything:macro ench set from storage anything:unique queue[0]
function anything:unique_check_one with storage anything:macro
data remove storage anything:unique queue[0]
execute if data storage anything:unique queue[0] run function anything:unique_loop
