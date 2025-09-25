nochase_old_hunt = aitk.hunt
function aitk.hunt(self)
    if self.data.ai.group == "player" and not self.data.ai.mortar then
        self.data.ai.target_coord = nil
        self.target.entity = nil
    end
    return nochase_old_hunt(self)
end

nochase_old_convert = aitk.convert
function aitk.convert( self, hacker, add_control, summon, no_exp, no_drop )
    nochase_old_convert(self, hacker, add_control, summon, no_exp, no_drop)
    if self.listen then
        self.listen.strength = -20
    end
end