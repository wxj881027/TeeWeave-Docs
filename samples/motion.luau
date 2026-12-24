-- id=learn.motion
-- name=运动数据服务

weave.provide("learn.motion.read", "number->numbers", function(id)
    local p = weave.game.player(id)
    if p[8] ~= 1 then return {} end
    local vx, vy = p[3], p[4]
    return {math.sqrt(vx * vx + vy * vy), vx, vy}
end, "Player ID to speed, vx and vy in world units per tick. Empty when absent.")
