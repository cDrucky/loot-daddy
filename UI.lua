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

frame:RegisterEvent("LOOT_OPENED")
frame:RegisterEvent("LOOT_READY")
frame:SetScript("OnEvent", function(self, event)
    
    if event == "LOOT_READY" then
        print("|cff00ff00LootDaddy|r: Loot detected!")

        local numItems = GetNumLootItems()

        for slot = 1, numItems do
            local itemLink = GetLootSlotLink(slot)

            if itemLink then
                local itemID = tonumber(itemLink:match("item:(%d+):"))
                local itemName = GetItemInfo(itemLink) or itemLink

                print(" - Found:", itemName, "("..itemID..")")

                if itemID then
                    LD.Logic:PrintEligiblePlayersForBoss(itemID, itemName)
                end
            end
        end
    end
end)