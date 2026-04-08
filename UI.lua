local addonName, LD = ...
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")


frame:SetScript("OnEvent", function()
    print("|cff00ff00LootDaddy Loaded|r")

    -- get your BiS items
    local items = LD.logic:GetMyBiSItems()

    if #items == 0 then
        print("|cff00ff00LootDaddy|r: No BiS items found for your spec.")
        return
    end

    print("|cff00ff00LootDaddy|r: Your BiS items:")

    for _, itemID in ipairs(items) do
        local itemName = LD.Data.ItemNames[itemID] or ("Item "..itemID)
        print(" - " .. itemName)
    end
end)