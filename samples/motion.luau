-- id=learn.motion
-- name=运动数据服务
-- category=开发示例
-- description=将角色运动数据提供给依赖它的脚本。
-- usage=与运动标签一起使用。单独运行没有画面。

weave.provide("learn.motion.read", "number->numbers", function(id)
    local p = weave.game.player(id)
    if p[8] ~= 1 then return {} end
    local vx, vy = p[3], p[4]
    return {math.sqrt(vx * vx + vy * vy), vx, vy}
end, "Player ID to speed, vx and vy in world units per tick. Empty when absent.")
