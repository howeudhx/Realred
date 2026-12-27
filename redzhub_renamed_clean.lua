-- discord.gg/syncrypt

-- TODO: Replace CORE FILE HERE with the actual core script URL.
loadstring(game:HttpGet("https://raw.githubusercontent.com/howeudhx/Realred/refs/heads/main/core_renamed_clean.lua"))()

-- TODO: Replace UI FILE HERE with the actual UI library URL.
local window = loadstring(game:HttpGet("https://raw.githubusercontent.com/howeudhx/Realred/refs/heads/main/ui_redesing_clean.lua"))():MakeWindow({
	Title = "Redz Hub : Blox Fruits",
	SubTitle = "Renamed All",
	SaveFolder = "oknaiget.json"
})

window:NewMinimizer({
	KeyCode = Enum.KeyCode.LeftControl
}):CreateMobileMinimizer({
	Image = "rbxassetid://132684424743910",
	BackgroundColor3 = Color3.fromRGB(25, 25, 25)
})

local tabs = {
	Info = window:MakeTab({
		Title = "Info And Status",
		Icon = "Info"
	}),
	Main = window:MakeTab({
		Title = "Farming",
		Icon = "rbxassetid://7733960981"
	}),
	Settings = window:MakeTab({
		Title = "Setting",
		Icon = "rbxassetid://7734053495"
	}),
	Fish = window:MakeTab({
		Title = "Fishing",
		Icon = "rbxassetid://127664059821666"
	}),
	Quests = window:MakeTab({
		Title = "Quest And Item",
		Icon = "rbxassetid://13075622619"
	}),
	SeaEvent = window:MakeTab({
		Title = "Sea Event",
		Icon = "waves"
	}),
	Prehistoric = window:MakeTab({
		Title = "Volcano Event",
		Icon = "tent"
	}),
	Race = window:MakeTab({
		Title = "Mirage And Race",
		Icon = "rbxassetid://11162889532"
	}),
	Esp = window:MakeTab({
		Title = "Stats And Esp",
		Icon = "rbxassetid://7040410130"
	}),
	Raids = window:MakeTab({
		Title = "Fruit And Raid",
		Icon = "rbxassetid://11155986081"
	}),
	Combat = window:MakeTab({
		Title = "Local Player",
		Icon = "rbxassetid://13075651575"
	}),
	Travel = window:MakeTab({
		Title = "Teleport",
		Icon = "locate"
	}),
	Shop = window:MakeTab({
		Title = "Shopping",
		Icon = "rbxassetid://6031265976"
	}),
	Misc = window:MakeTab({
		Title = "Miscellaneous",
		Icon = "rbxassetid://10709783577"
	})
}

tabs.Info:AddSection("Status Server")
tabs.Info:AddButton({
	Name = "Discord Community",
	Description = "Copy link discord community",
	Callback = function()
		setclipboard("https://discord.gg/SE3Fg6nfWD")
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Discord Community",
			Text = "Link discord copied successfully!",
			Duration = 5
		})
	end
})

local gameTimeParagraph_v3 = tabs.Info:AddParagraph("Game Time", "")

UpdateGameTime = function()
	local elapsedGameSeconds_v4 = math.floor(workspace.DistributedGameTime + 0.5)

	gameTimeParagraph_v3:SetDesc(math.floor(elapsedGameSeconds_v4 / 3600) % 24 .. " Hour (h) " .. math.floor(elapsedGameSeconds_v4 / 60) % 60 .. " Minute (m) " .. math.floor(elapsedGameSeconds_v4 / 1) % 60 .. " Second (s)")
end
spawn(function()
	while true do
		UpdateGameTime()
		wait(1)
	end
end)

do
	local mirageIslandParagraph_v5 = tabs.Info:AddParagraph("Mirage Island", "Status: ")
	local previousMirageIslandStatus = ""

	spawn(function()
		pcall(function()
			while true do
				wait(1)

				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") ~= nil and "✅" or "❌"

				if status ~= previousMirageIslandStatus then
					mirageIslandParagraph_v5:SetDesc("Status: " .. status)
					previousMirageIslandStatus = status
				end
			end
		end)
	end)
end

do
	local kitsuneIslandParagraph_v8 = tabs.Info:AddParagraph("Kitsune Island", "Status: ")
	local previousKitsuneIslandStatus = ""

	spawn(function()
		while task.wait(1) do
			pcall(function()
				local status = game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and "✅" or "❌"

				if status ~= previousKitsuneIslandStatus then
					kitsuneIslandParagraph_v8:SetDesc("Status: " .. status)
					previousKitsuneIslandStatus = status
				end
			end)
		end
	end)
end

do
	local prehistoricIslandParagraph_v11 = tabs.Info:AddParagraph("Prehistoric Island", "Status: ")
	local previousPrehistoricIslandStatus = ""

	task.spawn(function()
		while task.wait(1) do
			pcall(function()
				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") and "✅" or "❌"

				if status ~= previousPrehistoricIslandStatus then
					prehistoricIslandParagraph_v11:SetDesc("Status: " .. status)
					previousPrehistoricIslandStatus = status
				end
			end)
		end
	end)
end

do
	local frozenDimensionParagraph_v14 = tabs.Info:AddParagraph("Frozen Dimension", "Status: ")
	local previousFrozenDimensionStatus = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local status = game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") and "✅" or "❌"

				if status ~= previousFrozenDimensionStatus then
					frozenDimensionParagraph_v14:SetDesc("Status: " .. status)
					previousFrozenDimensionStatus = status
				end
			end)
		end
	end)
end

do
	local ripIndraParagraph_v17 = tabs.Info:AddParagraph("Rip Indra", "Status: ")
	local previousRipIndraStatus = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local RipIndraTrueForm = game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form")

				RipIndraTrueForm = (RipIndraTrueForm or game:GetService("Workspace").Enemies:FindFirstChild("rip_indra")) and "✅" or "❌"

				if RipIndraTrueForm ~= previousRipIndraStatus then
					ripIndraParagraph_v17:SetDesc("Status: " .. RipIndraTrueForm)
					previousRipIndraStatus = RipIndraTrueForm
				end
			end)
		end
	end)
end

do
	local doughKingParagraph_v20 = tabs.Info:AddParagraph("Dough King", "Status: ")
	local previousDoughKingStatus = ""

	spawn(function()
		while wait(1) do
			pcall(function()
				local status = (game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") or game:GetService("Workspace").Enemies:FindFirstChild("Dough King")) and "✅" or "❌"

				if status ~= previousDoughKingStatus then
					doughKingParagraph_v20:SetDesc("Status: " .. status)
					previousDoughKingStatus = status
				end
			end)
		end
	end)
end

local fullMoonParagraph_v23 = tabs.Info:AddParagraph("Full Moon", "")

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local MoonTextureId = game:GetService("Lighting").Sky.MoonTextureId
			local fullMoonDescription = "Moon: 0/5"

			if MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
				fullMoonDescription = "Moon: 5/5 (Full Moon) ✅"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
				fullMoonDescription = "Moon: 4/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
				fullMoonDescription = "Moon: 3/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
				fullMoonDescription = "Moon: 2/5"
			elseif MoonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
				fullMoonDescription = "Moon: 1/5"
			end

			fullMoonParagraph_v23:SetDesc(fullMoonDescription)
		end)
	end
end)

local legendarySwordParagraph_v26 = tabs.Info:AddParagraph("Legendary Sword", "Status: ")

spawn(function()
	while wait(5) do
		pcall(function()
			local legendarySwordStatusItems = {}

			for _, v in ipairs({
				"Shizu",
				"Saishi",
				"Oroshi"
			}) do
				if GetWP(v) then
					table.insert(legendarySwordStatusItems, v .. " ✅")
				end
			end

			legendarySwordParagraph_v26:SetDesc(#legendarySwordStatusItems > 0 and table.concat(legendarySwordStatusItems, ", ") or "Not Found")
		end)
	end
end)

do
	local cakePrinceParagraph_v30 = tabs.Info:AddParagraph("Cake Prince", "")

	spawn(function()
		while wait(1) do
			local ok, result = pcall(function()
				return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
			end)
			local cakePrinceDescription = "Cake Prince: ✅"

			if ok and type(result) == "string" and string.len(result) >= 86 then
				cakePrinceDescription = "Killed: " .. string.sub(result, 39, 41)
			end

			cakePrinceParagraph_v30:SetDesc(cakePrinceDescription)
		end
	end)
end

local Bone_ = tabs.Info:AddParagraph("Bone", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")

			Bone_:SetDesc("You Have: " .. tostring(response) .. " Bones")
		end)
	end
end)
WeaponDropdown = tabs.Main:AddDropdown({
	Name = "Select Weapon",
	Options = {
		"Melee",
		"Sword",
		"Blox Fruit",
		"Gun"
	},
	Default = "Melee",
	Callback = function(selectedWeapon_p1)
		_G.ChooseWP = selectedWeapon_p1
	end
})
tabs.Main:AddDropdown({
	Name = "UI Scale",
	Options = {
		"Small",
		"Normal",
		"Big"
	},
	Default = "Normal",
	Callback = function(uiScaleOption_p2)
		window:SetUIScale(({
			Small = 0.8,
			Normal = 1,
			Big = 1.2
		})[uiScaleOption_p2])
	end
})
tabs.Main:AddSection("Farming")
FarmLevel = tabs.Main:AddToggle({
	Name = "Auto Farm Level",
	Description = "",
	Default = false,
	Callback = function(isLevelEnabled_p3)
		_G.Level = isLevelEnabled_p3

		if not isLevelEnabled_p3 then
			alreadyTeleported = false
			teleporting = false
		end
	end
})
ClosetMons = tabs.Main:AddToggle({
	Name = "Auto Farm Nearest",
	Description = "",
	Default = false,
	Callback = function(isAutoFarmNearEnabled_p4)
		_G.AutoFarmNear = isAutoFarmNearEnabled_p4
	end
})
FactoryRaids = tabs.Main:AddToggle({
	Name = "Auto Factory Raid",
	Description = "",
	Default = false,
	Callback = function(isAutoFactoryEnabled_p5)
		_G.AutoFactory = isAutoFactoryEnabled_p5
	end
})
CastleRaids = tabs.Main:AddToggle({
	Name = "Auto Pirate Raid",
	Description = "",
	Default = false,
	Callback = function(isAutoRaidCastleEnabled_p6)
		_G.AutoRaidCastle = isAutoRaidCastleEnabled_p6
	end
})
Ecto = tabs.Main:AddToggle({
	Name = "Auto Farm Ectoplasm",
	Description = "",
	Default = false,
	Callback = function(isAutoEctoplasmEnabled_p7)
		_G.AutoEctoplasm = isAutoEctoplasmEnabled_p7
	end
})
tabs.Main:AddSection("Chest")
ChestTW = tabs.Main:AddToggle({
	Name = "Auto Farm Chest",
	Description = "",
	Default = false,
	Callback = function(isAutoFarmChestEnabled_p8)
		_G.AutoFarmChest = isAutoFarmChestEnabled_p8
	end
})
ChestBP = tabs.Main:AddToggle({
	Name = "Auto Chest Bypass",
	Description = "",
	Default = false,
	Callback = function(isAutoChestBPEnabled_p9)
		_G.AutoChestBP = isAutoChestBPEnabled_p9

		if isAutoChestBPEnabled_p9 then
			local LocalPlayer = game:GetService("Players").LocalPlayer
			local isEnabled_u37 = false
			local emptyTable_t3 = {}
			local isEnabled_u39 = true

			local function localFunction40_v40()
				if not LocalPlayer.Character then
					LocalPlayer.CharacterAdded:Wait()
				end

				LocalPlayer.Character:WaitForChild("HumanoidRootPart")

				return LocalPlayer.Character
			end
			local function localFunction41_v41()
				if isEnabled_u39 then
					isEnabled_u39 = false

					for _, descendant in pairs(game:GetDescendants()) do
						if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
							table.insert(emptyTable_t3, descendant)
						end
					end
				end

				local emptyTable_t4 = {}

				for _, v in pairs(emptyTable_t3) do
					if v:FindFirstChild("TouchInterest") then
						table.insert(emptyTable_t4, v)
					end
				end

				local LowerTorso = localFunction40_v40().LowerTorso

				table.sort(emptyTable_t4, function(anonymousFunctionArgument1_p10, anonymousFunctionArgument2_p11)
					return (LowerTorso.Position - anonymousFunctionArgument1_p10.Position).Magnitude < (LowerTorso.Position - anonymousFunctionArgument2_p11.Position).Magnitude
				end)

				return emptyTable_t4
			end
			local function localFunction48_v48()
				if isEnabled_u37 then
					return
				end

				isEnabled_u37 = true
				task.spawn(function()
					while _G.AutoChestBP and LocalPlayer.Character and LocalPlayer.Character.Parent do
						local v41Result_v49 = localFunction41_v41()

						if #v41Result_v49 > 0 then
							localFunction40_v40().HumanoidRootPart.CFrame = v41Result_v49[1].CFrame
						end

						task.wait(0.1)
					end

					isEnabled_u37 = false
				end)
			end

			LocalPlayer.CharacterAdded:Connect(function()
				localFunction40_v40()
				task.wait(0.5)

				if _G.AutoChestBP then
					localFunction48_v48()
				end
			end)
			localFunction48_v48()
		end
	end
})
StopI = tabs.Main:AddToggle({
	Name = "Stop Farm for FOD & Chalice",
	Description = "",
	Default = true,
	Callback = function(isStopWhenChaliceEnabled_p12)
		_G.StopWhenChalice = isStopWhenChaliceEnabled_p12
	end
})
tabs.Main:AddSection("Berry")
Berry = tabs.Main:AddToggle({
	Name = "Auto Farm Berry",
	Description = "",
	Default = false,
	Callback = function(isAutoBerryEnabled_p13)
		_G.AutoBerry = isAutoBerryEnabled_p13
	end
})

do
	BerryH = tabs.Main:AddToggle({
		Name = "Auto Farm Berry + Hop",
		Description = "",
		Default = false,
		Callback = function(isAutoBerryHEnabled_p14)
			_G.AutoBerryH = isAutoBerryHEnabled_p14
		end
	})
end

tabs.Main:AddSection("Farm Mob")

do
	if World1 then
		tabs.Main:AddDropdown({
			Name = "Select Mob",
			Default = Bandit,
			Options = {
				"Bandit",
				"Monkey",
				"Gorilla",
				"Pirate",
				"Brute",
				"Desert Bandit",
				"Desert Officer",
				"Snow Bandit",
				"Snowman",
				"Chief Petty Officer",
				"Sky Bandit",
				"Dark Master",
				"Toga Warrior",
				"Gladiator",
				"Military Soldier",
				"Military Spy",
				"Fishman Warrior",
				"Fishman Commando",
				"God's Guard",
				"Shanda",
				"Royal Squad",
				"Royal Soldier",
				"Galley Pirate",
				"Galley Captain"
			},
			Callback = function(isEnabled_p15)
				getgenv().SelectMob = isEnabled_p15
			end
		})
	end
end

if World2 then
	tabs.Main:AddDropdown({
		Name = "Select Mob",
		Default = Raider,
		Options = {
			"Raider",
			"Mercenary",
			"Swan Pirate",
			"Factory Staff",
			"Marine Lieutenant",
			"Marine Captain",
			"Zombie",
			"Vampire",
			"Snow Trooper",
			"Winter Warrior",
			"Lab Subordinate",
			"Horned Warrior",
			"Magma Ninja",
			"Lava Pirate",
			"Ship Deckhand",
			"Ship Engineer",
			"Ship Steward",
			"Ship Officer",
			"Arctic Warrior",
			"Snow Lurker",
			"Sea Soldier",
			"Water Fighter"
		},
		Callback = function(callbackValue1_p16)
			getgenv().SelectMob = callbackValue1_p16
		end
	})
end

if World3 then
	tabs.Main:AddDropdown({
		Name = "Select Mob",
		Options = {
			"Pirate Millionaire",
			"Dragon Crew Warrior",
			"Dragon Crew Archer",
			"Female Islander",
			"Giant Islander",
			"Marine Commodore",
			"Marine Rear Admiral",
			"Fishman Raider",
			"Fishman Captain",
			"Forest Pirate",
			"Mythological Pirate",
			"Jungle Pirate",
			"Musketeer Pirate",
			"Reborn Skeleton",
			"Living Zombie",
			"Demonic Soul",
			"Posessed Mummy",
			"Peanut Scout",
			"Peanut President",
			"Ice Cream Chef",
			"Ice Cream Commander",
			"Cookie Crafter",
			"Cake Guard",
			"Baking Staff",
			"Head Baker",
			"Cocoa Warrior",
			"Chocolate Bar Battler",
			"Sweet Thief",
			"Candy Rebel",
			"Candy Pirate",
			"Snow Demon",
			"Isle Outlaw",
			"Island Boy",
			"Sun-kissed Warrior",
			"Isle Champion"
		},
		Callback = function(callbackValue1_p17)
			getgenv().SelectMob = callbackValue1_p17
		end
	})
end

tabs.Main:AddToggle({
	Name = "Auto Farm Mob",
	Default = false,
	Callback = function(isAutoKillMobEnabled_p18)
		_G.AutoKillMob = isAutoKillMobEnabled_p18
	end
})
tabs.Main:AddSection("Farm Island")

local function localFunction50_v50()
	local emptyTable_t5 = {}
	local Island = Core.Island or {}

	for k in pairs(Island) do
		table.insert(emptyTable_t5, k)
	end

	table.sort(emptyTable_t5)

	return emptyTable_t5
end

tabs.Main:AddDropdown({
	Name = "Select Island",
	Options = localFunction50_v50(),
	Callback = function(selectedIsland_p19)
		_G.SelectIsland = selectedIsland_p19
	end
})
tabs.Main:AddToggle({
	Name = "Auto Farm Island",
	Default = false,
	Callback = function(isAutoFarmIslandEnabled_p20)
		_G.AutoFarmIsland = isAutoFarmIslandEnabled_p20
	end
})
tabs.Main:AddSection("Elite Hunter")

local eliteHunterParagraph_v54 = tabs.Main:AddParagraph("Elite Hunter", "Status: ❌ | Killed: 0")

spawn(function()
	while wait(1) do
		local replicatedStorageService_v55 = (game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") or game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") or game:GetService("ReplicatedStorage"):FindFirstChild("Urban") or game:GetService("Workspace").Enemies:FindFirstChild("Diablo") or game:GetService("Workspace").Enemies:FindFirstChild("Deandre") or game:GetService("Workspace").Enemies:FindFirstChild("Urban")) and "✅" or "❌"
		local ok, result = pcall(function()
			return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
		end)

		eliteHunterParagraph_v54:SetDesc("Status: " .. replicatedStorageService_v55 .. " | Killed: " .. tostring(ok and result or 0))
	end
end)
EliteQ = tabs.Main:AddToggle({
	Name = "Auto Farm Elite Hunter",
	Description = "",
	Default = false,
	Callback = function(isFarmEliteHuntEnabled_p21)
		_G.FarmEliteHunt = isFarmEliteHuntEnabled_p21
	end
})
EliteH = tabs.Main:AddToggle({
	Name = "Auto Farm Elite Hunter + Hop",
	Description = "",
	Default = false,
	Callback = function(isFarmEliteHEnabled_p22)
		_G.FarmEliteH = isFarmEliteHEnabled_p22
	end
})
tabs.Main:AddSection("Rip Indra")
tabs.Main:AddToggle({
	Name = "Auto Farm Rip Indra",
	Description = "",
	Default = false,
	Callback = function(isAutoRipIngayEnabled_p23)
		_G.AutoRipIngay = isAutoRipIngayEnabled_p23
	end
})
tabs.Main:AddToggle({
	Name = "Auto Unlocked Haki",
	Description = "",
	Default = false,
	Callback = function(isAutoUnHakiEnabled_p24)
		_G.AutoUnHaki = isAutoUnHakiEnabled_p24
	end
})
tabs.Main:AddSection("Cake Prince")

do
	local cakePrincesParagraph_v58 = tabs.Main:AddParagraph("Cake Princes", "")

	spawn(function()
		while wait(0.2) do
			pcall(function()
				local matchResult_v59 = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

				if matchResult_v59 then
					cakePrincesParagraph_v58:SetDesc("Killed : " .. (500 - tonumber(matchResult_v59) or 0))
				end
			end)
		end
	end)
end

Cake = tabs.Main:AddToggle({
	Name = "Auto Farm Cake Prince",
	Description = "",
	Default = false,
	Callback = function(isAuto_Cake_PrinceEnabled_p25)
		_G.Auto_Cake_Prince = isAuto_Cake_PrinceEnabled_p25
	end
})

do
	CakeQ = tabs.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = false,
		Callback = function(isAcceptQuestCEnabled_p26)
			_G.AcceptQuestC = isAcceptQuestCEnabled_p26
		end
	})
end

CakeSM = tabs.Main:AddToggle({
	Name = "Auto Summon Cake Prince",
	Description = "",
	Default = false,
	Callback = function(isAutoSpawnCPEnabled_p27)
		_G.AutoSpawnCP = isAutoSpawnCPEnabled_p27
	end
})
tabs.Main:AddToggle({
	Name = "Auto Farm Dough King",
	Default = false,
	Callback = function(isAutoAttackDoughKingEnabled_p28)
		_G.AutoAttackDoughKing = isAutoAttackDoughKingEnabled_p28
	end
})
tabs.Main:AddToggle({
	Name = "Auto Farm Dough King Fully",
	Default = false,
	Callback = function(isAutoDoughKingEnabled_p29)
		_G.AutoDoughKing = isAutoDoughKingEnabled_p29
	end
})
tabs.Main:AddToggle({
	Name = "Auto Farm Dough King + Hop",
	Default = false,
	Callback = function(isAutoHop_DoughEnabled_p30)
		_G.AutoHop_Dough = isAutoHop_DoughEnabled_p30
	end
})
tabs.Main:AddSection("Bone")

local Bones = tabs.Main:AddParagraph("Bones", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")

			Bones:SetDesc("Bones : " .. tostring(response))
		end)
	end
end)

do
	tabs.Main:AddToggle({
		Name = "Auto Farm Bone",
		Description = "",
		Default = false,
		Callback = function(isAutoFarm_BoneEnabled_p31)
			_G.AutoFarm_Bone = isAutoFarm_BoneEnabled_p31
		end
	})
end

do
	BoneQ = tabs.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = false,
		Callback = function(isAcceptQuestBEnabled_p32)
			_G.AcceptQuestB = isAcceptQuestBEnabled_p32
		end
	})
end

RanBone = tabs.Main:AddToggle({
	Name = "Auto Random Bones",
	Description = "",
	Default = false,
	Callback = function(isAuto_Random_BoneEnabled_p33)
		_G.Auto_Random_Bone = isAuto_Random_BoneEnabled_p33
	end
})

do
	tabs.Main:AddToggle({
		Name = "Auto Soul Reaper",
		Description = "",
		Default = false,
		Callback = function(isAutoHytHallowEnabled_p34)
			_G.AutoHytHallow = isAutoHytHallowEnabled_p34
		end
	})
end

Lucky = tabs.Main:AddToggle({
	Name = "Auto Try Luck Gravestone",
	Description = "",
	Default = false,
	Callback = function(tryLuckyValue_p35)
		_G.TryLucky = tryLuckyValue_p35
	end
})
Pray = tabs.Main:AddToggle({
	Name = "Auto Pray Gravestone",
	Description = "",
	Default = false,
	Callback = function(prayingValue_p36)
		_G.Praying = prayingValue_p36
	end
})
tabs.Main:AddSection("Tyrant of the Skies")

local bossSpawnParagraph_v62 = tabs.Main:AddParagraph("Boss Spawn", "")

spawn(function()
	pcall(function()
		while wait(1) do
			if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
				bossSpawnParagraph_v62:SetDesc("✅")
			else
				bossSpawnParagraph_v62:SetDesc("❌")
			end
		end
	end)
end)

do
	local checkStatusEyesParagraph_v63 = tabs.Main:AddParagraph("Check Status Eyes", "")

	task.spawn(function()
		local isEnabled_v64 = false

		while task.wait(1) do
			local ok, result, result2 = pcall(Check_Eye)

			if ok then
				checkStatusEyesParagraph_v63:SetDesc("Eyes: " .. result .. "/4")

				if result2 then
					if not isEnabled_v64 then
						isEnabled_v64 = true

						continue
					end
				end

				if not result2 then
					isEnabled_v64 = false
				end
			end
		end
	end)
end

FarmTyrant = tabs.Main:AddToggle({
	Name = "Auto Farm Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = function(isFarmTyrantEnabled_p37)
		_G.FarmTyrant = isFarmTyrantEnabled_p37
	end
})
FarmPhaBinh = tabs.Main:AddToggle({
	Name = "Auto Summon Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = function(isFarmPhaBinhEnabled_p38)
		_G.FarmPhaBinh = isFarmPhaBinhEnabled_p38
	end
})
tabs.Main:AddSection("Material")
Test = tabs.Main:AddDropdown({
	Name = "Select Material",
	Description = "",
	Options = MaterialList,
	Callback = function(isEnabled_p39)
		getgenv().SelectMaterial = isEnabled_p39
	end
})
Toggle = tabs.Main:AddToggle({
	Name = "Auto Farm Material",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p40)
		getgenv().AutoMaterial = isEnabled_p40
	end
})
tabs.Main:AddSection("Boss")
BossDropdown = tabs.Main:AddDropdown({
	Name = "Select Boss",
	Description = "",
	Options = BossList,
	Callback = function(isFindBossEnabled_p41)
		_G.FindBoss = isFindBossEnabled_p41
	end
})
FarmBoss = tabs.Main:AddToggle({
	Name = "Auto Farm Boss",
	Description = "",
	Default = false,
	Callback = function(isFarmBossEnabled_p42)
		_G.FarmBoss = isFarmBossEnabled_p42
	end
})

do
	BossQ = tabs.Main:AddToggle({
		Name = "Accept Quests",
		Description = "",
		Default = true,
		Callback = function(isAcceptQuestBossEnabled_p43)
			_G.AcceptQuestBoss = isAcceptQuestBossEnabled_p43
		end
	})
end

FarmAllBoss = tabs.Main:AddToggle({
	Name = "Auto Farm All Boss",
	Default = false,
	Callback = function(isAutoFarmAllBossEnabled_p44)
		_G.AutoFarmAllBoss = isAutoFarmAllBossEnabled_p44
	end
})
tabs.Main:AddSection("Mastery")
tabs.Main:AddDropdown({
	Name = "Choose Island",
	Description = "",
	Options = {
		"Cake",
		"Bone"
	},
	Default = Bone,
	Callback = function(isEnabled_p45)
		SelectIsland = isEnabled_p45
	end
})

do
	tabs.Main:AddSlider({
		Title = "NPC Health % Switch to Weapon",
		Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
		Min = 10,
		Max = 95,
		Default = 70,
		Callback = function(isMasteryHealthPctEnabled_p46)
			_G.MasteryHealthPct = isMasteryHealthPctEnabled_p46
		end
	})
end

tabs.Main:AddDropdown({
	Name = "Select Skills",
	Description = "Select which skills to spam (locked skills are auto-skipped)",
	Options = {
		"Z",
		"X",
		"C",
		"V",
		"F",
		"Y"
	},
	Default = {
		"Z",
		"X",
		"C",
		"V",
		"F"
	},
	MultiSelect = true,
	Callback = function(selectedEdMasterySkills_p47)
		_G.SelectedMasterySkills = selectedEdMasterySkills_p47
	end
})
tabs.Main:AddToggle({
	Name = "Auto Mastery Fruits",
	Description = "",
	Default = false,
	Callback = function(isFarmMastery_DevEnabled_p48)
		_G.FarmMastery_Dev = isFarmMastery_DevEnabled_p48
	end
})

do
	tabs.Main:AddToggle({
		Name = "Auto Mastery Gun",
		Description = "",
		Default = false,
		Callback = function(isFarmMastery_GEnabled_p49)
			_G.FarmMastery_G = isFarmMastery_GEnabled_p49
		end
	})
end

tabs.Main:AddToggle({
	Name = "Auto Mastery All Sword",
	Description = "",
	Default = false,
	Callback = function(isFarmMastery_SEnabled_p50)
		_G.FarmMastery_S = isFarmMastery_SEnabled_p50
	end
})
tabs.Settings:AddSection("Setting")
Initialize = tabs.Settings:AddToggle({
	Name = "Fast Attack",
	Description = "",
	Default = true,
	Callback = function(serialityValue_p51)
		_G.Seriality = serialityValue_p51
	end
})
Bringmob = tabs.Settings:AddToggle({
	Name = "Bring Mobs",
	Description = "",
	Default = true,
	Callback = function(isEnabled_p52)
		_B = isEnabled_p52
	end
})
tabs.Settings:AddToggle({
	Name = "Auto Hop Server with time",
	Default = false,
	Callback = function(isAutoHopServerEnabled_p53)
		_G.AutoHopServer = isAutoHopServerEnabled_p53

		if not isAutoHopServerEnabled_p53 then
			_G.HopTimer = nil
		end
	end
})
tabs.Settings:AddSlider({
	Name = "Hop Delay (Minutes)",
	Min = 5,
	Max = 120,
	Default = 30,
	Increment = 1,
	Callback = function(isHopDelayEnabled_p54)
		_G.HopDelay = isHopDelayEnabled_p54 * 60
	end
})
tabs.Settings:AddToggle({
	Name = "Auto Set Spawn Point",
	Default = false,
	Callback = function(isEnabled_p55)
		getgenv().Set = isEnabled_p55

		if isEnabled_p55 then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
			end)
		end
	end
})
BusuAura = tabs.Settings:AddToggle({
	Name = "Auto Turn on Buso",
	Description = "",
	Default = true,
	Callback = function(isEnabled_p56)
		Boud = isEnabled_p56
	end
})
tabs.Settings:AddToggle({
	Name = "Auto Haki Observation",
	Default = false,
	Callback = function(isEnabled_p57)
		getgenv().Observation = isEnabled_p57
	end
})
RaceV3Aura = tabs.Settings:AddToggle({
	Name = "Auto Turn on Race V3",
	Description = "",
	Default = false,
	Flag = "AutoTurnonRaceV3",
	Callback = function(isRaceClickAutov3Enabled_p58)
		_G.RaceClickAutov3 = isRaceClickAutov3Enabled_p58
	end
})
RaceV4Aura = tabs.Settings:AddToggle({
	Name = "Auto Turn on Race V4",
	Description = "",
	Default = false,
	Callback = function(isRaceClickAutov4Enabled_p59)
		_G.RaceClickAutov4 = isRaceClickAutov4Enabled_p59
	end
})
RandomAround = tabs.Settings:AddToggle({
	Name = "Auto Turn on Spin  xyz",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p60)
		RandomCFrame = isEnabled_p60
	end
})

do
	SafeModes = tabs.Settings:AddToggle({
		Name = "Safe Mode",
		Description = "",
		Default = false,
		Callback = function(isSafemodeEnabled_p61)
			_G.Safemode = isSafemodeEnabled_p61
		end
	})
end

DisableHitVFX = tabs.Settings:AddToggle({
	Name = "Remove Hit VFX",
	Description = "Removes slash and sword visual effects for better visibility",
	Default = false,
	Callback = function(destroyHitValue_p62)
		_G.DestroyHit = destroyHitValue_p62
	end
})

do
	RmvVFX = tabs.Settings:AddToggle({
		Name = "Remove Death & Respawned VFX",
		Description = "",
		Default = false,
		Callback = function(isEnabled_p63)
			RDeath = isEnabled_p63
		end
	})
end

DisblesNotify = tabs.Settings:AddToggle({
	Name = "Disable Notify",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p64)
		RemoveDamage = isEnabled_p64
	end
})
tabs.Settings:AddToggle({
	Name = "Anti AFK",
	Default = true,
	Callback = function(isEnabled_p65)
		if isEnabled_p65 then
			local VirtualUser = game:GetService("VirtualUser")

			repeat
				wait()
			until game:IsLoaded()

			game:GetService("Players").LocalPlayer.Idled:Connect(function()
				VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
				wait(1)
				VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			end)
		end
	end
})
tabs.Settings:AddToggle({
	Name = "Auto Anti - Admin Join Server",
	Description = "",
	Default = true,
	Callback = function(isEnabled_p66)
		getgenv().HopServerAdmin = isEnabled_p66
	end
})
tabs.Settings:AddToggle({
	Name = "No Clip",
	Default = false,
	Callback = function(isEnabled_p67)
		getgenv().NoClip = isEnabled_p67
	end
})
tabs.Fish:AddSection("Fishing")

do
	tabs.Fish:AddDropdown({
		Name = "Select Fishing Rod",
		Description = "",
		Options = {
			"Fishing Rod",
			"Gold Rod",
			"Shark Rod",
			"Shell Rod",
			"Treasure Rod"
		},
		Default = "Fishing Rod",
		Callback = function(selectedEdRod_p68)
			_G.SelectedRod = selectedEdRod_p68
		end
	})
end

BaitDropdown = tabs.Fish:AddDropdown({
	Name = "Select Bait",
	Description = "",
	Options = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait"
	},
	Default = "Basic Bait",
	Callback = function(selectedEdBait_p69)
		_G.SelectedBait = selectedEdBait_p69

		if _G.AutoBuyBait then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
})
BuyBaitToggle = tabs.Fish:AddToggle({
	Name = "Auto Buy Bait",
	Description = "",
	Default = false,
	Callback = function(isAutoBuyBaitEnabled_p70)
		_G.AutoBuyBait = isAutoBuyBaitEnabled_p70

		if isAutoBuyBaitEnabled_p70 then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
})
FishingToggle = tabs.Fish:AddToggle({
	Name = "Auto Fishing",
	Description = "",
	Default = false,
	Callback = function(isAutoFishingEnabled_p71)
		_G.AutoFishing = isAutoFishingEnabled_p71
	end
})
SellFishToggle = tabs.Fish:AddToggle({
	Name = "Auto Sell Fish",
	Description = "",
	Default = false,
	Callback = function(isAutoSellFishEnabled_p72)
		_G.AutoSellFish = isAutoSellFishEnabled_p72

		if isAutoSellFishEnabled_p72 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
			end)
		end
	end
})
FishingQ = tabs.Fish:AddToggle({
	Name = "Auto Quest Fishing",
	Description = "",
	Default = false,
	Callback = function(isAutoFishingQuestEnabled_p73)
		_G.AutoFishingQuest = isAutoFishingQuestEnabled_p73
	end
})
QuestToggle = tabs.Fish:AddToggle({
	Name = "Auto Complete Quest",
	Description = "",
	Default = false,
	Callback = function(isAutoQuestCompleteEnabled_p74)
		_G.AutoQuestComplete = isAutoQuestCompleteEnabled_p74

		if isAutoQuestCompleteEnabled_p74 then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
			end)
		end
	end
})
SpamSkillZ = tabs.Fish:AddToggle({
	Name = "Auto Spam Skill Z",
	Description = "",
	Default = false,
	Callback = function(isAutoSkillZEnabled_p75)
		_G.AutoSkillZ = isAutoSkillZEnabled_p75
	end
})
TravelDress = tabs.Quests:AddToggle({
	Name = "Auto Quest Sea 2",
	Description = "",
	Default = false,
	Callback = function(isTravelDresEnabled_p76)
		_G.TravelDres = isTravelDresEnabled_p76
	end
})
Zou = tabs.Quests:AddToggle({
	Name = "Auto Quest Sea 3",
	Description = "",
	Default = false,
	Callback = function(isAutoZouEnabled_p77)
		_G.AutoZou = isAutoZouEnabled_p77
	end
})
tabs.Quests:AddSection("Tushita + Yama")

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Tushita Sword",
		Description = "",
		Default = false,
		Callback = function(isAuto_TushitaEnabled_p78)
			_G.Auto_Tushita = isAuto_TushitaEnabled_p78
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Yama Sword",
	Description = "",
	Default = false,
	Callback = function(isAuto_YamaEnabled_p79)
		_G.Auto_Yama = isAuto_YamaEnabled_p79
	end
})
tabs.Quests:AddSection("Skull Guitar")

local skullGuitarQuestsParagraph_v69 = tabs.Quests:AddParagraph("Skull Guitar Quests", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			if Quest1 == true then
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : Quest1")
			elseif Quest2 == true then
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : Quest2")
			elseif Quest3 == true then
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : Quest3")
			elseif Quest4 == true then
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : Quest4")
			elseif GetWP("Skull Guitar") then
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : Collect!!")
			else
				skullGuitarQuestsParagraph_v69:SetDesc("Quest Number : No Quest!!")
			end
		end)
	end
end)
tabs.Quests:AddToggle({
	Name = "Auto Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(isAuto_Soul_GuitarEnabled_p80)
		_G.Auto_Soul_Guitar = isAuto_Soul_GuitarEnabled_p80
	end
})
tabs.Quests:AddToggle({
	Name = "Auto Farm Material Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(isAutoMatSoulEnabled_p81)
		_G.AutoMatSoul = isAutoMatSoulEnabled_p81
	end
})
tabs.Quests:AddSection("Cursed Dual Katana")

local numberCursedDualKatanaQuestsParagraph_v70 = tabs.Quests:AddParagraph("Number Cursed Dual Katana quests", "Quest Numbers :")

spawn(function()
	local exitTo

	while true do
		if not wait(0.2) then
			exitTo = 1

			break
		end

		if QuestYama_1 == true then
			break
		end

		if QuestYama_2 == true then
			exitTo = 2

			break
		end

		if QuestYama_3 == true then
			exitTo = 3

			break
		end

		if QuestTushita_1 == true then
			exitTo = 4

			break
		end

		if QuestTushita_2 ~= true then
			if not GetWP("Cursed Dual Katana") then
				continue
			end

			exitTo = 6

			break
		end

		exitTo = 5

		break
	end

	if exitTo ~= 1 then
		local exitTo3

		if exitTo == 2 then
			local exitTo2

			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
				exitTo2 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
					else
						if QuestYama_2 == true then
							exitTo2 = 1

							break
						end

						if QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo2 = 2

							break
						end
					end
				end
			until exitTo2 ~= 1

			if exitTo2 == 2 then
				repeat
					numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 3 then
			local exitTo4

			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
				exitTo4 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
					else
						if QuestYama_3 == true then
							exitTo4 = 1

							break
						end

						if QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo4 = 2

							break
						end
					end
				end
			until exitTo4 ~= 1

			if exitTo4 == 2 then
				repeat
					numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 4 then
			local exitTo5

			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
				exitTo5 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						exitTo5 = 1

						break
					elseif QuestTushita_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo5 = 2

						break
					end
				end
			until exitTo5 ~= 1

			if exitTo5 == 2 then
				repeat
					numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 5 then
			local exitTo6

			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
				exitTo6 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						exitTo6 = 1

						break
					elseif GetWP("Cursed Dual Katana") then
						exitTo6 = 2

						break
					end
				end
			until exitTo6 ~= 1

			if exitTo6 == 2 then
				repeat
					numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		elseif exitTo == 6 then
			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
				exitTo3 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
					elseif QuestYama_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo3 = 1

						break
					end
				end
			until exitTo3 ~= 1
		else
			local exitTo7

			repeat
				numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
				exitTo7 = nil

				while wait(0.2) do
					if QuestYama_1 == true then
						exitTo7 = 1

						break
					end

					if QuestYama_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
					elseif QuestYama_3 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
					elseif QuestTushita_1 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
					elseif QuestTushita_2 == true then
						numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
					elseif GetWP("Cursed Dual Katana") then
						exitTo7 = 2

						break
					end
				end
			until exitTo7 ~= 1

			if exitTo7 == 2 then
				repeat
					numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : CDK done!!")
					exitTo3 = nil

					while wait(0.2) do
						if QuestYama_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 1")
						elseif QuestYama_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 2")
						elseif QuestYama_3 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : yama quest 3")
						elseif QuestTushita_1 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 1")
						elseif QuestTushita_2 == true then
							numberCursedDualKatanaQuestsParagraph_v70:SetDesc("Quest Numbers : tushita quest 2")
						elseif GetWP("Cursed Dual Katana") then
							exitTo3 = 1

							break
						end
					end
				until exitTo3 ~= 1
			end
		end
	end
end)
Q = tabs.Quests:AddToggle({
	Name = "Auto Get CDK Last Quest",
	Description = "",
	Default = false,
	Callback = function(cDKValue_p82)
		_G.CDK = cDKValue_p82
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Yama CDK",
		Description = "",
		Default = false,
		Callback = function(cDKYMValue_p83)
			_G.CDK_YM = cDKYMValue_p83
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Tushita CDK",
	Description = "",
	Default = false,
	Callback = function(cDKTSValue_p84)
		_G.CDK_TS = cDKTSValue_p84
	end
})
tabs.Quests:AddSection("True Triple Katana")
tabs.Quests:AddButton({
	Name = "Buy Legendary Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
	end
})
tabs.Quests:AddButton({
	Name = "Buy True Triple Katana Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Tween to Legendary Sword Dealer",
	Description = "",
	Default = false,
	Callback = function(tpLgSValue_p85)
		_G.Tp_LgS = tpLgSValue_p85
	end
})
tabs.Quests:AddSection("Rengoku")
Q = tabs.Quests:AddToggle({
	Name = "Auto Rengoku Sword",
	Description = "",
	Default = false,
	Callback = function(isIceBossRenEnabled_p86)
		_G.IceBossRen = isIceBossRenEnabled_p86
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Key Rengoku",
		Description = "",
		Default = false,
		Callback = function(keysRenValue_p87)
			_G.KeysRen = keysRenValue_p87
		end
	})
end

tabs.Quests:AddSection("Sword")

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Pole V1",
		Description = "",
		Default = false,
		Callback = function(isAutoPoleEnabled_p88)
			_G.AutoPole = isAutoPoleEnabled_p88
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Pole V2",
	Description = "",
	Default = false,
	Callback = function(isAutoPoleV2Enabled_p89)
		_G.AutoPoleV2 = isAutoPoleV2Enabled_p89
	end
})

do
	tabs.Quests:AddToggle({
		Name = "Auto Saw Sword",
		Description = "",
		Default = false,
		Callback = function(isAutoSawEnabled_p90)
			_G.AutoSaw = isAutoSawEnabled_p90
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Saber Sword",
	Description = "",
	Default = false,
	Callback = function(isAutoSaberEnabled_p91)
		_G.AutoSaber = isAutoSaberEnabled_p91
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Warden Sword",
	Description = "",
	Default = false,
	Callback = function(isWardenBossEnabled_p92)
		_G.WardenBoss = isWardenBossEnabled_p92
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Long Sword",
	Description = "",
	Default = false,
	Callback = function(longsWordValue_p93)
		_G.LongsWord = longsWordValue_p93
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Canvendish Sword",
	Description = "",
	Default = false,
	Callback = function(isAuto_CavenderEnabled_p94)
		_G.Auto_Cavender = isAuto_CavenderEnabled_p94
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Twin Hooks",
	Description = "",
	Default = false,
	Callback = function(twinHookValue_p95)
		_G.TwinHook = twinHookValue_p95
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Bigmom",
	Description = "",
	Default = false,
	Callback = function(isAutoBigmomEnabled_p96)
		_G.AutoBigmom = isAutoBigmomEnabled_p96
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Midnight Blade",
	Description = "",
	Default = false,
	Callback = function(isAutoEcBossEnabled_p97)
		_G.AutoEcBoss = isAutoEcBossEnabled_p97
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Black Spikey",
		Description = "",
		Default = false,
		Callback = function(blackSpikeyValue_p98)
			_G.BlackSpikey = blackSpikeyValue_p98
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Dragon Trident",
	Description = "",
	Default = false,
	Callback = function(isAutoTridentW2Enabled_p99)
		_G.AutoTridentW2 = isAutoTridentW2Enabled_p99
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Bisento V2",
	Description = "",
	Default = false,
	Callback = function(greybeardValue_p100)
		_G.Greybeard = greybeardValue_p100
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Dark Blade V3",
	Description = "",
	Default = false,
	Callback = function(darkBladev3Value_p101)
		_G.DarkBladev3 = darkBladev3Value_p101
	end
})
tabs.Quests:AddSection("Accessories")
Q = tabs.Quests:AddToggle({
	Name = "Auto Usoap's Hat",
	Description = "",
	Default = false,
	Callback = function(isAutoGetUsoapEnabled_p102)
		_G.AutoGetUsoap = isAutoGetUsoapEnabled_p102
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Marine Coat",
	Description = "",
	Default = false,
	Callback = function(marinesCoatValue_p103)
		_G.MarinesCoat = marinesCoatValue_p103
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Swan Coat",
	Description = "",
	Default = false,
	Callback = function(swanCoatValue_p104)
		_G.SwanCoat = swanCoatValue_p104
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Swan Glasses",
		Description = "",
		Default = false,
		Callback = function(isAuto_SwanGGEnabled_p105)
			_G.Auto_SwanGG = isAuto_SwanGGEnabled_p105
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Lei Accessory",
	Description = "",
	Default = false,
	Callback = function(isAutoKiloEnabled_p106)
		_G.AutoKilo = isAutoKiloEnabled_p106
	end
})
tabs.Quests:AddSection("Gun")

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Serpent Bow",
		Description = "",
		Default = false,
		Callback = function(isAutoSerpentBowEnabled_p107)
			_G.AutoSerpentBow = isAutoSerpentBowEnabled_p107
		end
	})
end

tabs.Quests:AddSection("Other")
Q = tabs.Quests:AddToggle({
	Name = "Auto Cybrog",
	Description = "",
	Default = false,
	Callback = function(isAutoColShadEnabled_p108)
		_G.AutoColShad = isAutoColShadEnabled_p108
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Darkbeard",
	Description = "",
	Default = false,
	Callback = function(isAuto_Def_DarkCoatEnabled_p109)
		_G.Auto_Def_DarkCoat = isAuto_Def_DarkCoatEnabled_p109
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Unlocked DonSwan",
		Description = "",
		Default = false,
		Callback = function(isAuto_DonAccesEnabled_p110)
			_G.Auto_DonAcces = isAuto_DonAccesEnabled_p110
		end
	})
end

do
	Bartilo = tabs.Quests:AddToggle({
		Name = "Auto Done Bartilo Quest",
		Description = "",
		Default = false,
		Callback = function(isBartilo_QuestEnabled_p111)
			_G.Bartilo_Quest = isBartilo_QuestEnabled_p111
		end
	})
end

CitizenQ = tabs.Quests:AddToggle({
	Name = "Auto Done Citizen Quest",
	Description = "",
	Default = false,
	Callback = function(isCitizenQuestEnabled_p112)
		_G.CitizenQuest = isCitizenQuestEnabled_p112
	end
})
Q = tabs.Quests:AddToggle({
	Name = "Auto Training Dummy",
	Description = "",
	Default = false,
	Callback = function(dummyManValue_p113)
		_G.DummyMan = dummyManValue_p113
	end
})
tabs.Quests:AddSection("Haki Color")
tabs.Quests:AddButton({
	Name = "Buy Buso Colors",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
	end
})

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Rainbow Haki",
		Description = "",
		Default = false,
		Callback = function(isAuto_Rainbow_HakiEnabled_p114)
			_G.Auto_Rainbow_Haki = isAuto_Rainbow_HakiEnabled_p114
		end
	})
end

do
	Q = tabs.Quests:AddToggle({
		Name = "Accept Rainbow Haki Quest",
		Description = "",
		Default = false,
		Callback = function(isGetQFastEnabled_p115)
			_G.GetQFast = isGetQFastEnabled_p115
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Teleport Barista Cousin",
	Description = "",
	Default = false,
	Callback = function(tpMasterAValue_p116)
		_G.Tp_MasterA = tpMasterAValue_p116
	end
})
tabs.Quests:AddSection("Observation")

do
	Q = tabs.Quests:AddToggle({
		Name = "Auto Farm Observation",
		Description = "",
		Default = false,
		Callback = function(isObsFarmEnabled_p117)
			_G.obsFarm = isObsFarmEnabled_p117
		end
	})
end

Q = tabs.Quests:AddToggle({
	Name = "Auto Observation V2",
	Description = "",
	Default = false,
	Callback = function(isAutoKenVTWOEnabled_p118)
		_G.AutoKenVTWO = isAutoKenVTWOEnabled_p118
	end
})
tabs.Quests:AddSection("Fighting Style")

do
	SuperHuman = tabs.Quests:AddToggle({
		Name = "Auto Superhuman",
		Description = "",
		Default = false,
		Callback = function(isAuto_SuperHumanEnabled_p119)
			_G.Auto_SuperHuman = isAuto_SuperHumanEnabled_p119
		end
	})
end

do
	DeathStep = tabs.Quests:AddToggle({
		Name = "Auto DeathStep",
		Description = "",
		Default = false,
		Callback = function(isAutoDeathStepEnabled_p120)
			_G.AutoDeathStep = isAutoDeathStepEnabled_p120
		end
	})
end

SharkManV2 = tabs.Quests:AddToggle({
	Name = "Auto Sharkman Karate",
	Description = "",
	Default = false,
	Callback = function(isAuto_SharkMan_KarateEnabled_p121)
		_G.Auto_SharkMan_Karate = isAuto_SharkMan_KarateEnabled_p121
	end
})
ElectricClaw = tabs.Quests:AddToggle({
	Name = "Auto ElectricClaw",
	Description = "",
	Default = false,
	Callback = function(isAuto_Electric_ClawEnabled_p122)
		_G.Auto_Electric_Claw = isAuto_Electric_ClawEnabled_p122
	end
})
DragonTalon = tabs.Quests:AddToggle({
	Name = "Auto DragonTalon",
	Description = "",
	Default = false,
	Callback = function(isAutoDragonTalonEnabled_p123)
		_G.AutoDragonTalon = isAutoDragonTalonEnabled_p123
	end
})
Godhuman = tabs.Quests:AddToggle({
	Name = "Auto Godhuman",
	Description = "",
	Default = false,
	Callback = function(isAuto_God_HumanEnabled_p124)
		_G.Auto_God_Human = isAuto_God_HumanEnabled_p124
	end
})

do
	SanguineArt = tabs.Quests:AddToggle({
		Name = "Auto SanguineArt",
		Description = "",
		Default = false,
		Callback = function(snaguineValue_p125)
			_G.Snaguine = snaguineValue_p125
		end
	})
end

tabs.SeaEvent:AddButton({
	Name = "Remove Lighting Effect",
	Callback = function()
		game:GetService("Lighting").BaseAtmosphere:Destroy()
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Ship Speed Modifier",
	Default = false,
	Callback = function(isEnabled_p126)
		getgenv().SpeedBoat = isEnabled_p126
	end
})

do
	game:GetService("RunService").RenderStepped:Connect(function()
		if getgenv().SpeedBoat then
			local LocalPlayer = game:GetService("Players").LocalPlayer

			if LocalPlayer.Character then
				if LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Sit then
					for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
						local VehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

						if VehicleSeat then
							VehicleSeat.MaxSpeed = SetSpeedBoat
						end
					end
				end
			end
		end
	end)
end

tabs.SeaEvent:AddSlider({
	Name = "Ship Speed",
	Min = 0,
	Max = 1000,
	Increment = 1,
	Default = 300,
	Callback = function(callbackValue1_p127)
		SetSpeedBoat = callbackValue1_p127
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Press W",
	Default = false,
	Callback = function(isEnabled_p128)
		getgenv().AutoPressW = isEnabled_p128
	end
})
tabs.SeaEvent:AddToggle({
	Name = "No Clip Ship",
	Default = false,
	Callback = function(isEnabled_p129)
		getgenv().NoClipShip = isEnabled_p129
	end
})
tabs.SeaEvent:AddSection("Sea Event")
Q = tabs.SeaEvent:AddDropdown({
	Name = "Select Boats",
	Options = ListSeaBoat,
	Callback = function(selectedEdBoat_p130)
		_G.SelectedBoat = selectedEdBoat_p130
	end
})
tabs.SeaEvent:AddButton({
	Name = "Buy Boats",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
	end
})

do
	Q = tabs.SeaEvent:AddDropdown({
		Name = "Select Sea Level",
		Options = ListSeaZone,
		Callback = function(dangerScValue_p131)
			_G.DangerSc = dangerScValue_p131
		end
	})
end

Q = tabs.SeaEvent:AddToggle({
	Name = "Auto Sail Boat",
	Description = "",
	Default = false,
	Callback = function(isSailBoatsEnabled_p132)
		_G.SailBoats = isSailBoatsEnabled_p132
	end
})
tabs.SeaEvent:AddSection("Sea Event Entity")
tabs.SeaEvent:AddToggle({
	Name = "Auto Shark",
	Description = "",
	Default = false,
	Callback = function(isSharkEnabled_p133)
		_G.Shark = isSharkEnabled_p133
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Piranha",
	Description = "",
	Default = false,
	Callback = function(piranhaValue_p134)
		_G.Piranha = piranhaValue_p134
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Terror Shark",
	Description = "",
	Default = false,
	Callback = function(isTerrorSharkEnabled_p135)
		_G.TerrorShark = isTerrorSharkEnabled_p135
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Fish Crew Member",
	Description = "",
	Default = false,
	Callback = function(isMobCrewEnabled_p136)
		_G.MobCrew = isMobCrewEnabled_p136
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Haunted Crew Member",
	Description = "",
	Default = false,
	Callback = function(hCMValue_p137)
		_G.HCM = hCMValue_p137
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Attack PirateGrandBrigade",
	Description = "",
	Default = false,
	Callback = function(pGBValue_p138)
		_G.PGB = pGBValue_p138
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Attack Fish Boat",
	Description = "",
	Default = false,
	Callback = function(isFishBoatEnabled_p139)
		_G.FishBoat = isFishBoatEnabled_p139
	end
})

do
	tabs.SeaEvent:AddToggle({
		Name = "Auto Attack Sea Beast",
		Description = "",
		Default = false,
		Callback = function(isSeaBeast1Enabled_p140)
			_G.SeaBeast1 = isSeaBeast1Enabled_p140
		end
	})
end

tabs.SeaEvent:AddSection("Sea Event Crafting")

do
	tabs.SeaEvent:AddButton({
		Name = "Craft SharkTooth",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"SharkTooth"
			}))
		end
	})
end

tabs.SeaEvent:AddButton({
	Name = "Craft TerrorJaw",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"TerrorJaw"
		}))
	end
})
tabs.SeaEvent:AddButton({
	Name = "Craft SharkAnchor",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"SharkAnchor"
		}))
	end
})
tabs.SeaEvent:AddButton({
	Name = "Craft LeviathanCrown",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LeviathanCrown"
		}))
	end
})

do
	tabs.SeaEvent:AddButton({
		Name = "Craft LeviathanShield",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"LeviathanShield"
			}))
		end
	})
end

tabs.SeaEvent:AddButton({
	Name = "Craft LeviathanBoat",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LeviathanBoat"
		}))
	end
})
tabs.SeaEvent:AddButton({
	Name = "Craft LegendaryScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"LegendaryScroll"
		}))
	end
})
tabs.SeaEvent:AddButton({
	Name = "Craft MythicalScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"MythicalScroll"
		}))
	end
})
tabs.SeaEvent:AddSection("Kitsune Event")

local kitsuneIslandStatusParagraph_v82 = tabs.SeaEvent:AddParagraph("Kitsune Island Status", "")

spawn(function()
	while wait(0.2) do
		if not workspace.Map:FindFirstChild("KitsuneIsland") then
			if not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
				kitsuneIslandStatusParagraph_v82:SetDesc("Kitsune Island : False")

				continue
			end
		end

		kitsuneIslandStatusParagraph_v82:SetDesc("Kitsune Island : True")
	end
end)

do
	tabs.SeaEvent:AddToggle({
		Name = "Auto Find Kitsune Island",
		Description = "",
		Default = false,
		Callback = function(isAutofindKitIsEnabled_p141)
			_G.AutofindKitIs = isAutofindKitIsEnabled_p141
		end
	})
end

tabs.SeaEvent:AddToggle({
	Name = "Auto Teleport to Shrine Actived",
	Description = "",
	Default = false,
	Callback = function(tweenShrineValue_p142)
		_G.tweenShrine = tweenShrineValue_p142
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Collect Azure Ember",
	Description = "",
	Default = false,
	Callback = function(isCollect_EmberEnabled_p143)
		_G.Collect_Ember = isCollect_EmberEnabled_p143
	end
})

do
	tabs.SeaEvent:AddToggle({
		Name = "Auto Trade Azure Ember",
		Description = "",
		Default = false,
		Callback = function(tradeEmberValue_p144)
			_G.Trade_Ember = tradeEmberValue_p144
		end
	})
end

tabs.SeaEvent:AddButton({
	Name = "Trade Azure Ember",
	Description = "",
	Callback = function()
		replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
	end
})
tabs.SeaEvent:AddButton({
	Name = "Talk with kitsune statue",
	Description = "",
	Callback = function()
		replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
	end
})
tabs.SeaEvent:AddSection("Frozen Dimension")

local frozenDimensionStatusParagraph_v83 = tabs.SeaEvent:AddParagraph("FrozenDimension Status", "")

spawn(function()
	pcall(function()
		if wait(0.2) then
			repeat
				if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
					frozenDimensionStatusParagraph_v83:SetDesc("Frozen Dimension : True")
				else
					frozenDimensionStatusParagraph_v83:SetDesc("Frozen Dimension : False")
				end
			until not wait(0.2)
		end
	end)
end)

local spyStatusParagraph_v84 = tabs.SeaEvent:AddParagraph("Spy Status", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			local matchResult_v85 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

			if matchResult_v85 then
				spyStatusParagraph_v84:SetDesc("Spy Leviathan : " .. tostring(matchResult_v85))

				if tonumber(matchResult_v85) == 5 then
					spyStatusParagraph_v84:SetDesc("Spy Leviathan : Already Done!!")
				end
			end
		end)
	end
end)
tabs.SeaEvent:AddButton({
	Name = "Buy Spy",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
	end
})

do
	tabs.SeaEvent:AddToggle({
		Name = "Auto Teleport Frozen Dimension",
		Description = "",
		Default = false,
		Callback = function(frozenTPValue_p145)
			_G.FrozenTP = frozenTPValue_p145
		end
	})
end

tabs.SeaEvent:AddToggle({
	Name = "Auto Drive To Hydra Island",
	Description = "",
	Default = false,
	Callback = function(isSailBoat_HydraEnabled_p146)
		_G.SailBoat_Hydra = isSailBoat_HydraEnabled_p146
	end
})
tabs.SeaEvent:AddToggle({
	Name = "Auto Attack Leviathan",
	Description = "",
	Default = false,
	Callback = function(leviathan1Value_p147)
		_G.Leviathan1 = leviathan1Value_p147
	end
})
tabs.Prehistoric:AddSection("Dojo")

do
	tabs.Prehistoric:AddButton({
		Title = "Teleport To Dragon Dojo",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, -334.96499633789062))
			_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
		end
	})
end

DojoQ = tabs.Prehistoric:AddToggle({
	Name = "Auto Dojo Trainer",
	Description = "",
	Default = false,
	Callback = function(dojooValue_p148)
		_G.Dojoo = dojooValue_p148
	end
})
BlazeEM = tabs.Prehistoric:AddToggle({
	Name = "Auto Dragon Hunter",
	Description = "",
	Default = false,
	Callback = function(isFarmBlazeEMEnabled_p149)
		_G.FarmBlazeEM = isFarmBlazeEMEnabled_p149
	end
})
tabs.Prehistoric:AddSection("Droco Trial")
Toggle = tabs.Prehistoric:AddToggle({
	Name = "Tween To Upgrade Droco Trial",
	Description = "",
	Default = false,
	Callback = function(uPGDragoValue_p150)
		_G.UPGDrago = uPGDragoValue_p150
	end
})
Toggle = tabs.Prehistoric:AddToggle({
	Name = "Auto Draco V1",
	Description = "",
	Default = false,
	Callback = function(dragoV1Value_p151)
		_G.DragoV1 = dragoV1Value_p151
	end
})

do
	fireflower = tabs.Prehistoric:AddToggle({
		Name = "Auto Draco V2",
		Description = "",
		Default = false,
		Callback = function(isAutoFireFlowersEnabled_p152)
			_G.AutoFireFlowers = isAutoFireFlowersEnabled_p152
		end
	})
end

Toggle = tabs.Prehistoric:AddToggle({
	Name = "Auto Draco V3",
	Description = "",
	Default = false,
	Callback = function(dragoV3Value_p153)
		_G.DragoV3 = dragoV3Value_p153
	end
})
Toggle = tabs.Prehistoric:AddToggle({
	Name = "Auto Relic Draco Trial",
	Description = "",
	Default = false,
	Callback = function(relic123Value_p154)
		_G.Relic123 = relic123Value_p154
	end
})
Toggle = tabs.Prehistoric:AddToggle({
	Name = "Auto Train Droco v4",
	Description = "",
	Default = false,
	Callback = function(isTrainDragoEnabled_p155)
		_G.TrainDrago = isTrainDragoEnabled_p155
	end
})
dragoTpVolcano = tabs.Prehistoric:AddToggle({
	Name = "Tween to Droco Trials",
	Description = "",
	Default = false,
	Callback = function(tpDragoPrehisValue_p156)
		_G.TpDrago_Prehis = tpDragoPrehisValue_p156
	end
})
bdrago = tabs.Prehistoric:AddToggle({
	Name = "Swap Drago Race",
	Description = "",
	Default = false,
	Callback = function(buyDragoValue_p157)
		_G.BuyDrago = buyDragoValue_p157
	end
})

do
	UpTalon = tabs.Prehistoric:AddToggle({
		Name = "Upgrade Dragon Talon With Uzoth",
		Description = "",
		Default = false,
		Callback = function(dTUzothValue_p158)
			_G.DT_Uzoth = dTUzothValue_p158
		end
	})
end

tabs.Prehistoric:AddSection("Volcano Crafting")

do
	tabs.Prehistoric:AddButton({
		Name = "Craft Dragonheart",
		Description = "",
		Callback = function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
				"CraftItem",
				"Craft",
				"Dragonheart"
			}))
		end
	})
end

tabs.Prehistoric:AddButton({
	Name = "Craft Dragonstorm",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"Dragonstorm"
		}))
	end
})
tabs.Prehistoric:AddButton({
	Name = "Craft Dino Hood",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"DinoHood"
		}))
	end
})
tabs.Prehistoric:AddButton({
	Name = "Craft T-Rex Skull",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
			"CraftItem",
			"Craft",
			"TRexSkull"
		}))
	end
})
tabs.Prehistoric:AddSection("Prehistoric Island")

do
	local prehistoricIslandStatusParagraph_v86 = tabs.Prehistoric:AddParagraph("Prehistoric Island Status", "")

	spawn(function()
		while wait(0.2) do
			if not workspace.Map:FindFirstChild("PrehistoricIsland") then
				if not workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
					prehistoricIslandStatusParagraph_v86:SetDesc("Prehistoric Island : False")

					continue
				end
			end

			prehistoricIslandStatusParagraph_v86:SetDesc("Prehistoric Island : True")
		end
	end)
end

tabs.Prehistoric:AddButton({
	Name = "Craft Volcanic Magnet",
	Callback = function()
		game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode", "Volcanic Magnet")
	end
})
tabs.Prehistoric:AddToggle({
	Name = "Craft Volcanic Magnet",
	Default = false,
	Callback = function(isEnabled_p159)
		getgenv().AutoCraftVolcanic = isEnabled_p159
	end
})
tabs.Prehistoric:AddToggle({
	Name = "Auto Find Prehistoric Island",
	Description = "",
	Default = false,
	Callback = function(prehisFindValue_p160)
		_G.Prehis_Find = prehisFindValue_p160
		PrehisUser.Find = prehisFindValue_p160
	end
})
tabs.Prehistoric:AddToggle({
	Name = "Auto Start Volcano Event",
	Default = false,
	Callback = function(isAutoStartPrehistoricEnabled_p161)
		_G.AutoStartPrehistoric = isAutoStartPrehistoricEnabled_p161
	end
})

do
	tabs.Prehistoric:AddToggle({
		Name = "Auto Patch Volcano Event",
		Description = "",
		Default = false,
		Callback = function(isPrehis_SkillsEnabled_p162)
			_G.Prehis_Skills = isPrehis_SkillsEnabled_p162
			PrehisUser.Skills = isPrehis_SkillsEnabled_p162
		end
	})
end

Kaura = tabs.Prehistoric:AddToggle({
	Name = "Kill Aura",
	Description = "",
	Default = false,
	Callback = function(isKillAuraFullEnabled_p163)
		_G.KillAuraFull = isKillAuraFullEnabled_p163
	end
})

do
	Vocan = tabs.Prehistoric:AddToggle({
		Name = "Auto Collect Dino Bones",
		Description = "",
		Default = false,
		Callback = function(prehisDBValue_p164)
			_G.Prehis_DB = prehisDBValue_p164
		end
	})
end

Vocan = tabs.Prehistoric:AddToggle({
	Name = "Auto Collect Dragon Eggs",
	Description = "",
	Default = false,
	Callback = function(prehisDEValue_p165)
		_G.Prehis_DE = prehisDEValue_p165
		PrehisUser.DE = prehisDEValue_p165
	end
})
Toggle = tabs.Prehistoric:AddToggle({
	Name = "Auto Reset When Complete Volcano",
	Description = "",
	Default = false,
	Callback = function(resetPHValue_p166)
		_G.ResetPH = resetPHValue_p166
	end
})
tabs.Race:AddSection("Mirage Island")

do
	local fullMoonStatusParagraph_v87 = tabs.Race:AddParagraph("FullMoon Status", "")
	local mirageIslandStatusParagraph_v88 = tabs.Race:AddParagraph("Mirage Island Status", "")

	spawn(function()
		while wait(0.2) do
			if not workspace.Map:FindFirstChild("MysticIsland") then
				if not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
					mirageIslandStatusParagraph_v88:SetDesc("Mirage Island : False")

					continue
				end
			end

			mirageIslandStatusParagraph_v88:SetDesc("Mirage Island : True")
		end
	end)
	spawn(function()
		while wait(0.2) do
			pcall(function()
				local getmoonResult_v89 = Getmoon()

				if getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709135895" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 0 / 8")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709139597" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 1 / 8")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709143733" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 2 / 8")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709149052" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 3 / 8 [ Next Night ]")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709149431" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 4 / 8 [ Full Moon ]")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709149680" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 5 / 8 [ Last Night ]")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709150086" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 6 / 8")
				elseif getmoonResult_v89 == "http://www.roblox.com/asset/?id=9709150401" then
					fullMoonStatusParagraph_v87:SetDesc("Moon : 7 / 8")
				end
			end)
		end
	end)
end

tabs.Race:AddToggle({
	Name = "Auto Find Mirage Island",
	Description = "",
	Default = false,
	Callback = function(findMirageValue_p167)
		_G.FindMirage = findMirageValue_p167
	end
})

do
	tabs.Race:AddToggle({
		Name = "Esp Mirage Island",
		Description = "",
		Value = false,
		Callback = function(isEnabled_p168)
			MirageIslandESP = isEnabled_p168

			if MirageIslandESP then
				task.spawn(function()
					while MirageIslandESP do
						if UpdateIslandMirageESP then
							UpdateIslandMirageESP()
						end

						task.wait(1)
					end
				end)
			elseif UpdateIslandMirageESP then
				UpdateIslandMirageESP()
			end
		end
	})
end

tabs.Race:AddToggle({
	Name = "Auto Tween To Mirage Island",
	Description = "",
	Default = false,
	Callback = function(isAutoMysticIslandEnabled_p169)
		_G.AutoMysticIsland = isAutoMysticIslandEnabled_p169
	end
})

do
	tabs.Race:AddToggle({
		Name = "Auto Tween To Highest Point",
		Description = "",
		Default = false,
		Callback = function(highestMirageValue_p170)
			_G.HighestMirage = highestMirageValue_p170
		end
	})
end

do
	tabs.Race:AddToggle({
		Name = "Auto Collect Gear",
		Description = "",
		Default = false,
		Callback = function(tPGEARValue_p171)
			_G.TPGEAR = tPGEARValue_p171
		end
	})
end

tabs.Race:AddToggle({
	Name = "Change Transparency can see",
	Description = "",
	Default = false,
	Callback = function(canValue_p172)
		_G.can = canValue_p172
	end
})
tabs.Race:AddToggle({
	Name = "Auto Tween Advanced Fruit Dealer",
	Description = "",
	Default = false,
	Callback = function(addealerValue_p173)
		_G.Addealer = addealerValue_p173
	end
})
tabs.Race:AddToggle({
	Name = "Auto Collect Mirage Chest",
	Description = "",
	Default = false,
	Callback = function(isFarmChestMEnabled_p174)
		_G.FarmChestM = isFarmChestMEnabled_p174
	end
})
tabs.Race:AddToggle({
	Name = "Auto Look At Moon",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p175)
		LookM = isEnabled_p175
	end
})

do
	tabs.Race:AddToggle({
		Name = "Look Moon + Auto V3",
		Description = "",
		Default = false,
		Callback = function(isEnabled_p176)
			LookMV3 = isEnabled_p176
		end
	})
end

do
	tabs.Race:AddButton({
		Name = "Talk With Stone",
		Description = "",
		Callback = function()
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
			replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
		end
	})
end

tabs.Race:AddSection("Races V2 And V3")
RaceMink = tabs.Race:AddToggle({
	Name = "Auto Upgrade Mink",
	Description = "",
	Default = false,
	Callback = function(isAuto_MinkEnabled_p177)
		_G.Auto_Mink = isAuto_MinkEnabled_p177
	end
})

do
	RaceHuman = tabs.Race:AddToggle({
		Name = "Auto Upgrade Human",
		Description = "",
		Default = false,
		Callback = function(isAuto_HumanEnabled_p178)
			_G.Auto_Human = isAuto_HumanEnabled_p178
		end
	})
end

do
	RaceSky = tabs.Race:AddToggle({
		Name = "Auto Upgrade Angel",
		Description = "",
		Default = false,
		Callback = function(isAuto_SkypieaEnabled_p179)
			_G.Auto_Skypiea = isAuto_SkypieaEnabled_p179
		end
	})
end

do
	RaceFish = tabs.Race:AddToggle({
		Name = "Auto Upgrade FishMan",
		Description = "",
		Default = false,
		Callback = function(isAuto_FishEnabled_p180)
			_G.Auto_Fish = isAuto_FishEnabled_p180
		end
	})
end

tabs.Race:AddSection("Trial Race V4")

local tiersV4StatusParagraph_v90 = tabs.Race:AddParagraph("Tiers V4 Status", "")

spawn(function()
	pcall(function()
		while wait(0.2) do
			tiersV4StatusParagraph_v90:SetDesc("Tiers - V4 : " .. " " .. plr.Data.Race.C.Value)
		end
	end)
end)
PullLv = tabs.Race:AddToggle({
	Name = "Auto Pull Lever",
	Description = "",
	Default = false,
	Callback = function(lverValue_p181)
		_G.Lver = lverValue_p181
	end
})
Train = tabs.Race:AddToggle({
	Name = "Auto Train V4",
	Description = "",
	Default = false,
	Callback = function(acientOneValue_p182)
		_G.AcientOne = acientOneValue_p182
	end
})

do
	tabs.Race:AddButton({
		Name = "Teleport to Temple of Time",
		Description = "",
		Callback = function()
			local LocalPlayer = game:GetService("Players").LocalPlayer
			local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
			end

			if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
				local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

				if MapStash then
					if MapStash:FindFirstChild("Temple of Time") then
						MapStash["Temple of Time"].Parent = workspace.Map
					end
				end
			end
		end
	})
end

tabs.Race:AddButton({
	Name = "Teleport to Ancient One",
	Description = "",
	Callback = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart then
			HumanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		end

		if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") and World3 then
			local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

			if MapStash and MapStash:FindFirstChild("Temple of Time") then
				MapStash["Temple of Time"].Parent = workspace.Map
			end
		end

		task.wait(2)
		tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
	end
})
tabs.Race:AddButton({
	Name = "Teleport to Ancient Clock",
	Description = "",
	Callback = function()
		local LocalPlayer = game:GetService("Players").LocalPlayer
		local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		local cFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		local cFrame2 = CFrame.new(29549, 15069, -88)

		if HumanoidRootPart then
			HumanoidRootPart.CFrame = cFrame
		end

		task.delay(2, function()
			_tp(cFrame2)
		end)

		if not workspace.Map:FindFirstChild("Temple of Time") and World3 then
			local MapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

			if MapStash and MapStash:FindFirstChild("Temple of Time") then
				MapStash["Temple of Time"].Parent = workspace.Map
			end
		end
	end
})
Doors = tabs.Race:AddToggle({
	Name = "Auto Teleport to Race Doors",
	Description = "",
	Default = false,
	Callback = function(tPDoorValue_p183)
		_G.TPDoor = tPDoorValue_p183
	end
})
Trials = tabs.Race:AddToggle({
	Name = "Auto Complete Trial Race",
	Description = "",
	Default = false,
	Callback = function(completeTrialsValue_p184)
		_G.Complete_Trials = completeTrialsValue_p184
	end
})

do
	AutoKill = tabs.Race:AddToggle({
		Name = "Auto Kill Player After Trial",
		Description = "",
		Default = false,
		Callback = function(defeatingValue_p185)
			_G.Defeating = defeatingValue_p185
		end
	})
end

tabs.Esp:AddSection("Stats")
StatusSelect = tabs.Esp:AddSlider({
	Name = "Stats Value",
	Description = "",
	Default = 10,
	Min = 0,
	Max = 1000,
	Rounding = 1,
	Callback = function(isEnabled_p186)
		pSats = isEnabled_p186
	end
})
StatsUpg = tabs.Esp:AddToggle({
	Name = "Auto Melee",
	Description = "",
	Default = false,
	Callback = function(isAuto_MeleeEnabled_p187)
		_G.Auto_Melee = isAuto_MeleeEnabled_p187
	end
})
StatsUpg = tabs.Esp:AddToggle({
	Name = "Auto Swords",
	Description = "",
	Default = false,
	Callback = function(isAuto_SwordEnabled_p188)
		_G.Auto_Sword = isAuto_SwordEnabled_p188
	end
})
StatsUpg = tabs.Esp:AddToggle({
	Name = "Auto Gun",
	Description = "",
	Default = false,
	Callback = function(isAuto_GunEnabled_p189)
		_G.Auto_Gun = isAuto_GunEnabled_p189
	end
})
StatsUpg = tabs.Esp:AddToggle({
	Name = "Auto Blox Fruit",
	Description = "",
	Default = false,
	Callback = function(isAuto_DevilFruitEnabled_p190)
		_G.Auto_DevilFruit = isAuto_DevilFruitEnabled_p190
	end
})
StatsUpg = tabs.Esp:AddToggle({
	Name = "Auto Defense",
	Description = "",
	Default = false,
	Callback = function(isAuto_DefenseEnabled_p191)
		_G.Auto_Defense = isAuto_DefenseEnabled_p191
	end
})
tabs.Esp:AddSection("Esp")
tabs.Esp:AddToggle({
	Name = "Esp Berry",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p192)
		BerryEsp = isEnabled_p192

		if isEnabled_p192 then
			task.spawn(function()
				while BerryEsp do
					berriesEsp()
					task.wait()
				end
			end)
		else
			for _, child in ipairs(workspace:GetChildren()) do
				if child:IsA("Part") then
					if child.Name:match("BerryEspPart_.*") then
						child:Destroy()
					end
				end
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Player",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p193)
		PlayerEsp = isEnabled_p193

		if isEnabled_p193 then
			task.spawn(function()
				while PlayerEsp do
					EspPly()
					task.wait()
				end
			end)
		else
			local next_ = next
			local children, children_v106 = game.Players:GetChildren()

			for _, v in next_, children, children_v106 do
				pcall(function()
					if not isnil(v.Character) then
						if not isnil(v.Character.Head) then
							if v.Character.Head:FindFirstChild("NameEsp" .. Number) then
								v.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
							end
						end
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Chest",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p194)
		ChestESP = isEnabled_p194

		if isEnabled_p194 then
			task.spawn(function()
				while ChestESP do
					ChestEsp()
					task.wait()
				end
			end)
		else
			for _, v in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
				local ChestEspAttachment = v:FindFirstChild("ChestEspAttachment")

				if ChestEspAttachment then
					ChestEspAttachment:Destroy()
				end
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Fruit",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p195)
		DevilFruitESP = isEnabled_p195

		if isEnabled_p195 then
			local function localFunction112_v112()
				while DevilFruitESP do
					DevEsp()
					task.wait()
				end
			end

			task.spawn(localFunction112_v112)
		else
			local next_ = next
			local children, children_v115 = workspace:GetChildren()

			for _, v in next_, children, children_v115 do
				pcall(function()
					if v:FindFirstChild("Handle") then
						if not v.Handle:FindFirstChild("NameEsp" .. Number) then
							return
						end

						v.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Island",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p196)
		IslandESP = isEnabled_p196

		if isEnabled_p196 then
			task.spawn(function()
				while IslandESP do
					LocationEsp()
					task.wait()
				end
			end)
		else
			local next_ = next
			local children, children_v120 = workspace._WorldOrigin.Locations:GetChildren()

			for _, v in next_, children, children_v120 do
				pcall(function()
					if v:FindFirstChild("NameEsp") then
						v:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Flower",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p197)
		FlowerESP = isEnabled_p197

		if isEnabled_p197 then
			task.spawn(function()
				while FlowerESP do
					flowerEsp()
					task.wait()
				end
			end)
		else
			for _, child in pairs(workspace:GetChildren()) do
				pcall(function()
					if (child.Name == "Flower2" or child.Name == "Flower1") and child:FindFirstChild("NameEsp" .. Number) then
						child:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Legendary Sword",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p198)
		LegenS = isEnabled_p198

		if isEnabled_p198 then
			task.spawn(function()
				while LegenS do
					LegenSword()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Lgd") then
			workspace:FindFirstChild("Lgd"):Destroy()
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Haki Color",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p199)
		ColorEsp = isEnabled_p199

		if isEnabled_p199 then
			task.spawn(function()
				while ColorEsp do
					HakiClorEsp()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Gay") then
			workspace:FindFirstChild("Gay"):Destroy()
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Gear",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p200)
		ESPGear = isEnabled_p200

		if isEnabled_p200 then
			task.spawn(function()
				while ESPGear do
					gearEsp()
					task.wait()
				end
			end)
		else
			local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")
			local pairs_ = pairs
			local descendants = MysticIsland and MysticIsland:GetDescendants() or {}

			for _, descendant in pairs_(descendants) do
				pcall(function()
					if descendant:FindFirstChild("NameEsp") then
						descendant:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Sea Event Island",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p201)
		EspEventIsland = isEnabled_p201

		if isEnabled_p201 then
			task.spawn(function()
				while EspEventIsland do
					EventIslandEsp()
					task.wait()
				end
			end)
		else
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				pcall(function()
					if child:FindFirstChild("NameEsp") then
						child:FindFirstChild("NameEsp"):Destroy()
					end
				end)
			end
		end
	end
})
tabs.Esp:AddToggle({
	Name = "Esp Advanced Dealer",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p202)
		advanEsp = isEnabled_p202

		if isEnabled_p202 then
			task.spawn(function()
				while advanEsp do
					AdvanFruitEsp()
					task.wait()
				end
			end)
		elseif workspace:FindFirstChild("Adv") then
			workspace:FindFirstChild("Adv"):Destroy()
		end
	end
})
tabs.Raids:AddSection("Fruit")

do
	local stockFruitParagraph_v132 = tabs.Raids:AddParagraph("Stock Fruit", "Loading...")

	task.spawn(function()
		if task.wait(60) then
			repeat
				pcall(function()
					stockFruitParagraph_v132:SetDesc(getFruitStock())
				end)
			until not task.wait(60)
		end
	end)
	pcall(function()
		stockFruitParagraph_v132:SetDesc(getFruitStock())
	end)
end

RandomFF = tabs.Raids:AddToggle({
	Name = "Auto Random Fruit",
	Description = "",
	Default = false,
	Callback = function(isRandom_AutoEnabled_p203)
		_G.Random_Auto = isRandom_AutoEnabled_p203
		_G.RandomFruitCooldown = nil
	end
})
DropF = tabs.Raids:AddToggle({
	Name = "Auto Drop Fruit",
	Description = "",
	Default = false,
	Callback = function(isDropFruitEnabled_p204)
		_G.DropFruit = isDropFruitEnabled_p204
	end
})
StoredF = tabs.Raids:AddToggle({
	Name = "Auto Store Fruit",
	Description = "",
	Default = false,
	Callback = function(isStoreFEnabled_p205)
		_G.StoreF = isStoreFEnabled_p205
	end
})

do
	TwF = tabs.Raids:AddToggle({
		Name = "Auto Tween to Fruit",
		Description = "",
		Default = false,
		Callback = function(isTwFruitsEnabled_p206)
			_G.TwFruits = isTwFruitsEnabled_p206
		end
	})
end

BringF = tabs.Raids:AddToggle({
	Name = "Auto Collect Fruit",
	Description = "",
	Default = false,
	Callback = function(instanceFValue_p207)
		_G.InstanceF = instanceFValue_p207
	end
})
tabs.Raids:AddDropdown({
	Name = "Select Fruit Shop",
	Options = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Eagle-Eagle",
		"Diamond-Diamond",
		"Light-Light",
		"Rubber-Rubber",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Buddha-Buddha",
		"Love-Love",
		"Creation-Creation",
		"Spider-Spider",
		"Sound-Sound",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Mammoth-Mammoth",
		"Dough-Dough",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Control-Control",
		"Spirit-Spirit",
		"Leopard-Leopard",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Dragon-Dragon"
	},
	Callback = function(callbackValue1_p208)
		getgenv().SelectFruit = callbackValue1_p208
	end
})
tabs.Raids:AddToggle({
	Name = "Auto Buy Fruit Shop",
	Default = false,
	Callback = function(isEnabled_p209)
		getgenv().AutoBuyFruitSniper = isEnabled_p209
	end
})
tabs.Raids:AddSection("Raid")
DungeonTables = {
	"Flame",
	"Ice",
	"Quake",
	"Light",
	"Dark",
	"String",
	"Rumble",
	"Magma",
	"Human: Buddha",
	"Sand",
	"Bird: Phoenix",
	"Dough"
}
Q = tabs.Raids:AddDropdown({
	Name = "Select Chip",
	Description = "",
	Options = DungeonTables,
	Callback = function(selectedChip_p210)
		_G.SelectChip = selectedChip_p210
	end
})

do
	Q = tabs.Raids:AddToggle({
		Name = "Auto Select Raid Chip",
		Description = "",
		Default = false,
		Callback = function(isAutoSelectDungeonEnabled_p211)
			_G.AutoSelectDungeon = isAutoSelectDungeonEnabled_p211
		end
	})
end

do
	tabs.Raids:AddToggle({
		Name = "Get Fruit In Inventory Below 1M",
		Default = false,
		Callback = function(isEnabled_p212)
			getgenv().AutoGetFruit = isEnabled_p212
		end
	})
end

AutoChipBeli = tabs.Raids:AddToggle({
	Name = "Auto Buy Chip",
	Description = "",
	Default = false,
	Callback = function(isAutoChipBeliEnabled_p213)
		_G.AutoChipBeli = isAutoChipBeliEnabled_p213
	end
})
AutoChipFruit = tabs.Raids:AddToggle({
	Name = "Auto Buy Chip Fruit",
	Description = "",
	Default = false,
	Callback = function(isAutoChipFruitEnabled_p214)
		_G.AutoChipFruit = isAutoChipFruitEnabled_p214
	end
})
StartR = tabs.Raids:AddToggle({
	Name = "Auto Start Raid",
	Description = "",
	Default = false,
	Callback = function(isAuto_StartRaidEnabled_p215)
		_G.Auto_StartRaid = isAuto_StartRaidEnabled_p215
	end
})

do
	Raiding = tabs.Raids:AddToggle({
		Name = "Auto Raid + Next Island",
		Description = "",
		Default = false,
		Callback = function(isRaidingEnabled_p216)
			_G.Raiding = isRaidingEnabled_p216
		end
	})
end

KillAuraRaid = tabs.Raids:AddToggle({
	Name = "Kill Aura (Island 4 & 5)",
	Description = "",
	Default = false,
	Callback = function(isKillAuraRaidEnabled_p217)
		_G.KillAuraRaid = isKillAuraRaidEnabled_p217
	end
})

do
	tabs.Raids:AddToggle({
		Name = "Auto Awakening",
		Description = "",
		Default = false,
		Callback = function(isAuto_AwakenerEnabled_p218)
			_G.Auto_Awakener = isAuto_AwakenerEnabled_p218
		end
	})
end

tabs.Raids:AddToggle({
	Name = "Teleport To Lab",
	Default = false,
	Callback = function(tpLabValue_p219)
		_G.TpLab = tpLabValue_p219

		while _G.TpLab do
			wait()

			if _G.TpLab then
				if World2 and _G.TpLab then
					_tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
				elseif World3 and _G.TpLab then
					_tp(CFrame.new(-5046, 314, -2960))
				end
			end
		end
	end
})
tabs.Raids:AddSection("Law")
tabs.Raids:AddButton({
	Name = "Buy Chip Law",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
	end
})
tabs.Raids:AddButton({
	Name = "Start Law",
	Description = "",
	Callback = function()
		fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
	end
})
tabs.Raids:AddToggle({
	Name = "Auto Buy Microchip Law",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p220)
		getgenv().AutoBuyMicrochipLaw = isEnabled_p220
	end
})

do
	tabs.Raids:AddToggle({
		Name = "Auto Start Law",
		Description = "",
		Default = false,
		Callback = function(isEnabled_p221)
			getgenv().AutoStartLawRaids = isEnabled_p221
		end
	})
end

tabs.Raids:AddToggle({
	Name = "Auto Kill Law",
	Description = "",
	Default = false,
	Callback = function(isAutoLawKakEnabled_p222)
		_G.AutoLawKak = isAutoLawKakEnabled_p222
	end
})
tabs.Raids:AddSection("Dungeon")
tabs.Raids:AddToggle({
	Name = "Auto Dungeon",
	Description = "",
	Default = false,
	Callback = function(isAutoFarmDungeonEnabled_p223)
		_G.AutoFarmDungeon = isAutoFarmDungeonEnabled_p223
	end
})

do
	tabs.Raids:AddToggle({
		Name = "TP Exit (1)",
		Default = false,
		Callback = function(tPFloor1Value_p224)
			_G.TPFloor1 = tPFloor1Value_p224
		end
	})
end

do
	tabs.Raids:AddToggle({
		Name = "TP Exit (2)",
		Default = false,
		Callback = function(tPFloor2Value_p225)
			_G.TPFloor2 = tPFloor2Value_p225
		end
	})
end

tabs.Raids:AddToggle({
	Name = "TP Exit (3)",
	Default = false,
	Callback = function(tPFloor3Value_p226)
		_G.TPFloor3 = tPFloor3Value_p226
	end
})
tabs.Raids:AddToggle({
	Name = "TP Exit (4)",
	Default = false,
	Callback = function(tPFloor4Value_p227)
		_G.TPFloor4 = tPFloor4Value_p227
	end
})
tabs.Combat:AddSection("Combat")

do
	local allPlayersOnServerParagraph_v133 = tabs.Combat:AddParagraph("All Players On Server", "")

	spawn(function()
		while wait(Sec) do
			pcall(function()
				local playersService_v134 = #game:GetService("Players"):GetPlayers()

				if playersService_v134 == 12 then
					allPlayersOnServerParagraph_v133:SetDesc("All Players : " .. playersService_v134 .. " / 12 [Max]")
				else
					allPlayersOnServerParagraph_v133:SetDesc("All Players : " .. playersService_v134 .. " / 12")
				end
			end)
		end
	end)
end

do
	local aimbotStatusParagraph_v135 = tabs.Combat:AddParagraph("Aimbot Status", "")

	Checking_AimStatus = function()
		if _G.AimCam then
			return "Aimbot Camera"
		end

		if _G.AimbotGun then
			return "Aimbot Guns"
		end

		return ""
	end
	spawn(function()
		if wait(0.2) then
			repeat
				pcall(function()
					if not _G.AimMethod then
						aimbotStatusParagraph_v135:SetDesc("Aimbot - Skills : False")
					elseif _G.AimCam or _G.AimbotGun then
						aimbotStatusParagraph_v135:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
					else
						aimbotStatusParagraph_v135:SetDesc("Aimbot - Skills : True")
					end
				end)
			until not wait(0.2)
		end
	end)
end

tabs.Combat:AddDropdown({
	Name = "Select Players",
	Description = "",
	Options = PlrList,
	Callback = function(playersListValue_p228)
		_G.PlayersList = playersListValue_p228
	end
})
tabs.Combat:AddToggle({
	Name = "Teleport To Select Players",
	Description = "",
	Default = false,
	Callback = function(tpPlyValue_p229)
		_G.TpPly = tpPlyValue_p229
	end
})
tabs.Combat:AddToggle({
	Name = "Spectate Select Players",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p230)
		SpectatePlys = isEnabled_p230
	end
})
tabs.Combat:AddDropdown({
	Name = "Select Aim Method",
	Description = "",
	Options = {
		"Aim Player",
		"Nearest Aim"
	},
	Callback = function(isEnabled_p231)
		ABmethod = isEnabled_p231
	end
})
tabs.Combat:AddToggle({
	Name = "Aimbot Method Skills",
	Description = "",
	Default = false,
	Callback = function(selectedAimMethod_p232)
		_G.AimMethod = selectedAimMethod_p232
	end
})

do
	tabs.Combat:AddToggle({
		Name = "Aimbot Camera Closet Players",
		Description = "",
		Default = false,
		Callback = function(aimCamValue_p233)
			_G.AimCam = aimCamValue_p233
		end
	})
end

tabs.Combat:AddSection("Quest Player")
tabs.Combat:AddButton({
	Name = "Get player quest",
	Description = "",
	Callback = function()
		pcall(function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
		end)
	end
})
tabs.Combat:AddToggle({
	Name = "Auto Get Player Quest",
	Description = "",
	Default = false,
	Callback = function(isAutoReceivePlayerQuestEnabled_p234)
		_G.AutoReceivePlayerQuest = isAutoReceivePlayerQuestEnabled_p234
	end
})
tabs.Combat:AddToggle({
	Name = "Auto Kill Player Quest",
	Default = false,
	Callback = function(isAutoPlayerHunterEnabled_p235)
		_G.AutoPlayerHunter = isAutoPlayerHunterEnabled_p235

		if not isAutoPlayerHunterEnabled_p235 then
			Useskill = false
		end
	end
})
tabs.Combat:AddToggle({
	Name = "Auto Enable PvP",
	Description = "",
	Default = false,
	Callback = function(isAutoPvPEnabled_p236)
		_G.AutoPvP = isAutoPvPEnabled_p236
	end
})
tabs.Combat:AddToggle({
	Name = "Auto Safe Mode",
	Default = false,
	Callback = function(isSafeModeEnabled_p237)
		_G.SafeMode = isSafeModeEnabled_p237
	end
})
tabs.Combat:AddSection("Local Player Setting")
tabs.Combat:AddToggle({
	Name = "Enable Fly",
	Default = false,
	Callback = function(isEnabled_p238)
		toggleFly(isEnabled_p238)
	end
})
tabs.Combat:AddSlider({
	Name = "Speed Fly Mode",
	Min = 10,
	Max = 200,
	Default = 50,
	Callback = function(isEnabled_p239)
		updateFlySpeed(isEnabled_p239)
	end
})
tabs.Combat:AddToggle({
	Name = "Dash No Cooldown",
	Default = false,
	Callback = function(isEnabled_p240)
		getgenv().DodgeNoCD = isEnabled_p240
	end
})

do
	tabs.Combat:AddToggle({
		Name = "Instance Mink V3 [ INF ]",
		Description = "",
		Default = false,
		Callback = function(isEnabled_p241)
			InfAblities = isEnabled_p241
		end
	})
end

tabs.Combat:AddToggle({
	Name = "Instance Energy [ INF ]",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p242)
		infEnergy = isEnabled_p242

		if isEnabled_p242 then
			getInfinity_Ability("Energy", infEnergy)
		end
	end
})
tabs.Combat:AddToggle({
	Name = "Instance Soru [ INF ]",
	Description = "",
	Default = false,
	Callback = function(infSoruValue_p243)
		_G.InfSoru = infSoruValue_p243

		if infSoruValue_p243 then
			getInfinity_Ability("Soru", _G.InfSoru)
		end
	end
})
tabs.Combat:AddToggle({
	Name = "Instance Observation Range [ INF ]",
	Description = "",
	Default = false,
	Callback = function(infiniteObRangeValue_p244)
		_G.InfiniteObRange = infiniteObRangeValue_p244

		if infiniteObRangeValue_p244 then
			getInfinity_Ability("Observation", _G.InfiniteObRange)
		end
	end
})
tabs.Combat:AddToggle({
	Name = "Ignore Same Teams",
	Description = "",
	Default = false,
	Callback = function(selectedNoAimTeam_p245)
		_G.NoAimTeam = selectedNoAimTeam_p245
	end
})
tabs.Combat:AddToggle({
	Name = "Accept Allies",
	Description = "",
	Default = false,
	Callback = function(acceptAllyValue_p246)
		_G.AcceptAlly = acceptAllyValue_p246
	end
})
tabs.Travel:AddSection("Sea")
tabs.Travel:AddButton({
	Name = "Travel Sea 1",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelMain")
	end
})
tabs.Travel:AddButton({
	Name = "Travel Sea 2",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
	end
})

do
	tabs.Travel:AddButton({
		Name = "Travel Sea 3",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("TravelZou")
		end
	})
end

tabs.Travel:AddSection("Island")
Location = {}

for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
	table.insert(Location, child.Name)
end

Travelllll = tabs.Travel:AddDropdown({
	Name = "Select Island",
	Description = "",
	Options = Location,
	Callback = function(islandValue_p247)
		_G.Island = islandValue_p247
	end
})
GoIsland = tabs.Travel:AddToggle({
	Name = "Auto Teleport",
	Description = "",
	Default = false,
	Callback = function(isTeleportEnabled_p248)
		_G.Teleport = isTeleportEnabled_p248

		if isTeleportEnabled_p248 then
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				if child.Name == _G.Island then
					while true do
						wait()
						_tp(child.CFrame * CFrame.new(0, 30, 0))

						if not _G.Teleport then
							break
						elseif Root.CFrame == child.CFrame then
							break
						end
					end
				end
			end
		end
	end
})
tabs.Travel:AddSection("Portal")

if World1 then
	Location_Portal = {
		"Sky",
		"UnderWater"
	}
elseif World2 then
	Location_Portal = {
		"SwanRoom",
		"Cursed Ship"
	}
elseif World3 then
	Location_Portal = {
		"Castle On The Sea",
		"Mansion Cafe",
		"Hydra Teleport",
		"Canvendish Room",
		"Temple of Time"
	}
end

PortalTP = tabs.Travel:AddDropdown({
	Name = "Select Portal",
	Options = Location_Portal,
	Callback = function(islandPTValue_p249)
		_G.Island_PT = islandPTValue_p249
	end
})
tabs.Travel:AddButton({
	Name = "Teleport Portal",
	Description = "",
	Callback = function()
		if _G.Island_PT == "Sky" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
		elseif _G.Island_PT == "UnderWater" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
		elseif _G.Island_PT == "SwanRoom" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
		elseif _G.Island_PT == "Cursed Ship" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
		elseif _G.Island_PT == "Castle On The Sea" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
		elseif _G.Island_PT == "Mansion Cafe" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
		elseif _G.Island_PT == "Hydra Teleport" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
		elseif _G.Island_PT == "Canvendish Room" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
		elseif _G.Island_PT == "Temple of Time" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335, -3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
		end
	end
})
tabs.Travel:AddSection("NPC")

for _, child in pairs(replicated.NPCs:GetChildren()) do
	table.insert(NPCList, child.Name)
end

NPCsPos = tabs.Travel:AddDropdown({
	Name = "Select NPC",
	Options = NPCList,
	Callback = function(callbackValue1_p250)
		NPClist = callbackValue1_p250
	end
})
GoNPCs = tabs.Travel:AddToggle({
	Name = "Tween to NPC",
	Description = "",
	Default = false,
	Callback = function(tPNpcValue_p251)
		_G.TPNpc = tPNpcValue_p251
	end
})
tabs.Shop:AddSection("Shop")

do
	tabs.Shop:AddButton({
		Name = "Buy Buso",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Geppo",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Soru",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Ken",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end
})
tabs.Shop:AddSection("Fighting Style")
tabs.Shop:AddButton({
	Name = "Buy Black Leg",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Electro",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectro")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Fishman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy DragonClaw",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Superhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Death Step",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Sharkman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
	end
})
tabs.Shop:AddButton({
	Name = "Buy ElectricClaw",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
	end
})
tabs.Shop:AddButton({
	Name = "Buy DragonTalon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Godhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
	end
})
tabs.Shop:AddButton({
	Name = "Buy SanguineArt",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
	end
})
tabs.Shop:AddSection("Accessories")
tabs.Shop:AddButton({
	Name = "Buy Tomoe Ring",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Black Cape",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Swordsman Hat",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Bizarre Rifle",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
		end
	})
end

do
	tabs.Shop:AddButton({
		Name = "Buy Ghoul Mask",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
		end
	})
end

tabs.Shop:AddSection("Weapon")
tabs.Shop:AddButton({
	Name = "Buy Cutlass",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Iron Mace",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Duel Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Triple Katana",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Pipe",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Dual-Headed Blade",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Bisento",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Soul Cane",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
		end
	})
end

do
	tabs.Shop:AddButton({
		Name = "Buy Slingshot",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
		end
	})
end

tabs.Shop:AddButton({
	Name = "Buy Musket",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Dual Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Refined Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Cannon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
	end
})

do
	tabs.Shop:AddButton({
		Name = "Buy Kabucha",
		Description = "",
		Callback = function()
			replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
		end
	})
end

tabs.Shop:AddSection("Fragment")
tabs.Shop:AddButton({
	Name = "Buy Refund Stats",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Reroll Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Ghoul Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
	end
})
tabs.Shop:AddButton({
	Name = "Buy Cyborg Race (2.5k)",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
	end
})
tabs.Shop:AddButton({
	Name = "Buy Draco Race",
	Callback = function()
		_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))

		local vector3 = Vector3.new(5814.42724609375, 1208.3267822265625, 884.57855224609375)
		local Character = player.Character or player.CharacterAdded:Wait()

		repeat
			wait()
		until (Character.HumanoidRootPart.Position - vector3).Magnitude < 1

		game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
			NPC = "Dragon Wizard",
			Command = "DragonRace"
		} }))
	end
})
tabs.Misc:AddSection("Server")
tabs.Misc:AddButton({
	Name = "Redeem All Codes",
	Description = "",
	Callback = function()
		local dataTable_t6 = {
			"LIGHTNINGABUSE",
			"1LOSTADMIN",
			"ADMINFIGHT",
			"GIFTING_HOURS",
			"NOMOREHACK",
			"BANEXPLOIT",
			"WildDares",
			"BossBuild",
			"GetPranked",
			"EARN_FRUITS",
			"SUB2GAMERROBOT_RESET1",
			"KITT_RESET",
			"Bignews",
			"CHANDLER",
			"Fudd10",
			"fudd10_v2",
			"Sub2UncleKizaru",
			"FIGHT4FRUIT",
			"kittgaming",
			"TRIPLEABUSE",
			"Sub2CaptainMaui",
			"Sub2Fer999",
			"Enyu_is_Pro",
			"Magicbus",
			"JCWK",
			"Starcodeheo",
			"Bluxxy",
			"SUB2GAMERROBOT_EXP1",
			"Sub2NoobMaster123",
			"Sub2Daigrock",
			"Axiore",
			"TantaiGaming",
			"StrawHatMaine",
			"Sub2OfficialNoobie",
			"TheGreatAce",
			"JULYUPDATE_RESET",
			"ADMINHACKED",
			"SEATROLLING",
			"24NOADMIN",
			"ADMIN_TROLL",
			"NEWTROLL",
			"SECRET_ADMIN",
			"staffbattle",
			"NOEXPLOIT",
			"NOOB2ADMIN",
			"CODESLIDE",
			"fruitconcepts",
			"krazydares"
		}
		local Redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")

		if not Redeem then
			return
		end

		for _, v in ipairs(dataTable_t6) do
			task.wait(0)
			pcall(function()
				if Redeem.InvokeServer then
					Redeem:InvokeServer(v)
				else
					Redeem:FireServer(v)
				end
			end)
		end
	end
})
tabs.Misc:AddButton({
	Name = "Rejoin Server",
	Description = "",
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
	end
})

do
	tabs.Misc:AddButton({
		Name = "Hop Server",
		Description = "",
		Callback = function()
			task.spawn(function()
				local HttpService = game:GetService("HttpService")
				local TeleportService = game:GetService("TeleportService")
				local Players = game:GetService("Players")
				local ok, result = pcall(function()
					local response = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")

					return HttpService:JSONDecode(response).data
				end)

				if ok and result then
					local id

					for _, v in pairs(result) do
						if v.playing < v.maxPlayers then
							id = v.id
						end
					end

					if id then
						pcall(function()
							TeleportService:TeleportToPlaceInstance(game.PlaceId, id, Players.LocalPlayer)
						end)
					end
				end
			end)
		end
	})
end

tabs.Misc:AddButton({
	Name = "Hop to Lowest Players",
	Description = "",
	Callback = function()
		game:GetService("HttpService")

		local TeleportService = game:GetService("TeleportService")
		local nextPageCursor
		local localValue159_v159

		repeat
			local listServersResult_v160 = ListServers(nextPageCursor)

			localValue159_v159 = listServersResult_v160.data[1]
			nextPageCursor = listServersResult_v160.nextPageCursor
		until localValue159_v159

		TeleportService:TeleportToPlaceInstance(game.PlaceId, localValue159_v159.id, plr)
	end
})

do
	tabs.Misc:AddButton({
		Name = "Hop to Lowest Pings Server",
		Description = "",
		Callback = function()
			game:GetService("HttpService")

			local TeleportService = game:GetService("TeleportService")
			local Stats = game:GetService("Stats")
			local placeId_v163 = fetchServersData(game.PlaceId, 100)

			if not placeId_v163 then
				return
			end

			local localValue164_v164 = placeId_v163[1]

			for _, v in pairs(placeId_v163) do
				if v.ping < localValue164_v164.ping and v.playing < v.maxPlayers then
					localValue164_v164 = v
				end
			end

			task.wait(0.5)

			if tonumber(Stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("(%d+)")) >= 100 then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, localValue164_v164.id)
			end
		end
	})
end

tabs.Misc:AddTextBox({
	Name = "Input Job Id",
	Placeholder = "Job ID",
	ClearOnFocus = true,
	Callback = function(callbackValue1_p252)
		getgenv().Job = callbackValue1_p252
	end
})
tabs.Misc:AddButton({
	Name = "Teleport Job ID",
	Callback = function()
		if getgenv().Job and getgenv().Job ~= "" then
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job, game.Players.LocalPlayer)
		end
	end
})
tabs.Misc:AddButton({
	Name = "Copy Job ID",
	Description = "",
	Callback = function()
		setclipboard(tostring(game.JobId))
	end
})
tabs.Misc:AddSection("GUI")

do
	tabs.Misc:AddButton({
		Name = "Open Awakenings Expert",
		Description = "",
		Callback = function()
			plr.PlayerGui.Main.AwakeningToggler.Visible = true
		end
	})
end

tabs.Misc:AddButton({
	Name = "Open Title Selection",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("getTitles", true)
		plr.PlayerGui.Main.Titles.Visible = true
	end
})
DisbleChat = tabs.Misc:AddToggle({
	Name = "Disable Chat GUI",
	Description = "",
	Default = false,
	Callback = function(rechatValue_p253)
		_G.Rechat = rechatValue_p253

		if _G.Rechat == true then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
		elseif _G.chat == false then
			game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
		end
	end
})

do
	DisbleLeaderB = tabs.Misc:AddToggle({
		Name = "Disable Leader Board GUI",
		Description = "",
		Default = false,
		Callback = function(isEnabled_p254)
			ReLeader = isEnabled_p254

			if ReLeader == true then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
			elseif ReLeader == false then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
			end
		end
	})
end

tabs.Misc:AddSection("Boost FPS")

do
	rtxM = tabs.Misc:AddToggle({
		Name = "Turn on RTX Mode",
		Description = "",
		Default = false,
		Callback = function(selectedRTXMode_p255)
			_G.RTXMode = selectedRTXMode_p255

			local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)
			local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", game.Lighting)

			OldAmbient = game.Lighting.Ambient
			OldBrightness = game.Lighting.Brightness
			OldColorShift_Top = game.Lighting.ColorShift_Top
			OldBrightnessc = ColorCorrectionEffect.Brightness
			OldContrastc = ColorCorrectionEffect.Contrast
			OldTintColorc = ColorCorrectionEffect.TintColor
			OldTintColore = ColorCorrectionEffect2.TintColor

			if not _G.RTXMode then
				return
			end

			while _G.RTXMode do
				wait()
				game.Lighting.Ambient = Color3.fromRGB(33, 33, 33)
				game.Lighting.Brightness = 0.3
				ColorCorrectionEffect.Brightness = 0.176
				ColorCorrectionEffect.Contrast = 0.39
				ColorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
				game.Lighting.FogEnd = 999

				if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
					local PointLight = Instance.new("PointLight")

					PointLight.Parent = plr.Character.HumanoidRootPart
					PointLight.Range = 15
					PointLight.Color = Color3.fromRGB(217, 145, 57)
				end

				if not _G.RTXMode then
					game.Lighting.Ambient = OldAmbient
					game.Lighting.Brightness = OldBrightness
					game.Lighting.ColorShift_Top = OldColorShift_Top
					ColorCorrectionEffect.Contrast = OldContrastc
					ColorCorrectionEffect.Brightness = OldBrightnessc
					ColorCorrectionEffect.TintColor = OldTintColorc
					ColorCorrectionEffect2.TintColor = OldTintColore
					game.Lighting.FogEnd = 2500
					plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
				end
			end
		end
	})
end

tabs.Misc:AddButton({
	Name = "Turn on Fast Mode",
	Description = "",
	Callback = function()
		local descendants, descendants_v171 = workspace:GetDescendants()

		for _, v in next, descendants, descendants_v171 do
			if table.find(Past, v.ClassName) then
				v.Material = "Plastic"
			end
		end
	end
})
tabs.Misc:AddButton({
	Name = "Turn on Low CPU",
	Description = "",
	Callback = function()
		LowCpu()
	end
})
tabs.Misc:AddButton({
	Name = "Remove Sky Fog",
	Description = "",
	Callback = function()
		if Lighting:FindFirstChild("LightingLayers") then
			Lighting.LightingLayers:Destroy()
		end

		if Lighting:FindFirstChild("SeaTerrorCC") then
			Lighting.SeaTerrorCC:Destroy()
		end

		if Lighting:FindFirstChild("FantasySky") then
			Lighting.FantasySky:Destroy()
		end
	end
})
tabs.Misc:AddSection("Other")
tabs.Misc:AddButton({
	Name = "Rain Fruits (Client)",
	Description = "",
	Callback = function()
		for _, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
			child.Parent = game.Workspace.Map
			child:MoveTo(plr.Character.PrimaryPart.Position + Vector3.new(math.random(-50, 50), 100, math.random(-50, 50)))

			if child.Fruit:FindFirstChild("AnimationController") then
				child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(child.Fruit:FindFirstChild("Idle")):Play()
			end

			child.Handle.Touched:Connect(function(part)
				if part.Parent == plr.Character then
					child.Parent = plr.Backpack
					plr.Character.Humanoid:EquipTool(child)
				end
			end)
		end
	end
})
briggt1 = tabs.Misc:AddToggle({
	Name = "Turn on Full Bright",
	Description = "",
	Default = false,
	Callback = function(isEnabled_p256)
		bright = isEnabled_p256

		if isEnabled_p256 == true then
			Lighting.Ambient = Color3.new(1, 1, 1)
			Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
			Lighting.ColorShift_Top = Color3.new(1, 1, 1)
		else
			Lighting.Ambient = Color3.new(0, 0, 0)
			Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
			Lighting.ColorShift_Top = Color3.new(0, 0, 0)
		end
	end
})
tabs.Misc:AddButton({
	Name = "Turn on increase Boats",
	Description = "",
	Callback = function()
		for _, descendant in pairs(workspace.Boats:GetDescendants()) do
			if table.find(ListSeaBoat, descendant.Name) then
				if tostring(descendant.Owner.Value) == tostring(plr.Name) then
					descendant.VehicleSeat.MaxSpeed = 350
					descendant.VehicleSeat.Torque = 0.2
					descendant.VehicleSeat.TurnSpeed = 5
					descendant.VehicleSeat.HeadsUpDisplay = true
				end
			end
		end
	end
})
tabs.Misc:AddButton({
	Name = "Set Pirate Team",
	Description = "",
	Callback = function()
		Pirates()
	end
})

do
	tabs.Misc:AddButton({
		Name = "Set Marine Team",
		Description = "",
		Callback = function()
			Marines()
		end
	})
end

UnPortal = tabs.Misc:AddToggle({
	Name = "Unlock All Portals",
	Description = "",
	Default = false,
	Callback = function(portalUnLockValue_p257)
		_G.PortalUnLock = portalUnLockValue_p257
	end
})
HakiSt = {
	"State 0",
	"State 1",
	"State 2",
	"State 3",
	"State 4",
	"State 5"
}

do
	HakiStat = tabs.Misc:AddDropdown({
		Name = "Select Haki States",
		Options = HakiSt,
		Callback = function(selectedStateHaki_p258)
			_G.SelectStateHaki = selectedStateHaki_p258
		end
	})
end

tabs.Misc:AddButton({
	Name = "ChangeBusoStage",
	Description = "",
	Callback = function()
		if _G.SelectStateHaki == "State 0" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
		elseif _G.SelectStateHaki == "State 1" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
		elseif _G.SelectStateHaki == "State 2" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
		elseif _G.SelectStateHaki == "State 3" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
		elseif _G.SelectStateHaki == "State 4" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
		elseif _G.SelectStateHaki == "State 5" then
			replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
		end
	end
})
DayN = tabs.Misc:AddDropdown({
	Name = "Select Time",
	Description = "",
	Options = {
		"Day",
		"Night"
	},
	Default = Day,
	Callback = function(selectedDN_p259)
		_G.SelectDN = selectedDN_p259
	end
})

do
	dayornight = tabs.Misc:AddToggle({
		Name = "Turn on Time",
		Description = "",
		Default = false,
		Callback = function(daylightNValue_p260)
			_G.daylightN = daylightNValue_p260
		end
	})
end

walkWater = tabs.Misc:AddToggle({
	Name = "Turn on Walk on Water",
	Description = "",
	Default = true,
	Callback = function(isWalkWater_PartEnabled_p261)
		_G.WalkWater_Part = isWalkWater_PartEnabled_p261

		if _G.WalkWater_Part then
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
		else
			game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
		end
	end
})

do
	iceWalk = tabs.Misc:AddToggle({
		Name = "Turn on Ice Walk",
		Description = "",
		Default = false,
		Callback = function(isWalkWaterEnabled_p262)
			_G.WalkWater = isWalkWaterEnabled_p262
		end
	})
end

window:Notify({
	Title = "Redz Hub",
	Content = "Redz Hub comeback",
	Image = "rbxassetid://132684424743910",
	Duration = 5
})
