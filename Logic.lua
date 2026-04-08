local addonName, LD = ...
LD.logic = LD.logic or {}

-- Returns a list of eligible players for a boss, based on current spec
function LD.logic:GetEligiblePlayers(bossName)
    local group = LD.Roster:GetGroup()
    local eligible = {}

    local bisItems = LD.data.BiS[bossName] or {}

    for player, info in pairs(group) do
        -- Only count current spec
        if bisItems[info.class] and bisItems[info.class][info.spec] then
            table.insert(eligible, player)
        end
    end

    return eligible
end

-- Prints eligible players for a specific boss and loot item
function LD.logic:PrintEligiblePlayersForBoss(itemName, bossName)
    local eligible = {}

    -- Look for players eligible for this boss
    local group = LD.Roster:GetGroup()
    local bisItems = LD.data.BiS[bossName] or {}

    for player, info in pairs(group) do
        -- Only consider players whose current spec has this loot
        if bisItems[info.class] and bisItems[info.class][info.spec] then
            local lootForSpec = bisItems[info.class][info.spec]
            -- If this spec’s BiS matches the item
            if lootForSpec == itemName then
                table.insert(eligible, player)
            end
        end
    end

    if #eligible > 0 then
        DEFAULT_CHAT_FRAME:AddMessage(
            "|cff00ff00LootDaddy|r: "..itemName.." eligible for: "..table.concat(eligible, ", ")
        )
    else
        DEFAULT_CHAT_FRAME:AddMessage(
            "|cff00ff00LootDaddy|r: "..itemName.." has no eligible players!"
        )
    end
end

local frame = CreateFrame("Frame")

-- Keep track of the last boss killed
local lastBoss = nil

-- Only care about raid boss encounters
frame:RegisterEvent("ENCOUNTER_END")
frame:RegisterEvent("LOOT_READY")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "ENCOUNTER_END" then
        local encounterID, encounterName, difficultyID, groupSize, success = ...
        if success == 1 then  -- only trigger on kills
            lastBoss = encounterName
            print("|cff00ff00LootDaddy|r: Boss killed:", encounterName)
        end
    elseif event == "LOOT_READY" then
        if not lastBoss then return end  -- ignore trash loot
        local numItems = GetNumLootItems()
        for slot = 1, numItems do
            local itemLink = GetLootSlotLink(slot)
            if itemLink then
                local itemName = GetItemInfo(itemLink)
                if itemName then
                    PrintEligiblePlayersForBoss(itemName, lastBoss)
                end
            end
        end
        lastBoss = nil  -- reset after processing loot
    end
end)

function LD.logic:GetMyBiSItems()
    local items = {}

    local group = LD.Roster:GetGroup()

    -- find yourself
    for player, info in pairs(group) do
        if UnitName("player") == player then
            local class = info.class
            local spec = info.spec

            for itemID, classes in pairs(LD.Data.BiS) do
                local specs = classes[class]
                if specs then
                    for _, s in ipairs(specs) do
                        if s == spec then
                            table.insert(items, itemID)
                        end
                    end
                end
            end
        end
    end

    return items
end
