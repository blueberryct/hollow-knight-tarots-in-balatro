

    SMODS.Atlas { key = "hk_tarots", path = "hktarots.png", px = 426, py = 570 }


local HR_TAROTS = {
    "c_fool", "c_magician", "c_high_priestess", "c_empress", "c_emperor",
    "c_heirophant", "c_lovers", "c_chariot", "c_justice", "c_hermit",
    "c_wheel_of_fortune", "c_strength", "c_hanged_man", "c_death",
    "c_temperance", "c_devil", "c_tower", "c_star", "c_moon", "c_sun",
    "c_judgement", "c_world",
}

for _, key in ipairs(HR_TAROTS) do
    SMODS.Consumable:take_ownership(key, { atlas = "hkt_hk_tarots" }, true)
end

    
local HR_SCALE = 6


local old_draw_shader = Sprite.draw_shader
function Sprite:draw_shader(...)
    if not (self.atlas and self.atlas.key == "hkt_hk_tarots") then
        return old_draw_shader(self, ...)
    end

    local orig_pos, orig_dims = self.get_pos_pixel, self.get_image_dims
    self.get_pos_pixel = function(me)
    local d = orig_pos(me)
    return { d[1], d[2], d[3] / HR_SCALE, d[4] / HR_SCALE }
end
self.get_image_dims = function(me)
    local d = orig_dims(me)
    return { d[1] / HR_SCALE, d[2] / HR_SCALE }
end

    local ret = old_draw_shader(self, ...)

    self.get_pos_pixel, self.get_image_dims = nil, nil
    return ret
end