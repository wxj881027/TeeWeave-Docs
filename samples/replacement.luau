-- id=learn.hud
-- name=最小替换练习
-- category=开发示例
-- description=用一行玩家名称替换原版 HUD。
-- usage=进入地图后查看。停用或选择原版可恢复原有 HUD。
-- replaces=hud
-- default=0

weave.on("hud.replace", function(w, h)
    local id = weave.game.local_id()
    if id < 0 then return false end
    local p = weave.game.player(id)
    if p[8] ~= 1 then return false end
    weave.draw.text(12, 18, 10, "玩家 " .. weave.game.name(id), 0xFFFFFFFF)
    return true
end)
