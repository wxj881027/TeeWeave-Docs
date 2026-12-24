-- id=learn.hud
-- name=最小替换练习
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
