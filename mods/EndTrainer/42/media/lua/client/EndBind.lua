-- The three mods belong together: ticking or unticking one of them does the same to the other two (single player lists and the list of a hosted server).
-- The same file is in all three mods, the game loads it once.
local M = ModSelector and ModSelector.Model
if M and M.forceActivateMods and not M.endBind then
    local ALL = { EndTrainer = true, EndTrainerBar = true, EndEsper = true }
    local orig = M.forceActivateMods
    M.endBind = orig
    function M:forceActivateMods(info, on)
        orig(self, info, on)
        local id = info and info:getId()
        if not ALL[id] or self.endBusy then return end
        self.endBusy = true
        for other in pairs(ALL) do
            local q = other ~= id and self.mods and self.mods[other]
            if q and self:isModActive(other) ~= self:isModActive(id) then orig(self, q.modInfo, self:isModActive(id)) end
        end
        self.endBusy = nil
    end
end
