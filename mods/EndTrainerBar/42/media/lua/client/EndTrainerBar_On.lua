EndTrainerMods = EndTrainerMods or {}
EndTrainerMods.bar = true
-- The list of a server only holds the quickbar and the powers, so friends install two mods.
-- The trainer still works for the owner there: it is enough that it is installed on this computer. It also needs the owner's rights and the key.
if isClient() then
    local ok, m = pcall(getModInfoByID, "EndTrainer")
    EndTrainerMods.trainer = ok and m ~= nil
end
