local addonName, LD = ...
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")

frame:SetScript("OnEvent", function()
    print("LootDaddy Loaded")
end)