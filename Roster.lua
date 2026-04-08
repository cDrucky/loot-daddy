local addonName, LD = ...

function LD.Roster:GetGroup()
    local roster = {}

    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do
            local name, _,_,_,_, class = GetRaidRosterInfo(i)
            if name then
                roster[name] = {class = class}
            end
        end
    else
        for i = 0, GetNumSubgroupMembers() do
            local unit = (i == 0) and "player" or "party"..i
            local name = UnitName(unit)
            local _, class = UnitClass(unit)

            if name then
                roster[name] = {class = class}
            end
        end
    end
    return roster
end

