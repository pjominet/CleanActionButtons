local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")

local prefixes = {
    "ActionButton",
    "MultiBarBottomLeftButton",
    "MultiBarBottomRightButton",
    "MultiBarRightButton",
    "MultiBarLeftButton",
    "PetActionButton",
    "MultiCastActionButton",
    "StanceButton",
    "BonusActionButton",
    "PossessButton",
}

-- remove hotkey label and range indicator
local function HideButtonHotkey(button)
	local hotkey = _G[button:GetName().."HotKey"]
	if not hotkey then return end
    hotkey:Hide()
end

-- remove macro text
local function HideMacroText(button)
	local macroText = _G[button:GetName().."Name"]
	if not macroText then return end
	macroText:Hide()
end

local function HideAllButtonTexts()
    for _, prefix in ipairs(prefixes) do
        for i = 1, 12 do
			local button = _G[prefix..i]
			if not button then return end
		
			HideButtonHotkey(button)
			HideMacroText(button)
        end
    end
end

frame:SetScript("OnEvent", function()
    HideAllButtonTexts()
end)

hooksecurefunc("ActionButton_UpdateRangeIndicator", function(self)
    local button = _G[self:GetName()]
    HideButtonHotkey(button)
	HideMacroText(button)
end)
