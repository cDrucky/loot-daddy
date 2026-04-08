local addonName, LD = ...
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("ENCOUNTER_END")
frame:RegisterEvent("LOOT_READY")
frame:RegisterEvent("LOOT_OPENED") -- backup safety

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        print("|cff00ff00LootDaddy Loaded|r")
    end

    if event == "ENCOUNTER_END" then
        local encounterID, encounterName, difficultyID, groupSize, success = ...

        if success == 1 then
            lastBossKilled = encounterName
            print("|cff00ff00LootDaddy|r: Boss killed ->", encounterName)
        end
    end

    if event == "LOOT_READY" or event == "LOOT_OPENED" then
        if not lastBossKilled then
            return -- ignore non-boss loot
        end

        print("|cff00ff00LootDaddy|r: Processing loot for", lastBossKilled)

        local numItems = GetNumLootItems()

        for slot = 1, numItems do
            local itemLink = GetLootSlotLink(slot)

            if itemLink then
                local itemID = tonumber(itemLink:match("item:(%d+):"))

                if itemID then
                    DEFAULT_CHAT_FRAME:AddMessage(
                        "|cffFFD700LootDaddy|r: Found " .. itemLink
                    )

                    LD.Logic:PrintEligiblePlayersForBoss(itemID)
                end
            end
        end

        -- Reset so trash doesn't trigger
        lastBossKilled = nil
    end
end)