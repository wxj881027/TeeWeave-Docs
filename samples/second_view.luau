-- id=learn.view
-- name=双视角练习
-- category=开发示例
-- description=在主画面中绘制另一个角色的视角。
-- usage=连接分身，等两个角色进入地图并出生。

weave.on("hud.draw", function(width, height)
    local active = weave.game.connection()
    if active < 0 then return end
    local h = 68
    local w = h * 16 / 9
    weave.draw.scene(1 - active, -1, width - w - 16, 10,
        w, h, 1.55, 7.5, 0x34445EFF)
end)
