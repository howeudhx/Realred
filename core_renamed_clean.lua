-- discord.gg/syncrypt

local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end

local UserInputService = game:GetService("UserInputService")

FARM_RANGE = FARM_RANGE or 300
Range = Range or 100
ply = ply or game:GetService("Players")
Core = Core or {}
getgenv().Core = Core
ply = game.Players
plr = ply.LocalPlayer
Root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
replicated = game:GetService("ReplicatedStorage")
Lv = game.Players.LocalPlayer.Data.Level.Value
TeleportService = game:GetService("TeleportService")
TW = game:GetService("TweenService")
Lighting = game:GetService("Lighting")
Enemies = workspace.Enemies
vim1 = game:GetService("VirtualInputManager")
vim2 = game:GetService("VirtualUser")
TeamSelf = plr.Team
RunSer = game:GetService("RunService")
Stats = game:GetService("Stats")
Energy = plr.Character and plr.Character:FindFirstChild("Energy") and plr.Character.Energy.Value or 100
BringConnections = {}
BossList = {}
MaterialList = {}
NPCList = {}
PlrList = {}
shouldTween = false
getgenv().OnFarm = false
getgenv().AutoMaterial = false
NextIs = false
senth = false
senth2 = false
SoulGuitar = false
KenTest = true
debug = false
Brazier1 = false
Brazier2 = false
Brazier3 = false
Sec = 0.1
ClickState = 0
Num_self = 25

local Players = game:GetService("Players")

for _, player in pairs(Players:GetPlayers()) do
	table.insert(PlrList, player.Name)
end

game:GetService("Players").PlayerAdded:Connect(function(player)
	table.insert(PlrList, player.Name)
end)
game:GetService("Players").PlayerRemoving:Connect(function(player)
	local foundIndex_v8 = table.find(PlrList, player.Name)

	if foundIndex_v8 then
		table.remove(PlrList, foundIndex_v8)
	end
end)
PrehisUser = {
	Find = false,
	Skills = false,
	DE = false
}
plr.CharacterAdded:Connect(function(character)
	local HumanoidRootPart = character:WaitForChild("HumanoidRootPart", 15)

	if HumanoidRootPart then
		Root = HumanoidRootPart
	end
end)

local Loading

repeat
	Loading = plr.PlayerGui:WaitForChild("Main"):WaitForChild("Loading") and game:IsLoaded()
	task.wait()
until Loading

World1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
World2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
World3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089
Marines = function()
	replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
end
Pirates = function()
	replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
end

if World1 then
	BossList = {
		"The Gorilla King",
		"Bobby",
		"The Saw",
		"Yeti",
		"Mob Leader",
		"Vice Admiral",
		"Saber Expert",
		"Warden",
		"Chief Warden",
		"Swan",
		"Magma Admiral",
		"Fishman Lord",
		"Wysper",
		"Thunder God",
		"Cyborg",
		"Ice Admiral",
		"Greybeard"
	}
elseif World2 then
	BossList = {
		"Diamond",
		"Jeremy",
		"Orbitus",
		"Don Swan",
		"Smoke Admiral",
		"Awakened Ice Admiral",
		"Tide Keeper",
		"Darkbeard",
		"Cursed Captain",
		"Order"
	}
elseif World3 then
	BossList = {
		"Stone",
		"Hydra Leader",
		"Kilo Admiral",
		"Captain Elephant",
		"Beautiful Pirate",
		"Cake Queen",
		"Dough King",
		"Longma",
		"Soul Reaper",
		"rip_indra True Form",
		"Tyrant of the Skies"
	}
end

if World1 then
	MaterialList = {
		"Leather + Scrap Metal",
		"Angel Wings",
		"Magma Ore",
		"Fish Tail"
	}
elseif World2 then
	MaterialList = {
		"Leather + Scrap Metal",
		"Radioactive Material",
		"Ectoplasm",
		"Mystic Droplet",
		"Magma Ore",
		"Vampire Fang"
	}
elseif World3 then
	MaterialList = {
		"Scrap Metal",
		"Demonic Wisp",
		"Conjured Cocoa",
		"Dragon Scale",
		"Gunpowder",
		"Fish Tail",
		"Mini Tusk"
	}
end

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
RenMon = {
	"Snow Lurker",
	"Arctic Warrior",
	"Hidden Key",
	"Awakened Ice Admiral"
}
CursedTables = {
	"Hell's Messenger",
	"Heaven's Guardian",
	Mob = "Mythological Pirate",
	Mob2 = "Cursed Skeleton",
	Mob3 = "Cursed Skeleton"
}
Past = {
	"Part",
	"SpawnLocation",
	"Terrain",
	"WedgePart",
	"MeshPart"
}
BartMon = {
	"Swan Pirate",
	"Jeremy"
}
CitizenTable = {
	"Forest Pirate",
	"Captain Elephant"
}
Human_v3_Mob = {
	"Fajita",
	"Jeremy",
	"Diamond"
}
AllBoats = {
	"Beast Hunter",
	"Lantern",
	"Guardian",
	"Grand Brigade",
	"Dinghy",
	"Sloop",
	"The Sentinel"
}
mastery1 = { "Cookie Crafter" }
mastery2 = { "Reborn Skeleton" }
PosMsList = {
	["Pirate Millionaire"] = CFrame.new(-712.8272705078125, 98.577049255371094, 5711.9541015625),
	["Pistol Billionaire"] = CFrame.new(-723.43316650390625, 147.42906188964844, 5931.9931640625),
	["Dragon Crew Warrior"] = CFrame.new(7021.50439453125, 55.762702941894531, -730.12908935546875),
	["Dragon Crew Archer"] = CFrame.new(6625, 378, 244),
	["Female Islander"] = CFrame.new(4692.7939453125, 797.9766845703125, 858.8480224609375),
	["Venomous Assailant"] = CFrame.new(4902, 670, 39),
	["Marine Commodore"] = CFrame.new(2401, 123, -7589),
	["Marine Rear Admiral"] = CFrame.new(3588, 229, -7085),
	["Fishman Raider"] = CFrame.new(-10941, 332, -8760),
	["Fishman Captain"] = CFrame.new(-11035, 332, -9087),
	["Forest Pirate"] = CFrame.new(-13446, 413, -7760),
	["Mythological Pirate"] = CFrame.new(-13510, 584, -6987),
	["Jungle Pirate"] = CFrame.new(-11778, 426, -10592),
	["Musketeer Pirate"] = CFrame.new(-13282, 496, -9565),
	["Reborn Skeleton"] = CFrame.new(-8764, 142, 5963),
	["Living Zombie"] = CFrame.new(-10227, 421, 6161),
	["Demonic Soul"] = CFrame.new(-9579, 6, 6194),
	["Posessed Mummy"] = CFrame.new(-9579, 6, 6194),
	["Peanut Scout"] = CFrame.new(-1993, 187, -10103),
	["Peanut President"] = CFrame.new(-2215, 159, -10474),
	["Ice Cream Chef"] = CFrame.new(-877, 118, -11032),
	["Ice Cream Commander"] = CFrame.new(-877, 118, -11032),
	["Cookie Crafter"] = CFrame.new(-2021, 38, -12028),
	["Cake Guard"] = CFrame.new(-2024, 38, -12026),
	["Baking Staff"] = CFrame.new(-1932, 38, -12848),
	["Head Baker"] = CFrame.new(-1932, 38, -12848),
	["Cocoa Warrior"] = CFrame.new(95, 73, -12309),
	["Chocolate Bar Battler"] = CFrame.new(647, 42, -12401),
	["Sweet Thief"] = CFrame.new(116, 36, -12478),
	["Candy Rebel"] = CFrame.new(47, 61, -12889),
	Ghost = CFrame.new(5251, 5, 1111)
}
Remotes = {
	RFJobsRemoteFunction = replicated.Modules.Net["RF/JobsRemoteFunction"],
	RFCraft = replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/Craft")
}
EquipWeapon = function(equipWeaponArgument1_p1)
	if not equipWeaponArgument1_p1 then
		return
	end

	if plr.Backpack:FindFirstChild(equipWeaponArgument1_p1) then
		plr.Character.Humanoid:EquipTool(plr.Backpack:FindFirstChild(equipWeaponArgument1_p1))
	end
end

do
	weaponSc = function(weaponName_p2)
		for _, child in pairs(plr.Backpack:GetChildren()) do
			if child:IsA("Tool") and child.ToolTip == weaponName_p2 then
				EquipWeapon(child.Name)
			end
		end
	end
end

Attack = {}
Attack.__index = Attack
Attack.Alive = function(targetCharacter_p3)
	if not targetCharacter_p3 then
		return false
	end

	local Humanoid = targetCharacter_p3:FindFirstChild("Humanoid")
	local HumanoidRootPart = targetCharacter_p3:FindFirstChild("HumanoidRootPart")

	return Humanoid ~= nil and Humanoid.Health > 0 and HumanoidRootPart ~= nil
end
Attack.Pos = function(targetPosition_p4, maxDistance_p5)
	return (Root.Position - targetPosition_p4.Position).Magnitude <= maxDistance_p5
end
Attack.Dist = function(targetCharacter_p6, maxDistance_p7)
	local HumanoidRootPart = targetCharacter_p6 and targetCharacter_p6:FindFirstChild("HumanoidRootPart")

	return HumanoidRootPart and (Root.Position - HumanoidRootPart.Position).Magnitude <= maxDistance_p7 or false
end
Attack.DistH = function(targetCharacter_p8, maxDistance_p9)
	local HumanoidRootPart = targetCharacter_p8 and targetCharacter_p8:FindFirstChild("HumanoidRootPart")

	return HumanoidRootPart and (Root.Position - HumanoidRootPart.Position).Magnitude > maxDistance_p9 or false
end
Attack.Kill = function(targetCharacter_p10, targetEntity_p11)
	if targetCharacter_p10 and targetEntity_p11 then
		local HumanoidRootPart = targetCharacter_p10:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		if not targetCharacter_p10:GetAttribute("Locked") then
			targetCharacter_p10:SetAttribute("Locked", HumanoidRootPart.CFrame)
		end

		PosMon = targetCharacter_p10:GetAttribute("Locked").Position
		BringEnemy()
		EquipWeapon(_G.SelectWeapon)

		local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")

		if (Tool and Tool:FindFirstChild("ToolTip") and Tool.ToolTip or "") == "Blox Fruit" then
			_tp(HumanoidRootPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, math.rad(90), 0))
		else
			_tp(HumanoidRootPart.CFrame * CFrame.new(0, 10, 0) * CFrame.Angles(0, math.rad(180), 0))
		end

		if RandomCFrame then
			task.wait(0.5)
			_tp(HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
			task.wait(0.5)
			_tp(HumanoidRootPart.CFrame * CFrame.new(25, 30, 0))
			task.wait(0.5)
			_tp(HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
			task.wait(0.5)
			_tp(HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
			task.wait(0.5)
			_tp(HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
		end
	end
end
Attack.Kill2 = function(targetCharacter_p12, targetEntity_p13)
	if targetCharacter_p12 and targetEntity_p13 then
		if not targetCharacter_p12:GetAttribute("Locked") then
			targetCharacter_p12:SetAttribute("Locked", targetCharacter_p12.HumanoidRootPart.CFrame)
		end

		PosMon = targetCharacter_p12:GetAttribute("Locked").Position
		BringEnemy()
		EquipWeapon(_G.SelectWeapon)

		local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")

		if (Tool and Tool:FindFirstChild("ToolTip") and Tool.ToolTip or "") == "Blox Fruit" then
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, math.rad(90), 0))
		else
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(0, 10, 8) * CFrame.Angles(0, math.rad(180), 0))
		end

		if RandomCFrame then
			task.wait(0.1)
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
			task.wait(0.1)
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(25, 30, 0))
			task.wait(0.1)
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
			task.wait(0.1)
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
			task.wait(0.1)
			_tp(targetCharacter_p12.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
		end
	end
end

do
	Attack.KillSea = function(targetEntity_p14, targetCharacter_p15)
		if targetEntity_p14 and targetCharacter_p15 then
			if not targetEntity_p14:GetAttribute("Locked") then
				targetEntity_p14:SetAttribute("Locked", targetEntity_p14.HumanoidRootPart.CFrame)
			end

			PosMon = targetEntity_p14:GetAttribute("Locked").Position
			BringEnemy()
			EquipWeapon(_G.SelectWeapon)

			local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")

			if (Tool and Tool:FindFirstChild("ToolTip") and Tool.ToolTip or "") == "Blox Fruit" then
				_tp(targetEntity_p14.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0) * CFrame.Angles(0, math.rad(90), 0))
			else
				notween(targetEntity_p14.HumanoidRootPart.CFrame * CFrame.new(0, 50, 8))
				task.wait(0.85)
				notween(targetEntity_p14.HumanoidRootPart.CFrame * CFrame.new(0, 400, 0))
				task.wait(1)
			end
		end
	end
end

Attack.Sword = function(targetCharacter_p16, targetEntity_p17)
	if targetCharacter_p16 then
		if targetEntity_p17 then
			if not targetCharacter_p16:GetAttribute("Locked") then
				targetCharacter_p16:SetAttribute("Locked", targetCharacter_p16.HumanoidRootPart.CFrame)
			end

			PosMon = targetCharacter_p16:GetAttribute("Locked").Position
			BringEnemy()
			weaponSc("Sword")
			_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

			if RandomCFrame then
				task.wait(0.1)
				_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
				task.wait(0.1)
				_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(25, 30, 0))
				task.wait(0.1)
				_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
				task.wait(0.1)
				_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(0, 30, 25))
				task.wait(0.1)
				_tp(targetCharacter_p16.HumanoidRootPart.CFrame * CFrame.new(-25, 30, 0))
			end
		end
	end
end
Attack.Mas = function(targetCharacter_p18, weaponName_p19)
	if targetCharacter_p18 and weaponName_p19 then
		if not targetCharacter_p18:GetAttribute("Locked") then
			targetCharacter_p18:SetAttribute("Locked", targetCharacter_p18.HumanoidRootPart.CFrame)
		end

		PosMon = targetCharacter_p18:GetAttribute("Locked").Position
		BringEnemy()

		if targetCharacter_p18.Humanoid.Health <= HealthM then
			weaponSc("Blox Fruit")
			_tp(targetCharacter_p18.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))

			local SelectedMasterySkills = _G.SelectedMasterySkills

			if type(SelectedMasterySkills) == "string" then
				SelectedMasterySkills = { SelectedMasterySkills }
			elseif type(SelectedMasterySkills) ~= "table" then
				SelectedMasterySkills = {
					"Z",
					"X",
					"C",
					"V",
					"F"
				}
			end

			for k, SelectedMasterySkill in pairs(SelectedMasterySkills) do
				if type(k) == "number" and type(SelectedMasterySkill) == "string" then
					Useskills("Blox Fruit", SelectedMasterySkill)
				elseif type(k) == "string" and SelectedMasterySkill == true then
					Useskills("Blox Fruit", k)
				end
			end
		else
			weaponSc("Melee")
			_tp(targetCharacter_p18.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
		end
	end
end
Attack.Masgun = function(targetCharacter_p20, weaponName_p21)
	if targetCharacter_p20 and weaponName_p21 then
		if not targetCharacter_p20:GetAttribute("Locked") then
			targetCharacter_p20:SetAttribute("Locked", targetCharacter_p20.HumanoidRootPart.CFrame)
		end

		PosMon = targetCharacter_p20:GetAttribute("Locked").Position
		BringEnemy()

		if targetCharacter_p20.Humanoid.Health <= HealthM then
			weaponSc("Gun")
			_tp(targetCharacter_p20.HumanoidRootPart.CFrame * CFrame.new(0, 35, 8))

			local SelectedMasterySkills = _G.SelectedMasterySkills

			if type(SelectedMasterySkills) == "string" then
				SelectedMasterySkills = { SelectedMasterySkills }
			elseif type(SelectedMasterySkills) ~= "table" then
				SelectedMasterySkills = {
					"Z",
					"X",
					"C",
					"V",
					"F"
				}
			end

			for k, SelectedMasterySkill in pairs(SelectedMasterySkills) do
				if type(k) == "number" and type(SelectedMasterySkill) == "string" then
					Useskills("Gun", SelectedMasterySkill)
				elseif type(k) == "string" and SelectedMasterySkill == true then
					Useskills("Gun", k)
				end
			end
		else
			weaponSc("Melee")
			_tp(targetCharacter_p20.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
		end
	end
end
statsSetings = function(statName_p22, statAmount_p23)
	if statName_p22 ~= "Melee" then
		if statName_p22 ~= "Defense" then
			if statName_p22 ~= "Sword" then
				if statName_p22 ~= "Gun" then
					if statName_p22 == "Devil" and plr.Data.Points.Value ~= 0 then
						replicated.Remotes.CommF_:InvokeServer("AddPoint", "Demon Fruit", statAmount_p23)
					end
				elseif plr.Data.Points.Value == 0 then
					return
				else
					replicated.Remotes.CommF_:InvokeServer("AddPoint", "Gun", statAmount_p23)
				end
			elseif plr.Data.Points.Value ~= 0 then
				replicated.Remotes.CommF_:InvokeServer("AddPoint", "Sword", statAmount_p23)
			end
		elseif plr.Data.Points.Value == 0 then
			return
		else
			replicated.Remotes.CommF_:InvokeServer("AddPoint", "Defense", statAmount_p23)
		end
	elseif plr.Data.Points.Value == 0 then
		return
	else
		replicated.Remotes.CommF_:InvokeServer("AddPoint", "Melee", statAmount_p23)
	end
end
BringEnemy = function(targetPosition_p24)
	if not _B then
		return
	end

	if not targetPosition_p24 then
		local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		local huge = math.huge

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			local Humanoid = child:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

			if Humanoid and HumanoidRootPart2 and Humanoid.Health > 0 then
				local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

				if Magnitude < huge then
					huge = Magnitude
					targetPosition_p24 = child
				end
			end
		end

		if not targetPosition_p24 then
			return
		end
	end

	local isEnabled_u34 = false

	Mobs = function(targetModel_p25)
		local Humanoid = targetModel_p25:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart = targetModel_p25:FindFirstChild("HumanoidRootPart")

		return Humanoid and HumanoidRootPart and Humanoid.Health > 0, HumanoidRootPart, Humanoid
	end
	Network = function(remoteName_p26)
		if isnetworkowner then
			return isnetworkowner(remoteName_p26)
		end

		return remoteName_p26.ReceiveAge == 0 and not remoteName_p26.Anchored and remoteName_p26.Velocity.Magnitude > 0
	end
	pcall(function()
		if sethiddenproperty then
			sethiddenproperty(plr, "SimulationRadius", math.huge)
		end

		local Position = targetPosition_p24.HumanoidRootPart.Position

		for _, child in ipairs(workspace.Enemies:GetChildren()) do
			if child ~= targetPosition_p24 then
				local mobsResult1_v40, mobsResult2_v41, mobsResult3_v42 = Mobs(child)

				if mobsResult1_v40 and child.Name == targetPosition_p24.Name then
					local Magnitude = (mobsResult2_v41.Position - Position).Magnitude

					if Magnitude <= 3000 then
						if not mobsResult2_v41:FindFirstChild("BodyVelocity") then
							local BodyVelocity = Instance.new("BodyVelocity")

							BodyVelocity.Name = "BodyVelocity"
							BodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
							BodyVelocity.Velocity = Vector3.zero
							BodyVelocity.Parent = mobsResult2_v41
						end

						if Magnitude <= 10 then
							isEnabled_u34 = true
						end

						if not isEnabled_u34 and Network(mobsResult2_v41) then
							mobsResult2_v41.CFrame = CFrame.new(Position)
						end

						mobsResult2_v41.CanCollide = false
						mobsResult3_v42.WalkSpeed = 0
						mobsResult3_v42.JumpPower = 0
					end
				end
			end
		end

		if targetPosition_p24 and targetPosition_p24:FindFirstChild("HumanoidRootPart") then
			targetPosition_p24.HumanoidRootPart.CanCollide = false
			targetPosition_p24.Humanoid.WalkSpeed = 0
			targetPosition_p24.Humanoid.JumpPower = 0
		end
	end)
end

do
	IsSkillReady = function(skillName_p27, skillKey_p28)
		local LocalPlayer = game.Players.LocalPlayer
		local Name

		if LocalPlayer.Character then
			local children_v47, children_v48, children_v49 = pairs(LocalPlayer.Character:GetChildren())
			local geniterResult_v50 = geniter(children_v47, children_v48, children_v49)

			while true do
				local packedResults_v51 = table.pack(geniterResult_v50())

				if packedResults_v51[1] then
					local localValue52_v52 = packedResults_v51[3]

					if localValue52_v52:IsA("Tool") and localValue52_v52.ToolTip == skillName_p27 then
						Name = localValue52_v52.Name

						break
					end
				else
					break
				end
			end
		end

		if not Name and LocalPlayer.Backpack then
			local children_v53, children_v54, children_v55 = pairs(LocalPlayer.Backpack:GetChildren())

			for _, v in children_v53, children_v54, children_v55 do
				if v:IsA("Tool") and v.ToolTip == skillName_p27 then
					Name = v.Name

					break
				end
			end
		end

		if Name then
			if LocalPlayer.PlayerGui:FindFirstChild("Main") then
				if LocalPlayer.PlayerGui.Main:FindFirstChild("Skills") then
					local playerGui_v58 = LocalPlayer.PlayerGui.Main.Skills:FindFirstChild(Name)

					if playerGui_v58 then
						local findFirstChildResult_v59 = playerGui_v58:FindFirstChild(skillKey_p28)

						if findFirstChildResult_v59 then
							local Lock = findFirstChildResult_v59:FindFirstChild("Lock") or findFirstChildResult_v59:FindFirstChild("Locked")

							if Lock and Lock.Visible then
								return false
							end

							local Cooldown = findFirstChildResult_v59:FindFirstChild("Cooldown")

							if Cooldown then
								if Cooldown.Visible and (Cooldown.Size.X.Scale > 0.05 or Cooldown.AbsoluteSize.X > 5) then
									return false
								end
							end

							return true
						end
					end
				end
			end
		end

		return true
	end
end

Useskills = function(targetCharacter_p29, skillName_p30)
	if targetCharacter_p29 == "Melee" then
		weaponSc("Melee")

		if not IsSkillReady(targetCharacter_p29, skillName_p30) then
			return
		end

		vim1:SendKeyEvent(true, skillName_p30, false, game)
		task.wait(0.04)
		vim1:SendKeyEvent(false, skillName_p30, false, game)
		task.wait(0.04)
	elseif targetCharacter_p29 == "Sword" then
		weaponSc("Sword")

		if not IsSkillReady(targetCharacter_p29, skillName_p30) then
			return
		end

		vim1:SendKeyEvent(true, skillName_p30, false, game)
		task.wait(0.04)
		vim1:SendKeyEvent(false, skillName_p30, false, game)
		task.wait(0.04)
	elseif targetCharacter_p29 == "Blox Fruit" then
		weaponSc("Blox Fruit")

		if not IsSkillReady(targetCharacter_p29, skillName_p30) then
			return
		end

		vim1:SendKeyEvent(true, skillName_p30, false, game)
		task.wait(0.04)
		vim1:SendKeyEvent(false, skillName_p30, false, game)
		task.wait(0.04)
	elseif targetCharacter_p29 == "Gun" then
		weaponSc("Gun")

		if not IsSkillReady(targetCharacter_p29, skillName_p30) then
			return
		end

		vim1:SendKeyEvent(true, skillName_p30, false, game)
		task.wait(0.04)
		vim1:SendKeyEvent(false, skillName_p30, false, game)
		task.wait(0.04)
	end

	if targetCharacter_p29 == "nil" and skillName_p30 == "Y" then
		vim1:SendKeyEvent(true, "Y", false, game)
		task.wait(0.04)
		vim1:SendKeyEvent(false, "Y", false, game)
		task.wait(0.04)
	end
end

do
	local getrawmetatableResult_v62 = getrawmetatable(game)
	local __namecall = getrawmetatableResult_v62.__namecall

	setreadonly(getrawmetatableResult_v62, false)
	getrawmetatableResult_v62.__namecall = newcclosure(function(...)
		local getnamecallmethodResult_v64 = getnamecallmethod()
		local dataTable_t1 = { ... }

		if tostring(getnamecallmethodResult_v64) ~= "FireServer" or tostring(dataTable_t1[1]) ~= "RemoteEvent" or tostring(dataTable_t1[2]) == "true" or tostring(dataTable_t1[2]) == "false" or (not _G.FarmMastery_G or SoulGuitar) and not _G.FarmMastery_Dev and not _G.FarmBlazeEM and not _G.Prehis_Skills and not _G.SeaBeast1 and not _G.FishBoat and not _G.PGB and not _G.Leviathan1 and not _G.Complete_Trials and (not _G.AimMethod or ABmethod ~= "Aim Player") and (not _G.AimMethod or ABmethod ~= "Nearest Aim") then
			return __namecall(...)
		end

		dataTable_t1[2] = MousePos

		return __namecall(unpack(dataTable_t1))
	end)
end

GetNearestEnemy = function(searchRadius_p31)
	local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	local localValue67_v67
	local localValue68_v68

	for _, child in ipairs(workspace.Enemies:GetChildren()) do
		if child:IsA("Model") and (typeof(searchRadius_p31) == "table" and table.find(searchRadius_p31, child.Name) or child.Name == searchRadius_p31) then
			local Humanoid = child:FindFirstChild("Humanoid")
			local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

			if Humanoid and HumanoidRootPart2 and Humanoid.Health > 0 then
				local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

				if not localValue68_v68 or Magnitude < localValue68_v68 then
					localValue67_v67 = child
					localValue68_v68 = Magnitude
				end
			end
		end
	end

	return localValue67_v67, localValue68_v68
end
GetConnectionEnemies = function(enemyName_p32)
	local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

	search = function(targetModel_p33)
		local localValue75_v75
		local localValue76_v76

		for _, child in ipairs(targetModel_p33:GetChildren()) do
			if child:IsA("Model") and (typeof(enemyName_p32) == "table" and table.find(enemyName_p32, child.Name) or child.Name == enemyName_p32) then
				local Humanoid = child:FindFirstChild("Humanoid")

				if Humanoid and Humanoid.Health > 0 then
					local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")
					local Magnitude = HumanoidRootPart and HumanoidRootPart2 and (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude or math.huge

					if not localValue75_v75 or Magnitude < localValue76_v76 then
						localValue75_v75 = child
						localValue76_v76 = Magnitude
					end
				end
			end
		end

		return localValue75_v75
	end

	local enemiesFolder_v82 = search(workspace.Enemies) or search(replicated)

	return enemiesFolder_v82
end
LowCpu = function()
	local Terrain = game.Workspace.Terrain

	Terrain.WaterWaveSize = 0
	Terrain.WaterWaveSpeed = 0
	Terrain.WaterReflectance = 0
	Terrain.WaterTransparency = 0
	game.Lighting.GlobalShadows = false
	game.Lighting.FogEnd = 9e9
	game.Lighting.Brightness = 0
	settings().Rendering.QualityLevel = "Level01"

	for _, descendant in pairs(game:GetDescendants()) do
		if not descendant:IsA("Part") and not descendant:IsA("Union") then
			if not descendant:IsA("CornerWedgePart") and not descendant:IsA("TrussPart") then
				if not descendant:IsA("Decal") then
					if not descendant:IsA("Texture") then
						if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
							descendant.Lifetime = NumberRange.new(0)
						elseif descendant:IsA("Explosion") then
							descendant.BlastPressure = 1
							descendant.BlastRadius = 1
						else
							if not descendant:IsA("Fire") then
								if not descendant:IsA("SpotLight") and not descendant:IsA("Smoke") and not descendant:IsA("Sparkles") then
									if not descendant:IsA("MeshPart") then
										continue
									end

									descendant.Material = "Plastic"
									descendant.Reflectance = 0
									descendant.TextureID = 10385902758728956

									continue
								end
							end

							descendant.Enabled = false
						end

						continue
					end
				end

				descendant.Transparency = 1

				continue
			end
		end

		descendant.Material = "Plastic"
		descendant.Reflectance = 0
	end

	for _, child in pairs(game.Lighting:GetChildren()) do
		if child:IsA("BlurEffect") or child:IsA("SunRaysEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("BloomEffect") or child:IsA("DepthOfFieldEffect") then
			child.Enabled = false
		end
	end
end
CheckF = function()
	if GetBP("Dragon-Dragon") or GetBP("Gas-Gas") or GetBP("Yeti-Yeti") or GetBP("Kitsune-Kitsune") or GetBP("T-Rex-T-Rex") then
		return true
	end
end
CheckBoat = function()
	for _, child in pairs(workspace.Boats:GetChildren()) do
		if tostring(child.Owner.Value) == tostring(plr.Name) then
			return child
		end
	end

	return false
end
CheckEnemiesBoat = function()
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if child.Name == "FishBoat" and child:FindFirstChild("Health").Value > 0 then
			return true
		end
	end

	return false
end
CheckPirateGrandBrigade = function()
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if child.Name ~= "PirateGrandBrigade" and child.Name ~= "PirateBrigade" then
			continue
		end

		if child:FindFirstChild("Health").Value > 0 then
			return true
		end
	end

	return false
end
CheckShark = function()
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if child.Name == "Shark" and Attack.Alive(child) then
			return true
		end
	end

	return false
end

do
	CheckTerrorShark = function()
		for _, child in pairs(workspace.Enemies:GetChildren()) do
			if child.Name == "Terrorshark" and Attack.Alive(child) then
				return true
			end
		end

		return false
	end
end

CheckPiranha = function()
	local children_v98, children_v99, children_v100 = pairs(workspace.Enemies:GetChildren())
	local geniterResult_v101 = geniter(children_v98, children_v99, children_v100)
	local exitTo
	local localValue103_v103

	while true do
		local packedResults_v104 = table.pack(geniterResult_v101())

		if packedResults_v104[1] then
			localValue103_v103 = packedResults_v104[3]

			if localValue103_v103.Name == "Piranha" then
				exitTo = 1

				break
			end
		else
			break
		end
	end

	if exitTo == 1 then
		while true do
			if Attack.Alive(localValue103_v103) then
				return true
			end

			while true do
				local packedResults_v105 = table.pack(geniterResult_v101())

				if packedResults_v105[1] then
					localValue103_v103 = packedResults_v105[3]

					if localValue103_v103.Name == "Piranha" then
						break
					end
				else
					return false
				end
			end
		end
	end

	return false
end
CheckFishCrew = function()
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if (child.Name == "Fish Crew Member" or child.Name == "Haunted Crew Member") and Attack.Alive(child) then
			return true
		end
	end

	return false
end
CheckHauntedCrew = function()
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if child.Name == "Haunted Crew Member" and Attack.Alive(child) then
			return true
		end
	end

	return false
end
CheckSeaBeast = function()
	if workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
		return true
	end

	return false
end
CheckLeviathan = function()
	if workspace.SeaBeasts:FindFirstChild("Leviathan") then
		return true
	end

	return false
end
UpdStFruit = function()
	local children, children_v111 = plr.Backpack:GetChildren()

	for _, v in next, children, children_v111 do
		StoreFruit = v:FindFirstChild("EatRemote", true)

		if StoreFruit then
			replicated.Remotes.CommF_:InvokeServer("StoreFruit", StoreFruit.Parent:GetAttribute("OriginalName"), plr.Backpack:FindFirstChild(v.Name))
		end
	end
end
GetNearestFruit = function()
	local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	local localValue115_v115
	local localValue116_v116

	for _, child in pairs(workspace:GetChildren()) do
		if string.find(child.Name, "Fruit") then
			local Handle = child:FindFirstChild("Handle")

			if Handle and Handle:IsA("BasePart") then
				local Magnitude = (Handle.Position - HumanoidRootPart.Position).Magnitude

				if localValue116_v116 and not (Magnitude < localValue116_v116) then
					continue
				end

				localValue115_v115 = Handle
				localValue116_v116 = Magnitude
			end
		end
	end

	return localValue115_v115
end
collectFruits = function(fruitName_p34)
	if fruitName_p34 then
		local Character = plr.Character
		local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		for _, child in pairs(workspace:GetChildren()) do
			if string.find(child.Name, "Fruit") then
				local Handle = child:FindFirstChild("Handle")

				if Handle then
					Handle.CFrame = HumanoidRootPart.CFrame
				end
			end
		end
	end
end
Getmoon = function()
	if World1 then
		return Lighting.FantasySky.MoonTextureId
	end

	if World2 then
		return Lighting.FantasySky.MoonTextureId
	end

	if World3 then
		return Lighting.Sky.MoonTextureId
	end
end

do
	DropFruits = function()
		local children, children_v127 = plr.Backpack:GetChildren()

		for _, v in next, children, children_v127 do
			if string.find(v.Name, "Fruit") then
				EquipWeapon(v.Name)
				task.wait(0.1)

				if plr.PlayerGui.Main.Dialogue.Visible == true then
					plr.PlayerGui.Main.Dialogue.Visible = false
				end

				EquipWeapon(v.Name)
				plr.Character:FindFirstChild(v.Name).EatRemote:InvokeServer("Drop")
			end
		end

		for _, child in pairs(plr.Character:GetChildren()) do
			if string.find(child.Name, "Fruit") then
				EquipWeapon(child.Name)
				task.wait(0.1)

				if plr.PlayerGui.Main.Dialogue.Visible == true then
					plr.PlayerGui.Main.Dialogue.Visible = false
				end

				EquipWeapon(child.Name)
				plr.Character:FindFirstChild(child.Name).EatRemote:InvokeServer("Drop")
			end
		end
	end
end

GetBP = function(berryName_p35)
	return plr.Backpack:FindFirstChild(berryName_p35) or plr.Character:FindFirstChild(berryName_p35)
end

local dataTable_t2 = {
	t = 0,
	data = nil
}

GetInventoryList = function()
	if dataTable_t2.data and tick() - dataTable_t2.t < 2 then
		return dataTable_t2.data
	end

	local localValue133_v133
	local ok, result = pcall(function()
		return replicated.Remotes.CommF_:InvokeServer("getInventory")
	end)

	if ok then
		if type(result) == "table" then
			localValue133_v133 = result
		end
	end

	if not localValue133_v133 then
		local ok2, result2 = pcall(function()
			return replicated.Remotes.CommF_:InvokeServer("getInventoryWeapons")
		end)

		if ok2 and type(result2) == "table" then
			localValue133_v133 = result2
		end
	end

	local data = localValue133_v133 or {}

	dataTable_t2.t = tick()
	dataTable_t2.data = data

	return data
end
GetIn = function(itemName_p36)
	if not plr.Character:FindFirstChild(itemName_p36) then
		if not plr.Backpack:FindFirstChild(itemName_p36) then
			for _, v in pairs(GetInventoryList()) do
				if type(v) == "table" and v.Name == itemName_p36 then
					return true
				end
			end

			return false
		end
	end

	return true
end
GetM = function(materialName_p37)
	if materialName_p37 == "Bones" then
		local ok, result = pcall(function()
			return replicated.Remotes.CommF_:InvokeServer("Bones", "Check")
		end)
		local localValue143_v143 = ok and tonumber(result) or 0

		return localValue143_v143
	end

	local ok, result = pcall(function()
		local loadedModule_v146 = require(replicated.IdMap).Material[materialName_p37]

		if loadedModule_v146 then
			return require(replicated.Util.ItemReplication).Quantity.readClient(loadedModule_v146)
		end
	end)

	if ok and tonumber(result) then
		return tonumber(result)
	end

	for _, v in pairs(GetInventoryList()) do
		if type(v) ~= "table" or v.Type ~= "Material" or v.Name ~= materialName_p37 then
			continue
		end

		return v.Count
	end

	return 0
end
GetWP = function(weaponName_p38)
	local ok = not plr.Character

	if not ok then
		ok = not plr.Character:FindFirstChild(weaponName_p38)
	end

	if not ok then
		return true
	end

	if plr.Backpack then
		if plr.Backpack:FindFirstChild(weaponName_p38) then
			return true
		end
	end

	for _, v in pairs(GetInventoryList()) do
		if type(v) == "table" and v.Type == "Sword" and v.Name == weaponName_p38 then
			return true
		end
	end

	return false
end

local dataTable_t3 = {
	t = 0,
	v = nil
}

CDKProgress = function()
	if dataTable_t3.v then
		if tick() - dataTable_t3.t < 0.4 then
			return dataTable_t3.v
		end
	end

	local ok, callResult_v154 = pcall(function()
		return replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
	end)

	if ok and type(callResult_v154) == "table" then
		dataTable_t3.v = callResult_v154
		dataTable_t3.t = tick()
	end

	return dataTable_t3.v
end
getgenv().CDKDoorOpenedAt = nil
CDKEnsureDoor = function()
	if getgenv().CDKDoorOpenedAt then
		return true
	end

	if tick() - (getgenv().CDKDoorTry or 0) < 1 then
		return false
	end

	getgenv().CDKDoorTry = tick()

	local ok, result = pcall(function()
		return replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
	end)

	if ok and tostring(result) == "opened" then
		getgenv().CDKDoorOpenedAt = tick()

		return true
	end

	pcall(function()
		replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
	end)

	return false
end
getInfinity_Ability = function(getInfinityAbilityArgument1_p39, getInfinityAbilityArgument2_p40)
	if not Root then
		return
	end

	if getInfinityAbilityArgument1_p39 == "Soru" and getInfinityAbilityArgument2_p40 then
		local next_ = next
		local getgcResult1_v158, getgcResult2_v159 = getgc()

		for _, v in next_, getgcResult1_v158, getgcResult2_v159 do
			if plr.Character.Soru and typeof(v) == "function" and getfenv(v).script == plr.Character.Soru then
				local next_2 = next
				local getupvaluesResult1_v163, getupvaluesResult2_v164 = getupvalues(v)

				for _, loopIndex2_v2 in next_2, getupvaluesResult1_v163, getupvaluesResult2_v164 do
					if typeof(loopIndex2_v2) == "table" then
						repeat
							task.wait(Sec)
							loopIndex2_v2.LastUse = 0
						until plr.Character.Humanoid.Health <= 0
					end
				end
			end
		end
	elseif getInfinityAbilityArgument1_p39 == "Energy" and getInfinityAbilityArgument2_p40 then
		plr.Character.Energy.Changed:connect(function()
			if getInfinityAbilityArgument2_p40 then
				plr.Character.Energy.Value = Energy
			end
		end)
	elseif getInfinityAbilityArgument1_p39 == "Observation" and getInfinityAbilityArgument2_p40 then
		plr.VisionRadius.Value = math.huge
	end
end
Hop = function()
	pcall(function()
		for i = math.random(1, math.random(40, 75)), 100 do
			for k, v in next, replicated.__ServerBrowser:InvokeServer(i), nil do
				if tonumber(v.Count) < 12 then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, k)
				end
			end
		end
	end)
end

local Part = Instance.new("Part", workspace)

Part.Size = Vector3.new(1, 1, 1)
Part.Name = "Rip_Indra"
Part.Anchored = true
Part.CanCollide = false
Part.CanTouch = false
Part.Transparency = 1

for _, child in ipairs(workspace:GetChildren()) do
	if child.Name == Part.Name and child ~= Part then
		child:Destroy()
	end
end

local dataTable_t4 = {
	Tween = nil,
	Target = nil
}

Core.HalloweenStopTween = function()
	if dataTable_t4.Tween then
		dataTable_t4.Tween:Cancel()
	end
end
getgenv().LastTPCall = 0
task.spawn(function()
	while task.wait() do
		if Part and Part.Parent == workspace then
			if shouldTween then
				getgenv().OnFarm = true
			else
				getgenv().OnFarm = false
			end
		else
			getgenv().OnFarm = false
		end
	end
end)
task.spawn(function()
	local LocalPlayer = game.Players.LocalPlayer

	while true do
		task.wait()

		if not LocalPlayer.Character then
			continue
		end

		if LocalPlayer.Character.PrimaryPart then
			break
		end
	end

	Part.CFrame = LocalPlayer.Character.PrimaryPart.CFrame

	while task.wait() do
		pcall(function()
			if not Part or Part.Parent ~= workspace then
				return
			end

			local PrimaryPart = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart

			if getgenv().OnFarm then
				if not _G.WasOnFarm then
					_G.WasOnFarm = true
				end

				if PrimaryPart then
					if (PrimaryPart.Position - Part.Position).Magnitude <= 200 then
						PrimaryPart.CFrame = CFrame.new(Part.Position)
					else
						if dataTable_t4.Tween then
							dataTable_t4.Tween:Cancel()
						end

						dataTable_t4.Target = nil
						Part.CFrame = PrimaryPart.CFrame
					end
				end

				local Character = LocalPlayer.Character

				if Character then
					for _, child in pairs(Character:GetChildren()) do
						if child:IsA("BasePart") then
							child.CanCollide = false
						end
					end
				end
			else
				if dataTable_t4.Tween and dataTable_t4.Tween.PlaybackState == Enum.PlaybackState.Playing then
					dataTable_t4.Tween:Cancel()
				end

				dataTable_t4.Target = nil

				if PrimaryPart then
					Part.CFrame = PrimaryPart.CFrame
				end

				if _G.WasOnFarm then
					_G.WasOnFarm = false

					local Character = LocalPlayer.Character

					if Character then
						for _, child in pairs(Character:GetChildren()) do
							if child:IsA("BasePart") then
								child.CanCollide = true
							end
						end
					end
				end
			end
		end)
	end
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TweenService")
game:GetService("RunService")

local LocalPlayer = game:GetService("Players").LocalPlayer

sea1 = game.PlaceId == 2753915549 or game.PlaceId == 85211729168715
sea2 = game.PlaceId == 4442272183 or game.PlaceId == 79091703265657
sea3 = game.PlaceId == 7449423635 or game.PlaceId == 100117331123089

local dataTable_t5 = {
	["Tween Speed"] = 200,
	["Bypass Teleport"] = false,
	["Up Y"] = false,
	["Up Y When Low Health"] = false,
	["Same Y"] = false
}
local cFrame = CFrame.new(10641.0918, -1953.92981, 9825.07031, -0.652825892, -9.2805891e-08, -0.757508039, -2.73638356e-08, 1, -9.89323823e-08, 0.757508039, -4.38572947e-08, -0.652825892)
local cFrame2 = CFrame.new(-16271.126, 25.5847301, 1371.98755, 0.999396622, -5.78875188e-08, -0.0347310975, 5.52972779e-08, 1, -8.7544322e-08, 0.034731105, 8.28877091e-08, 0.999396741)

Convert_CFrame = function(convertCFrameArgument1_p41)
	if not convertCFrameArgument1_p41 then
		return
	end

	if typeof(convertCFrameArgument1_p41) == "Vector3" then
		return CFrame.new(convertCFrameArgument1_p41)
	end

	if typeof(convertCFrameArgument1_p41) == "CFrame" then
		return convertCFrameArgument1_p41
	end

	if typeof(convertCFrameArgument1_p41) == "Model" then
		return convertCFrameArgument1_p41:GetPivot()
	end

	if convertCFrameArgument1_p41.CFrame then
		return convertCFrameArgument1_p41.CFrame
	end

	return nil
end
GetDistance = function(firstPosition_p42, secondPosition_p43, maxDistance_p44)
	if firstPosition_p42 == nil then
		return 9e9
	end

	local Character = LocalPlayer.Character

	if not Character then
		return 9e9
	end

	local Humanoid = Character:FindFirstChild("Humanoid")

	if not Humanoid or Humanoid.Health <= 0 then
		return 9e9
	end

	if secondPosition_p43 == nil then
		secondPosition_p43 = Character:FindFirstChild("HumanoidRootPart")

		if not secondPosition_p43 then
			return 9e9
		end
	end

	local convertCFrameResult_v189 = Convert_CFrame(firstPosition_p42)
	local convertCFrameResult_v190 = Convert_CFrame(secondPosition_p43)

	if maxDistance_p44 then
		return (Vector3.new(convertCFrameResult_v189.X, 0, convertCFrameResult_v189.Z) - Vector3.new(convertCFrameResult_v190.X, 0, convertCFrameResult_v190.Z)).Magnitude
	end

	return (convertCFrameResult_v189.Position - convertCFrameResult_v190.Position).Magnitude
end
InArea = function(areaName_p45)
	local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")

	if not _WorldOrigin then
		return {
			Name = ""
		}
	end

	local convertCFrameResult_v192 = Convert_CFrame(areaName_p45)
	local children, children_v194 = _WorldOrigin.Locations:GetChildren()

	for _, v in next, children, children_v194 do
		if v:FindFirstChild("Mesh") and (convertCFrameResult_v192.Position - v.Position).Magnitude <= v.Mesh.Scale.X then
			return v
		end
	end

	return {
		Name = ""
	}
end
GetSpawnPoint = function(islandName_p46)
	local PlayerSpawns = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("PlayerSpawns")

	PlayerSpawns = PlayerSpawns and workspace._WorldOrigin.PlayerSpawns:FindFirstChild("Pirates")

	if not PlayerSpawns then
		return
	end

	local children, children_v199 = PlayerSpawns:GetChildren()

	for _, v in next, children, children_v199 do
		if v:FindFirstChild("Part") and (v.Part.Position - islandName_p46.Position).Magnitude <= 2500 then
			return v
		end
	end
end
CheckLegendaryItems = function()
	CheckItem = function(itemName_p47)
		local children, children_v203 = LocalPlayer.Backpack:GetChildren()

		for _, v in next, children, children_v203 do
			if v:IsA("Tool") and (v.Name == itemName_p47 or string.find(v.Name, itemName_p47)) then
				return v
			end
		end

		local children2, children_v207 = LocalPlayer.Character:GetChildren()

		for _, v in next, children2, children_v207 do
			if v:IsA("Tool") and (v.Name == itemName_p47 or string.find(v.Name, itemName_p47)) then
				return v
			end
		end
	end

	if not CheckItem("God's Chalice") then
		if not CheckItem("Fist of Darkness") and not CheckItem("Sweet Chalice") and not CheckItem("Hallow Essence") and not CheckItem("Flower1") then
			return false
		end
	end

	return true
end
WaitForHumanoid = function()
	local Character = LocalPlayer.Character

	if not Character then
		return nil
	end

	local Humanoid = Character:FindFirstChild("Humanoid")

	if Humanoid then
		return Humanoid
	end

	local currentTime_v212 = tick() + 5
	local Humanoid2

	while true do
		if not (tick() < currentTime_v212) then
			return nil
		end

		Humanoid2 = Character:FindFirstChild("Humanoid")

		if Humanoid2 then
			break
		end

		task.wait(0.1)
	end

	return Humanoid2
end
checkinventory = function(itemName_p48)
	if itemName_p48 then
		for _, v in pairs(GetInventoryList()) do
			if type(v) == "table" and v.Name == itemName_p48 then
				return true
			end
		end
	end

	return false
end
getdis = function(firstPosition_p49, secondPosition_p50)
	local CFrame_ = secondPosition_p50 or LocalPlayer.Character.HumanoidRootPart.CFrame

	return (CFrame.new(firstPosition_p49.X, CFrame_.Y, firstPosition_p49.Z).Position - CFrame.new(CFrame_.X, CFrame_.Y, CFrame_.Z).Position).Magnitude
end
CanBypassTeleport = function(targetPosition_p51)
	local Name = InArea(targetPosition_p51).Name

	if Name == "" then
		return false
	end

	if dataTable_t5["Bypass Teleport"] and not Name:find("Dimension") and not Name:find("Submerged") and Name ~= "Sealed Cavern" then
		if not Name:lower():find("under") and not CheckLegendaryItems() then
			if LocalPlayer.Data and LocalPlayer.Data.LastSpawnPoint and LocalPlayer.Data.LastSpawnPoint.Value == "SubmergedIsland" then
				return false
			end

			if GetDistance(targetPosition_p51.Position) <= 3500 then
				return false
			end

			return true
		end
	end

	return false
end
GetBypassCFrame = function(targetCFrame_p52)
	local huge = math.huge
	local localValue219_v219
	local children = workspace._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
	local HumanoidRootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	for _, v in next, children, nil do
		if v:FindFirstChild("Part") and (targetCFrame_p52.Position - HumanoidRootPart.Position).Magnitude >= 3000 and GetSpawnPoint(v.Part) ~= GetSpawnPoint(HumanoidRootPart) and (v.Part.Position - HumanoidRootPart.Position).Magnitude <= 10000 and (v.Part.Position - targetCFrame_p52.Position).Magnitude <= huge then
			huge = (v.Part.Position - targetCFrame_p52.Position).Magnitude
			localValue219_v219 = v
		end
	end

	return localValue219_v219
end
BypassTP = function(targetCFrame_p53)
	local Character = LocalPlayer.Character

	if not Character then
		return
	end

	local waitForHumanoidResult_v225 = WaitForHumanoid()

	if not waitForHumanoidResult_v225 or waitForHumanoidResult_v225.Health <= 0 then
		return
	end

	if CanBypassTeleport(targetCFrame_p53) and GetBypassCFrame(targetCFrame_p53) then
		local getBypassCFrameResult_v226 = GetBypassCFrame(targetCFrame_p53)

		if getBypassCFrameResult_v226 and getBypassCFrameResult_v226:FindFirstChild("Part") then
			Character.LastSpawnPoint.Disabled = true
			ReplicatedStorage.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", getBypassCFrameResult_v226.Name)
			ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
			Character:PivotTo(getBypassCFrameResult_v226.Part.CFrame)
			waitForHumanoidResult_v225:ChangeState(15)

			while true do
				task.wait()

				if not LocalPlayer.Character then
					continue
				end

				if WaitForHumanoid() and WaitForHumanoid().Health > 0 then
					break
				end
			end
		end
	end
end
totopofgreattree = function()
	if getdis(CFrame.new(28310.0234, 14895.1123, 109.456741)) > 1500 then
		ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741))
		task.wait(0.3)
	end

	local cFrame3 = CFrame.new(28607.5352, 14896.5449, 106.011726)

	_tp(cFrame3)

	repeat
		task.wait()
	until getdis(cFrame3) <= 5

	task.wait(0.5)

	for i = 1, 4 do
		ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "TeleportBack")
	end
end
requestentrance = function(requestentranceArgument1_p54)
	local Position = requestentranceArgument1_p54

	if typeof(requestentranceArgument1_p54) == "CFrame" then
		Position = requestentranceArgument1_p54.Position
	end

	local localValue6_t6

	if sea1 then
		localValue6_t6 = {
			Sky3 = Vector3.new(-7894, 5547, -380),
			Sky3Exit = Vector3.new(-4607, 874, -1667),
			UnderWater = Vector3.new(61163, 11, 1819),
			["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625),
			["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.7870597839355469, 3901.282958984375),
			UnderwaterExit = Vector3.new(4050, -1, -1814)
		}
	elseif sea2 then
		localValue6_t6 = {
			["Swan Mansion"] = Vector3.new(-390, 332, 673),
			["Swan Room"] = Vector3.new(2285, 15, 905),
			["Cursed Ship"] = Vector3.new(923, 126, 32852),
			["Zombie Island"] = Vector3.new(-6509, 83, -133)
		}
	else
		localValue6_t6 = {
			["Hydra Island"] = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625),
			Mansion = Vector3.new(-12462, 375, -7552),
			Castle = Vector3.new(-5036, 315, -3179),
			["Temple of Time"] = Vector3.new(28286, 14897, 103),
			["Greate Tree"] = Vector3.new(3024.1709, 2280.69434, -7325.12793)
		}

		if not checkinventory("Valkyrie Helm") then
			return
		end
	end

	local localValue231_v231
	local huge = math.huge

	for _, v in pairs(localValue6_t6) do
		local Magnitude = typeof(v) == "Vector3" and (v - Position).Magnitude or (v.Position - Position).Magnitude

		if Magnitude < huge then
			huge = Magnitude
			localValue231_v231 = v
		end
	end

	if localValue231_v231 and huge and huge < getdis(requestentranceArgument1_p54) then
		pcall(function()
			if _G.TweenCache then
				_G.TweenCache:Cancel()
			end
		end)

		local ok = typeof(localValue231_v231) ~= "Vector3" or localValue231_v231.X ~= 3024.1709 or localValue231_v231.Y ~= 2280.69434 or localValue231_v231.Z ~= -7325.12793

		if not ok then
			ok = not (ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") >= 2)
		end

		if ok then
			if huge < getdis(requestentranceArgument1_p54) then
				ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", typeof(localValue231_v231) == "Vector3" and localValue231_v231 or localValue231_v231.Position)
				task.wait(1)
			end
		else
			totopofgreattree()
			task.wait(1)
		end
	end
end
_tp = function(tpArgument1_p55)
	local cFrame3

	if typeof(tpArgument1_p55) == "Vector3" then
		cFrame3 = CFrame.new(tpArgument1_p55)
	elseif typeof(tpArgument1_p55) == "CFrame" then
		cFrame3 = tpArgument1_p55
	elseif typeof(tpArgument1_p55) == "Instance" then
		local ok, result = pcall(function()
			if tpArgument1_p55:IsA("Model") then
				return tpArgument1_p55:GetPivot()
			end

			return tpArgument1_p55.CFrame
		end)

		cFrame3 = ok and result or nil
	end

	if not cFrame3 then
		return
	end

	if not plr.Character or not plr.Character:FindFirstChild("HumanoidRootPart") then
		return
	end

	if Part then
		if Part.Parent == workspace then
			getgenv().LastTPCall = tick()
			shouldTween = true
			getgenv().OnFarm = true

			if dataTable_t4.Tween and dataTable_t4.Tween.PlaybackState == Enum.PlaybackState.Playing and dataTable_t4.Target and (dataTable_t4.Target - cFrame3.Position).Magnitude < 1 then
				return dataTable_t4.Tween
			end

			if sea3 and (getdis(cFrame3.Position, cFrame.Position) < 4000 or cFrame3.Position.Y < -1000) then
				local HumanoidRootPart = plr.Character.HumanoidRootPart

				if not (typeof(IsInSubmergedIsland) == "function" and IsInSubmergedIsland() or HumanoidRootPart.Position.Y < -1000) then
					if not (getdis(cFrame2) > 15) then
						local Net = ReplicatedStorage.Modules.Net

						pcall(function()
							Net["RF/SubmarineWorkerSpeak"]:InvokeServer("AskKilledTikiBoss")
							task.wait(0.5)
							Net["RF/SubmarineWorkerSpeak"]:InvokeServer("TravelToSubmergedIsland")
						end)
						task.wait(1)

						return
					end

					cFrame3 = cFrame2
				end
			end

			local Character = plr.Character
			local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

			if not HumanoidRootPart or not Part or Part.Parent ~= workspace then
				return
			end

			if dataTable_t4.Tween then
				dataTable_t4.Tween:Cancel()
			end

			Part.CFrame = HumanoidRootPart.CFrame

			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if Humanoid and Humanoid.Sit == true then
				Part.CFrame = CFrame.new(Part.Position.X, cFrame3.Y, Part.Position.Z)
			end

			local Magnitude = (cFrame3.Position - Part.Position).Magnitude
			local tweenInfo = TweenInfo.new(Magnitude / (Magnitude <= 15 and (getgenv().TweenSpeedNear or 180) or getgenv().TweenSpeedFar or 150), Enum.EasingStyle.Linear)
			local tween = game:GetService("TweenService"):Create(Part, tweenInfo, {
				CFrame = CFrame.new(cFrame3.Position)
			})

			dataTable_t4.Tween = tween
			dataTable_t4.Target = cFrame3.Position
			tween:Play()

			return tween
		end
	end
end
old_tp = function(oldTpArgument1_p56)
	if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		plr.Character.HumanoidRootPart.CFrame = oldTpArgument1_p56
	end
end
TeleportToTarget = function(targetCharacter_p57)
	local tpResult_v248 = _tp(targetCharacter_p57)

	if tpResult_v248 then
		tpResult_v248.Completed:Wait()
	end

	task.wait(0.1)
end
notween = function(targetCFrame_p58)
	plr.Character.HumanoidRootPart.CFrame = targetCFrame_p58
end
BTP = function(targetCFrame_p59)
	local LocalPlayer2 = game.Players.LocalPlayer
	local HumanoidRootPart = LocalPlayer2.Character.HumanoidRootPart
	local Humanoid = LocalPlayer2.Character.Humanoid
	local Main = LocalPlayer2.PlayerGui.Main
	local Position = HumanoidRootPart.Position

	repeat
		Humanoid.Health = 0
		HumanoidRootPart.CFrame = targetCFrame_p59
		Main.Quest.Visible = false

		if (HumanoidRootPart.Position - Position).Magnitude > 1 then
			Position = HumanoidRootPart.Position
			HumanoidRootPart.CFrame = targetCFrame_p59
		end

		task.wait(0.5)
	until (targetCFrame_p59.Position - HumanoidRootPart.Position).Magnitude <= 2000
end
task.spawn(function()
	while task.wait() do
		pcall(function()
			local BodyVelocity, Highlight

			if Core.Halloween and Core.Halloween.Moving or _G.Auto_StartRaid or _G.SailBoat_Hydra or _G.WardenBoss or _G.AutoFactory or _G.HighestMirage or _G.HCM or _G.PGB or _G.Leviathan1 or _G.UPGDrago or _G.Complete_Trials or _G.TpDrago_Prehis or _G.BuyDrago or _G.AutoFireFlowers or _G.DT_Uzoth or _G.AutoBerry or _G.Prefully or _G.Prehis_Find or _G.Prehis_Skills or _G.Prehis_DB or _G.Prehis_DE or _G.FarmBlazeEM or _G.Dojoo or _G.CollectPresent or _G.AutoLawKak or _G.TpLab or _G.AutoPhoenixF or _G.AutoFarmChest or _G.AutoHytHallow or _G.LongsWord or _G.BlackSpikey or _G.AutoHolyTorch or _G.TrainDrago or _G.AutoSaber or _G.FarmMastery_Dev or _G.Auto_Fruit_Mastery or _G.CitizenQuest or _G.AutoEctoplasm or _G.KeysRen or _G.Auto_Rainbow_Haki or _G.obsFarm or _G.AutoBigmom or _G.Doughv2 or _G.AuraBoss or _G.Raiding or _G.Auto_Cavender or _G.TpPly or _G.Bartilo_Quest or _G.Level or _G.FarmEliteHunt or _G.AutoZou or _G.AutoFarm_Bone or getgenv().AutoMaterial or _G.CraftVM or _G.FrozenTP or _G.TPDoor or _G.AcientOne or _G.AutoFarmNear or _G.AutoRaidCastle or _G.DarkBladev3 or _G.AutoFarmRaid or _G.Auto_Cake_Prince or _G.Addealer or _G.TPNpc == true or _G.TwinHook or _G.FindMirage or _G.FarmChestM or _G.Shark or _G.TerrorShark or _G.Piranha or _G.MobCrew or _G.SeaBeast1 or _G.FishBoat or _G.AutoPole or _G.AutoPoleV2 or _G.Auto_SuperHuman or _G.AutoDeathStep or _G.Auto_SharkMan_Karate or _G.Auto_Electric_Claw or _G.AutoDragonTalon or _G.Auto_Def_DarkCoat or _G.Auto_God_Human or _G.Auto_Tushita or _G.AutoMatSoul or _G.AutoKenVTWO or _G.AutoSerpentBow or _G.AutoFMon or _G.Auto_Soul_Guitar or _G.TPGEAR or _G.AutoSaw or _G.AutoTridentW2 or _G.AutoEvoRace or _G.AutoGetQuestBounty or _G.MarinesCoat or _G.TravelDres or _G.Defeating or _G.DummyMan or _G.Auto_Yama or _G.Auto_SwanGG or _G.SwanCoat or _G.AutoEcBoss or _G.Auto_Mink or _G.Auto_Human or _G.Auto_Skypiea or _G.Auto_Fish or _G.CDK_TS or _G.CDK_YM or _G.CDK or _G.AutoFarmGodChalice or _G.AutoFistDarkness or _G.AutoMiror or _G.Teleport or _G.AutoKilo or _G.AutoGetUsoap or _G.Praying or _G.TryLucky or _G.AutoColShad or _G.AutoUnHaki or _G.Auto_DonAcces or _G.AutoRipIngay or _G.DragoV3 or _G.DragoV1 or _G.SailBoats or NextIs or _G.FarmGodChalice or _G.IceBossRen or senth or senth2 or _G.Lvthan or _G.beasthunter or _G.DangerLV or _G.Relic123 or _G.tweenKitsune or _G.Collect_Ember or _G.AutofindKitIs or _G.snaguine or _G.TwFruits or _G.tweenKitShrine or _G.Tp_LgS or _G.Tp_MasterA or _G.tweenShrine or _G.FarmMastery_G or _G.Auto_Gun_Mastery or _G.FarmMastery_S or _G.Auto_Mastery_All_Sword or _G.FarmBoss or _G.AutoFarmAllBoss or _G.AutoFishSlap or _G.FarmTyrant or _G.FarmPhaBinh or _G.AutoSpawnCP or _G.AutoBerryH or _G.AutoChestBP or _G.FarmEliteHop or _G.AutoHop_Dough or _G.AutoDoughKing or _G.AutoAttackDoughKing or _G.StartEvent or _G.AutoMysticIsland or _G.AutoPlayerHunter or _G.SafeMode or _G.AutoKillMob or _G.AutoStartPrehistoric or _G.AutoUnHaki or _G.AutoAttackRipIndra or _G.AutoFarmIsland or _G.AutoFarmDungeon or _G.AutoFarmCandy or _G.AutoTP_Gift or _G.AutoTPGift or _G.AutoTPAndCollect or _G.MasterAutoLevel or _G.MasterAutoCandy or _G.TPFloor1 or _G.TPFloor2 or _G.TPFloor3 or _G.TPFloor4 or _G.AutoMagnetToken then
				shouldTween = true

				local HumanoidRootPart = plr.Character.HumanoidRootPart

				if not HumanoidRootPart:FindFirstChild("BodyClip") then
					BodyVelocity = Instance.new("BodyVelocity")
					BodyVelocity.Name = "BodyClip"
					BodyVelocity.Parent = plr.Character.HumanoidRootPart
					BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
					BodyVelocity.Velocity = Vector3.new(0, 0, 0)
				end

				local Character = plr.Character

				if not Character:FindFirstChild("highlight") then
					Highlight = Instance.new("Highlight")
					Highlight.Name = "highlight"
					Highlight.Enabled = true
					Highlight.FillColor = Color3.fromRGB(0, 255, 254)
					Highlight.OutlineColor = Color3.fromRGB(0, 255, 254)
					Highlight.FillTransparency = 0.5
					Highlight.OutlineTransparency = 0.2
					Highlight.Parent = plr.Character
				end

				for _, descendant in pairs(plr.Character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.CanCollide = false
					end
				end
			elseif tick() - (getgenv().LastTPCall or 0) < 0.35 then
				shouldTween = true

				if not plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
					BodyVelocity = Instance.new("BodyVelocity")
					BodyVelocity.Name = "BodyClip"
					BodyVelocity.Parent = plr.Character.HumanoidRootPart
					BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
					BodyVelocity.Velocity = Vector3.new(0, 0, 0)
				end

				if not plr.Character:FindFirstChild("highlight") then
					Highlight = Instance.new("Highlight")
					Highlight.Name = "highlight"
					Highlight.Enabled = true
					Highlight.FillColor = Color3.fromRGB(0, 255, 254)
					Highlight.OutlineColor = Color3.fromRGB(0, 255, 254)
					Highlight.FillTransparency = 0.5
					Highlight.OutlineTransparency = 0.2
					Highlight.Parent = plr.Character
				end

				for _, descendant in pairs(plr.Character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.CanCollide = false
					end
				end
			else
				shouldTween = false

				if plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
					plr.Character.HumanoidRootPart:FindFirstChild("BodyClip"):Destroy()
				end

				if plr.Character:FindFirstChild("highlight") then
					plr.Character:FindFirstChild("highlight"):Destroy()
				end
			end
		end)
	end
end)
QuestB = function()
	if not World1 then
		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "The Gorilla King" then
		bMon = "The Gorilla King"
		Qname = "JungleQuest"
		Qdata = 3
		PosQBoss = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
		PosB = CFrame.new(-1088.75977, 8.13463783, -488.559906, -0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, -0.707134247)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Bobby" then
		bMon = "Bobby"
		Qname = "BuggyQuest1"
		Qdata = 3
		PosQBoss = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
		PosB = CFrame.new(-1087.3760986328, 46.949409484863, 4040.1462402344)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "The Saw" then
		bMon = "The Saw"
		PosB = CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Yeti" then
		bMon = "Yeti"
		Qname = "SnowQuest"
		Qdata = 3
		PosQBoss = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
		PosB = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Mob Leader" then
		bMon = "Mob Leader"
		PosB = CFrame.new(-2844.7307128906, 7.4180502891541, 5356.6723632813)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Vice Admiral" then
		bMon = "Vice Admiral"
		Qname = "MarineQuest2"
		Qdata = 2
		PosQBoss = CFrame.new(-5036.2465820313, 28.677835464478, 4324.56640625)
		PosB = CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Saber Expert" then
		bMon = "Saber Expert"
		PosB = CFrame.new(-1458.89502, 29.8870335, -50.633564)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Warden" then
		bMon = "Warden"
		Qname = "ImpelQuest"
		Qdata = 1
		PosB = CFrame.new(5278.04932, 2.15167475, 944.101929, 0.220546961, -4.49946401e-06, 0.975376427, -1.95412576e-05, 1, 9.03162072e-06, -0.975376427, -2.10519756e-05, 0.220546961)
		PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Chief Warden" then
		bMon = "Chief Warden"
		Qname = "ImpelQuest"
		Qdata = 2
		PosB = CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939)
		PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Swan" then
		bMon = "Swan"
		Qname = "ImpelQuest"
		Qdata = 3
		PosB = CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812)
		PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Magma Admiral" then
		bMon = "Magma Admiral"
		Qname = "MagmaQuest"
		Qdata = 3
		PosQBoss = CFrame.new(-5314.6220703125, 12.262420654297, 8517.279296875)
		PosB = CFrame.new(-5765.8969726563, 82.92064666748, 8718.3046875)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Fishman Lord" then
		bMon = "Fishman Lord"
		Qname = "FishmanQuest"
		Qdata = 3
		PosQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
		PosB = CFrame.new(61260.15234375, 30.950881958008, 1193.4329833984)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Wysper" then
		bMon = "Wysper"
		Qname = "SkyExp1Quest"
		Qdata = 3
		PosQBoss = CFrame.new(-7861.947265625, 5545.517578125, -379.85974121094)
		PosB = CFrame.new(-7866.1333007813, 5576.4311523438, -546.74816894531)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Thunder God" then
		bMon = "Thunder God"
		Qname = "SkyExp2Quest"
		Qdata = 3
		PosQBoss = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
		PosB = CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Cyborg" then
		bMon = "Cyborg"
		Qname = "FountainQuest"
		Qdata = 3
		PosQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
		PosB = CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Ice Admiral" then
		bMon = "Ice Admiral"
		Qdata = nil
		PosQBoss = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
		PosB = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	elseif _G.FindBoss == "Greybeard" then
		bMon = "Greybeard"
		Qdata = nil
		PosQBoss = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
		PosB = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)

		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	else
		if World2 then
			if _G.FindBoss == "Diamond" then
				bMon = "Diamond"
				Qname = "Area1Quest"
				Qdata = 3
				PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
				PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
			elseif _G.FindBoss == "Jeremy" then
				bMon = "Jeremy"
				Qname = "Area2Quest"
				Qdata = 3
				PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
				PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
			elseif _G.FindBoss == "Orbitus" then
				bMon = "Orbitus"
				Qname = "MarineQuest3"
				Qdata = 3
				PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
				PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
			elseif _G.FindBoss == "Don Swan" then
				bMon = "Don Swan"
				PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
			elseif _G.FindBoss == "Smoke Admiral" then
				bMon = "Smoke Admiral"
				Qname = "IceSideQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
				PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
			elseif _G.FindBoss == "Awakened Ice Admiral" then
				bMon = "Awakened Ice Admiral"
				Qname = "FrostQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
				PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
			elseif _G.FindBoss == "Tide Keeper" then
				bMon = "Tide Keeper"
				Qname = "ForgottenQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
				PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
			elseif _G.FindBoss == "Darkbeard" then
				bMon = "Darkbeard"
				Qdata = nil
				PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
				PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
			elseif _G.FindBoss == "Cursed Captain" then
				bMon = "Cursed Captain"
				Qdata = nil
				PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
				PosB = CFrame.new(916.928589, 181.092773, 33422)
			elseif _G.FindBoss == "Order" then
				bMon = "Order"
				Qdata = nil
				PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
				PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
			end
		end

		if World3 then
			if _G.FindBoss == "Stone" then
				bMon = "Stone"
				Qname = "PiratePortQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
				PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
			elseif _G.FindBoss == "Hydra Leader" then
				bMon = "Hydra Leader"
				Qname = "VenomCrewQuest"
				Qdata = 3
				PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.18475341796875)
				PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)
			elseif _G.FindBoss == "Kilo Admiral" then
				bMon = "Kilo Admiral"
				Qname = "MarineTreeIsland"
				Qdata = 3
				PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
				PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
			elseif _G.FindBoss == "Captain Elephant" then
				bMon = "Captain Elephant"
				Qname = "DeepForestIsland"
				Qdata = 3
				PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
				PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
			elseif _G.FindBoss == "Beautiful Pirate" then
				bMon = "Beautiful Pirate"
				Qname = "DeepForestIsland2"
				Qdata = 3
				PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
				PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
			elseif _G.FindBoss == "Cake Queen" then
				bMon = "Cake Queen"
				Qname = "IceCreamIslandQuest"
				Qdata = 3
				PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
				PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
			elseif _G.FindBoss == "Longma" then
				bMon = "Longma"
				Qdata = nil
				PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
				PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
			elseif _G.FindBoss == "Soul Reaper" then
				bMon = "Soul Reaper"
				Qdata = nil
				PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
				PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
			end
		end
	end
end

do
	QuestBeta = function()
		QuestB()

		return {
			[0] = _G.FindBoss,
			bMon,
			Qdata,
			Qname,
			PosB,
			PosQBoss
		}
	end
end

do
	local Quests = require(game:GetService("ReplicatedStorage"):WaitForChild("Quests"))
	local GuideModule = require(game:GetService("ReplicatedStorage"):WaitForChild("GuideModule"))
	local dataTable_t7 = {
		"MarineQuest",
		"BartiloQuest",
		"CitizenQuest",
		"Trainees"
	}

	CheckSea = function(seaName_p60)
		if (game.PlaceId == 2753915549 or game.PlaceId == 85211729168715) and seaName_p60 == 1 then
			return true
		end

		if (game.PlaceId == 4442272183 or game.PlaceId == 79091703265657) and seaName_p60 == 2 then
			return true
		end

		if (game.PlaceId == 7449423635 or game.PlaceId == 100117331123089) and seaName_p60 == 3 then
			return true
		end

		return false
	end
	GetQuestPointFromNPC = function(npcName_p61)
		for _, child in pairs(workspace.NPCs:GetChildren()) do
			if child.Name == npcName_p61 and child:FindFirstChild("HumanoidRootPart") then
				return child.HumanoidRootPart.CFrame
			end
		end

		for _, child in pairs(replicated.NPCs:GetChildren()) do
			if child.Name == npcName_p61 and child:FindFirstChild("HumanoidRootPart") then
				return child.HumanoidRootPart.CFrame
			end
		end

		return nil
	end
	GetQuests = function()
		local Value = plr.Data.Level.Value
		local emptyTable_t8 = {}

		if Value >= 700 and CheckSea(1) then
			emptyTable_t8.Mob = "Galley Captain"
			emptyTable_t8.NameQuest = "FountainQuest"
			emptyTable_t8.ID = 2
			emptyTable_t8.LevelReq = 700
		elseif Value >= 1500 and CheckSea(2) then
			emptyTable_t8.Mob = "Water Fighter"
			emptyTable_t8.NameQuest = "ForgottenQuest"
			emptyTable_t8.ID = 2
			emptyTable_t8.LevelReq = 1450
		else
			local localValue1_n1 = 0
			local localValue2_n2 = 699

			if CheckSea(2) then
				localValue1_n1 = 700
				localValue2_n2 = 1499
			elseif CheckSea(3) then
				localValue2_n2 = math.huge
				localValue1_n1 = 1500
			end

			local localValue3_n3 = -1

			for k, Quest in pairs(Quests) do
				if not table.find(dataTable_t7, k) then
					for loopIndex2_k2, v in pairs(Quest) do
						local LevelReq = v.LevelReq

						if LevelReq <= Value and localValue3_n3 <= LevelReq and localValue1_n1 <= LevelReq and LevelReq <= localValue2_n2 and not table.find(dataTable_t7, v.Name) and v.Name ~= "Swan's Raid" then
							if v.Name ~= "Town Raid" then
								for loopIndex3_k3, loopIndex2_v2 in pairs(v.Task) do
									if loopIndex2_v2 > 1 and loopIndex3_k3 ~= "Factory Staff" and (localValue3_n3 < LevelReq or emptyTable_t8.NameQuest <= k) then
										localValue3_n3 = LevelReq
										emptyTable_t8.Mob = loopIndex3_k3
										emptyTable_t8.NameQuest = k
										emptyTable_t8.ID = loopIndex2_k2
										emptyTable_t8.LevelReq = LevelReq
									end
								end
							end
						end
					end
				end
			end
		end

		return emptyTable_t8
	end
	GetQuestPoint = function(questName_p62)
		local Data = GuideModule and GuideModule.Data

		Data = Data and GuideModule.Data.NPCList

		if not questName_p62 or type(Data) ~= "table" then
			return nil
		end

		local pairsIterator_v282, pairsState_v283, pairsInitialKey_v284 = pairs(Data)
		local geniterResult_v285 = geniter(pairsIterator_v282, pairsState_v283, pairsInitialKey_v284)
		local localValue286_v286

		while true do
			local packedResults_v287 = table.pack(geniterResult_v285())

			if packedResults_v287[1] then
				localValue286_v286 = packedResults_v287[3]

				if localValue286_v286.InternalQuestName == questName_p62 then
					break
				end
			else
				return nil
			end
		end

		while typeof(localValue286_v286.Position) ~= "Vector3" do
			while true do
				local packedResults_v288 = table.pack(geniterResult_v285())

				if packedResults_v288[1] then
					localValue286_v286 = packedResults_v288[3]

					if localValue286_v286.InternalQuestName == questName_p62 then
						break
					end
				else
					return nil
				end
			end
		end

		return CFrame.new(localValue286_v286.Position)
	end
end

do
	MaterialMon = function()
		local LocalPlayer2 = game.Players.LocalPlayer
		local HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		shouldRequestEntrance = function(targetCFrame_p63, entrancePosition_p64)
			if entrancePosition_p64 <= (HumanoidRootPart.Position - targetCFrame_p63).Magnitude then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance", targetCFrame_p63)
			end
		end

		if World1 then
			if SelectMaterial == "Angel Wings" then
				MMon = {
					"Shanda",
					"Royal Squad",
					"Royal Soldier",
					"Wysper",
					"Thunder God"
				}
				MPos = CFrame.new(-4698, 845, -1912)
				SP = "Default"
				shouldRequestEntrance(Vector3.new(-4607.82275, 872.54248, -1667.55688), 10000)
			elseif SelectMaterial == "Leather + Scrap Metal" then
				MMon = {
					"Brute",
					"Pirate"
				}
				MPos = CFrame.new(-1145, 15, 4350)
				SP = "Default"
			elseif SelectMaterial == "Magma Ore" then
				MMon = {
					"Military Soldier",
					"Military Spy",
					"Magma Admiral"
				}
				MPos = CFrame.new(-5815, 84, 8820)
				SP = "Default"
			elseif SelectMaterial == "Fish Tail" then
				MMon = {
					"Fishman Warrior",
					"Fishman Commando",
					"Fishman Lord"
				}
				MPos = CFrame.new(61123, 19, 1569)
				SP = "Default"
				shouldRequestEntrance(Vector3.new(61163.8515625, 5.3423423767089844, 1819.7841796875), 17000)
			end
		elseif World2 then
			if SelectMaterial == "Leather + Scrap Metal" then
				MMon = { "Marine Captain" }
				MPos = CFrame.new(-2010.5059814453125, 73.00115966796875, -3326.620849609375)
				SP = "Default"
			elseif SelectMaterial == "Magma Ore" then
				MMon = {
					"Magma Ninja",
					"Lava Pirate"
				}
				MPos = CFrame.new(-5428, 78, -5959)
				SP = "Default"
			elseif SelectMaterial == "Ectoplasm" then
				MMon = {
					"Ship Deckhand",
					"Ship Engineer",
					"Ship Steward",
					"Ship Officer"
				}
				MPos = CFrame.new(911.35827636719, 125.95812988281, 33159.5390625)
				SP = "Default"
				shouldRequestEntrance(Vector3.new(61163.8515625, 5.3423423767089844, 1819.7841796875), 18000)
			elseif SelectMaterial == "Mystic Droplet" then
				MMon = { "Water Fighter" }
				MPos = CFrame.new(-3385, 239, -10542)
				SP = "Default"
			elseif SelectMaterial == "Radioactive Material" then
				MMon = { "Factory Staff" }
				MPos = CFrame.new(295, 73, -56)
				SP = "Default"
			elseif SelectMaterial == "Vampire Fang" then
				MMon = { "Vampire" }
				MPos = CFrame.new(-6033, 7, -1317)
				SP = "Default"
			end
		elseif World3 then
			if SelectMaterial == "Scrap Metal" then
				MMon = {
					"Jungle Pirate",
					"Forest Pirate"
				}
				MPos = CFrame.new(-11975.78515625, 331.77340698242188, -10620.0302734375)
				SP = "Default"
			elseif SelectMaterial == "Fish Tail" then
				MMon = {
					"Fishman Raider",
					"Fishman Captain"
				}
				MPos = CFrame.new(-10993, 332, -8940)
				SP = "Default"
			elseif SelectMaterial == "Conjured Cocoa" then
				MMon = {
					"Chocolate Bar Battler",
					"Cocoa Warrior"
				}
				MPos = CFrame.new(620.63446044921875, 78.936447143554688, -12581.369140625)
				SP = "Default"
			elseif SelectMaterial == "Dragon Scale" then
				MMon = {
					"Dragon Crew Archer",
					"Dragon Crew Warrior"
				}
				MPos = CFrame.new(6594, 383, 139)
				SP = "Default"
			elseif SelectMaterial == "Gunpowder" then
				MMon = { "Pistol Billionaire" }
				MPos = CFrame.new(-84.855690002441406, 85.620613098144531, 6132.0087890625)
				SP = "Default"
			elseif SelectMaterial == "Mini Tusk" then
				MMon = { "Mythological Pirate" }
				MPos = CFrame.new(-13545, 470, -6917)
				SP = "Default"
			elseif SelectMaterial == "Demonic Wisp" then
				MMon = { "Demonic Soul" }
				MPos = CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)
				SP = "Default"
			end
		end
	end
end

do
	QuestNeta = function()
		local getQuestsResult_v291 = GetQuests()

		return {
			getQuestsResult_v291.Mob,
			getQuestsResult_v291.ID,
			getQuestsResult_v291.NameQuest,
			getQuestsResult_v291.LevelReq,
			getQuestsResult_v291.Mob,
			(GetQuestPoint(getQuestsResult_v291.NameQuest))
		}
	end
end

alreadyTeleported = false
teleporting = false

do
	local ok, result = pcall(function()
		return require(game:GetService("ReplicatedStorage"):WaitForChild("GuideModule", 10):WaitForChild("GuideData", 10))
	end)

	if not ok or type(result) ~= "table" then
		result = nil
	end

	ActiveQuestData = function()
		local Data = result and result.Data
		local QuestData = type(Data) == "table" and Data.QuestData

		if type(QuestData) == "table" and type(QuestData.Info) == "table" then
			return QuestData
		end

		return nil
	end
	QuestDataActive = function()
		if result then
			return ActiveQuestData() ~= nil
		end

		return nil
	end
	QuestSignature = function()
		local activeQuestDataResult_v296 = ActiveQuestData()

		if not activeQuestDataResult_v296 then
			return ""
		end

		local emptyTable_t9 = {}
		local tostringResult_v298 = tostring(activeQuestDataResult_v296.InternalQuestName or "")
		local Name = activeQuestDataResult_v296.Info.Name or ""

		do
			local values = table.pack(tostringResult_v298, tostring(Name))

			table.move(values, 1, values.n, 1, emptyTable_t9)
		end

		if type(activeQuestDataResult_v296.Info.Task) == "table" then
			for k, v in pairs(activeQuestDataResult_v296.Info.Task) do
				emptyTable_t9[#emptyTable_t9 + 1] = tostring(k)
				emptyTable_t9[#emptyTable_t9 + 1] = tostring(type(v) == "table" and v.Amount or v)
			end
		end

		return table.concat(emptyTable_t9, "\0")
	end
	QuestHas = function(questName_p65)
		if not questName_p65 or questName_p65 == "" then
			return false
		end

		local lowerResult_v303 = string.lower(tostring(questName_p65))

		if string.find(string.lower(QuestSignature()), lowerResult_v303, 1, true) then
			return true
		end

		return string.find(string.lower(QuestUIText()), lowerResult_v303, 1, true) ~= nil
	end
	QuestWindow = function(questName_p66)
		local localValue304_v304 = questName_p66
		local LocalPlayer2 = localValue304_v304 or game.Players.LocalPlayer
		local QuestWindow_

		pcall(function()
			QuestWindow_ = LocalPlayer2.PlayerGui.HUDRoot.Root.HUD.CoreSafeArea:FindFirstChild("QuestWindow")
		end)

		if not QuestWindow_ or not QuestWindow_.Visible then
			return false, ""
		end

		local Title_1 = QuestWindow_:FindFirstChild("Title_1")
		local isEnabled_v308 = true
		local localValue309_v309 = Title_1 and tostring(Title_1.Text) or ""

		return isEnabled_v308, localValue309_v309
	end
	_G.CheckQuestVisible = function(questName_p67)
		local localValue310_v310 = questName_p67
		local LocalPlayer2 = localValue310_v310 or game.Players.LocalPlayer
		local Main = LocalPlayer2.PlayerGui:FindFirstChild("Main")

		Main = Main and LocalPlayer2.PlayerGui.Main:FindFirstChild("Quest")

		local TrackedQuestFrame = LocalPlayer2.PlayerGui:FindFirstChild("TrackedQuestFrame")
		local questDataActiveResult_v314 = QuestDataActive()

		if questDataActiveResult_v314 ~= nil then
			local localValue315_v315 = questDataActiveResult_v314
			local localValue316_v316 = questDataActiveResult_v314 and QuestSignature() or ""

			return localValue315_v315, localValue316_v316
		end

		local questWindowResult1_v317, questWindowResult2_v318 = QuestWindow(LocalPlayer2)

		if questWindowResult1_v317 then
			return true, questWindowResult2_v318
		end

		if Main and Main.Visible then
			local value_s1 = ""

			pcall(function()
				value_s1 = Main.Container.QuestTitle.Title.Text
			end)

			return true, value_s1
		end

		if not TrackedQuestFrame or not TrackedQuestFrame.Enabled then
			return false, ""
		end

		local value_s2 = ""

		local function localFunction321_v321()
			value_s2 = TrackedQuestFrame.Frame.header.textLabel.Text
		end

		pcall(localFunction321_v321)

		if value_s2 == "" then
			pcall(function()
				value_s2 = TrackedQuestFrame.Frame.header.textLabel.textLabel.Text
			end)
		end

		return true, value_s2
	end
	IsInSubmergedIsland = function()
		if not plr.Character then
			return false
		end

		local HumanoidRootPart = plr.Character:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart then
			return HumanoidRootPart.Position.Y < -1000
		end

		return false
	end
	GuiNode = function(...)
		local Main = game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main")

		if not Main then
			return nil
		end

		local main_v324 = Main

		for _, v in ipairs({ ... }) do
			if not main_v324 then
				return nil
			end

			main_v324 = main_v324:FindFirstChild(v)
		end

		return main_v324
	end
	GuiShown = function(...)
		if select("#", ...) == 1 and select(1, ...) == "Quest" then
			local questDataActiveResult_v327 = QuestDataActive()

			if questDataActiveResult_v327 ~= nil then
				return questDataActiveResult_v327
			end

			if QuestWindow() then
				return true
			end

			local TrackedQuestFrame = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")

			if TrackedQuestFrame then
				local Frame = TrackedQuestFrame:FindFirstChild("Frame")

				if Frame then
					return TrackedQuestFrame.Enabled and Frame.Visible
				end
			end
		end

		local guiNodeResult_v330 = GuiNode(...)

		return guiNodeResult_v330 ~= nil and guiNodeResult_v330.Visible == true
	end
	QuestText = function()
		if result then
			return QuestSignature()
		end

		return QuestUIText()
	end
end

QuestUIText = function()
	local questWindowResult1_v331, questWindowResult2_v332 = QuestWindow()

	if questWindowResult1_v331 then
		return questWindowResult2_v332
	end

	local TrackedQuestFrame = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")

	if TrackedQuestFrame then
		local Frame = TrackedQuestFrame:FindFirstChild("Frame")

		if Frame and Frame.Visible then
			local header = Frame:FindFirstChild("header")
			local textLabel = header and header:FindFirstChild("textLabel")

			if textLabel and textLabel:IsA("TextLabel") then
				return tostring(textLabel.Text)
			end
		end
	end

	local Quest = GuiNode("Quest", "Container", "QuestTitle", "Title")

	if Quest then
		return tostring(Quest.Text)
	end

	return ""
end
CheckHasQuest = function(checkHasQuestArgument1_p68)
	if not checkHasQuestArgument1_p68 then
		return false
	end

	if not GuiShown("Quest") then
		return false
	end

	local activeQuestDataResult_v338 = ActiveQuestData()

	if activeQuestDataResult_v338 then
		local lowerResult_v339 = string.lower(checkHasQuestArgument1_p68)
		local pairs_ = pairs
		local Task = type(activeQuestDataResult_v338.Info.Task) == "table" and activeQuestDataResult_v338.Info.Task or {}

		for k in pairs_(Task) do
			if string.lower(tostring(k)) == lowerResult_v339 then
				return true
			end
		end

		return string.lower(tostring(activeQuestDataResult_v338.Info.Name or "")) == lowerResult_v339
	end

	local lowerResult_v343 = string.lower(QuestUIText())

	if lowerResult_v343 == "" then
		return false
	end

	local lowerResult_v344 = string.lower(checkHasQuestArgument1_p68)
	local localValue4_n4 = 1

	while true do
		local findResult1_v346, findResult2_v347 = string.find(lowerResult_v343, lowerResult_v344, localValue4_n4, true)

		if not findResult1_v346 then
			return false
		end

		if string.find(string.sub(lowerResult_v343, 1, findResult1_v346 - 1), "%d%s*$") then
			break
		end

		localValue4_n4 = findResult2_v347 + 1
	end

	return true
end
MatchesMobName = function(firstMobName_p69, secondMobName_p70)
	return string.find(firstMobName_p69, secondMobName_p70, 1, true) == 1
end

do
	IsFarmableMob = function(mobModel_p71)
		return mobModel_p71:GetAttribute("EscapeKey") == nil and Attack.Alive(mobModel_p71)
	end
end

BFAcceptQuest = function(questName_p72, mobName_p73, questLevel_p74)
	if CheckHasQuest(questLevel_p74) then
		return true
	end

	local CommF_ = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") and game:GetService("ReplicatedStorage").Remotes:FindFirstChild("CommF_")

	if not CommF_ then
		return false
	end

	local ok = pcall(function()
		return CommF_:InvokeServer("StartQuest", questName_p72, mobName_p73)
	end)

	if not ok then
		return false
	end

	local currentTime_v351 = os.clock() + 3

	repeat
		if CheckHasQuest(questLevel_p74) then
			return true
		end

		task.wait(0.25)
	until currentTime_v351 <= os.clock()

	return CheckHasQuest(questLevel_p74)
end
task.spawn(function()
	while task.wait(0.5) do
		pcall(function()
			local ChooseWP = _G.ChooseWP or "Melee"
			local Name

			if plr.Character then
				local children_v354, children_v355, children_v356 = pairs(plr.Character:GetChildren())
				local geniterResult_v357 = geniter(children_v354, children_v355, children_v356)

				while true do
					local packedResults_v358 = table.pack(geniterResult_v357())

					if packedResults_v358[1] then
						local localValue359_v359 = packedResults_v358[3]

						if localValue359_v359:IsA("Tool") and localValue359_v359.ToolTip == ChooseWP then
							Name = localValue359_v359.Name

							break
						end
					else
						break
					end
				end
			end

			if not Name and plr.Backpack then
				local children_v360, children_v361, children_v362 = pairs(plr.Backpack:GetChildren())

				for _, v in children_v360, children_v361, children_v362 do
					if v:IsA("Tool") and v.ToolTip == ChooseWP then
						Name = v.Name

						break
					end
				end
			end

			if Name then
				_G.SelectWeapon = Name
			end
		end)
	end
end)

do
	task.spawn(function()
		while task.wait() do
			pcall(function()
				if _G.AutoFarmNear then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if (child:FindFirstChild("Humanoid") or child:FindFirstChild("HumanoidRootPart")) and child.Humanoid.Health > 0 then
							while true do
								task.wait()
								Attack.Kill(child, _G.AutoFarmNear)

								if _G.AutoFarmNear then
									if not child.Parent or child.Humanoid.Health <= 0 then
										break
									end
								else
									break
								end
							end
						end
					end
				end
			end)
		end
	end)
end

task.spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.AutoFactory then
				local Core_ = GetConnectionEnemies("Core")

				if Core_ then
					while true do
						task.wait()
						EquipWeapon(_G.SelectWeapon)
						_tp(CFrame.new(448.46756, 199.356781, -441.389252))

						if Core_.Humanoid.Health <= 0 then
							break
						elseif _G.AutoFactory == false then
							break
						end
					end
				else
					_tp(CFrame.new(448.46756, 199.356781, -441.389252))
				end
			end
		end)
	end
end)
task.spawn(function()
	local cFrame3 = CFrame.new(-5496.17432, 313.768921, -2841.53027, 0.924894512, 7.37058015e-09, 0.380223751, 3.5881019e-08, 1, -1.06665446e-07, -0.380223751, 1.12297109e-07, 0.924894512)
	local vector3 = Vector3.new(-5539.3115234375, 313.800537109375, -2972.372314453125)

	while task.wait(Sec) do
		if _G.AutoRaidCastle then
			local exitTo

			repeat
				pcall(function()
					local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return
					end

					if (vector3 - HumanoidRootPart.Position).Magnitude <= 500 then
						local localValue372_v372
						local localValue373_v373

						for _, child in pairs(workspace.Enemies:GetChildren()) do
							local Humanoid = child:FindFirstChild("Humanoid")
							local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

							if Humanoid and HumanoidRootPart2 and Humanoid.Health > 0 and (HumanoidRootPart2.Position - vector3).Magnitude <= 700 then
								local Magnitude = (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude

								if not localValue373_v373 or Magnitude < localValue373_v373 then
									localValue372_v372 = child
									localValue373_v373 = Magnitude
								end
							end
						end

						if localValue372_v372 then
							local currentTime_v379 = tick() + 30

							while true do
								task.wait()
								Attack.Kill(localValue372_v372, _G.AutoRaidCastle)

								if _G.AutoRaidCastle then
									if not localValue372_v372.Parent or localValue372_v372.Humanoid.Health <= 0 or currentTime_v379 < tick() then
										break
									end
								else
									break
								end
							end
						else
							_tp(cFrame3)
						end
					else
						_tp(cFrame3)
					end
				end)
				exitTo = nil

				while task.wait(Sec) do
					if _G.AutoRaidCastle then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.AutoEctoplasm then
				local getConnectionEnemiesResult_v380 = GetConnectionEnemies({
					"Ship Deckhand",
					"Ship Engineer",
					"Ship Steward",
					"Ship Officer",
					"Arctic Warrior"
				})

				if Attack.Alive(getConnectionEnemiesResult_v380) then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v380, _G.AutoEctoplasm)

						if _G.AutoEctoplasm then
							if not getConnectionEnemiesResult_v380.Parent or getConnectionEnemiesResult_v380.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
				end
			end
		end)
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		if _G.AutoFarmChest then
			pcall(function()
				local CollectionService = game:GetService("CollectionService")
				local LocalPlayer2 = game:GetService("Players").LocalPlayer
				local Character = LocalPlayer2.Character or LocalPlayer2.CharacterAdded:Wait()

				if not Character then
					return
				end

				local Position = Character:GetPivot().Position
				local tagged = CollectionService:GetTagged("_ChestTagged")
				local huge = math.huge
				local localValue387_v387

				for i = 1, #tagged do
					local localValue389_v389 = tagged[i]
					local Magnitude = (localValue389_v389:GetPivot().Position - Position).Magnitude

					if (not SelectedIsland or localValue389_v389:IsDescendantOf(SelectedIsland)) and not localValue389_v389:GetAttribute("IsDisabled") and Magnitude < huge then
						huge = Magnitude
						localValue387_v387 = localValue389_v389
					end
				end

				if localValue387_v387 then
					_tp(localValue387_v387:GetPivot())
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(0.2) do
		if _G.StopWhenChalice and (_G.AutoFarmChest or _G.AutoChestBP) then
			pcall(function()
				if GetBP("God's Chalice") then
					_G.AutoFarmChest = false
					_G.AutoChestBP = false

					return
				elseif GetBP("Sweet Chalice") or GetBP("Fist of Darkness") then
					_G.AutoFarmChest = false
					_G.AutoChestBP = false
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		if _G.AutoBerry then
			local exitTo

			repeat
				local CollectionService = game:GetService("CollectionService")
				local LocalPlayer2 = game:GetService("Players").LocalPlayer
				local tagged = CollectionService:GetTagged("BerryBush")

				for i = 1, #tagged do
					local localValue396_v396 = tagged[i]

					for _, v in pairs(localValue396_v396:GetAttributes()) do
						if not BerryArray or table.find(BerryArray, v) then
							_tp(localValue396_v396.Parent:GetPivot())

							for loopIndex2_i2 = 1, #tagged do
								for _, child in pairs(tagged[loopIndex2_i2]:GetChildren()) do
									if not BerryArray or table.find(BerryArray, child) then
										_tp(child.WorldPivot)
										fireproximityprompt(child.ProximityPrompt, math.huge)
									end
								end
							end
						end
					end
				end

				exitTo = nil

				while task.wait(Sec) do
					if _G.AutoBerry then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)

do
	task.spawn(function()
		local _
		local state = 1
		local LocalPlayer2, tagged, localValue5_n5, localValue414_v414, localValue415_v415, localValue416_v416, localValue417_v417, localValue6_n6, localValue419_v419, localValue420_v420, forIter, forState, forControl, localValue424_v424, r_2_, localValue426_v426, a_2_, localValue7_n7, localValue429_v429, localValue430_v430, TeleportService_, localValue10_t10, localValue433_v433, localValue434_v434, localValue435_v435, forIter2, forState2, forControl2, localValue439_v439

		while true do
			if state == 1 then
				state = 2
			elseif state == 2 then
				if task.wait(Sec) then
					state = 4
				else
					state = 3
				end
			else
				if state == 3 then
					return
				end

				if state == 4 then
					if _G.AutoBerryH then
						state = 5
					else
						state = 2
					end
				elseif state == 5 then
					local CollectionService = game:GetService("CollectionService")

					LocalPlayer2 = game:GetService("Players").LocalPlayer
					tagged = CollectionService:GetTagged("BerryBush")

					if #tagged == 0 then
						state = 40
					else
						state = 6
					end
				elseif state == 6 then
					localValue5_n5 = 1
					localValue414_v414 = #tagged
					state = 8
				elseif state == 7 then
					if localValue5_n5 >= localValue414_v414 then
						state = 33
					else
						state = 50
					end
				elseif state == 8 then
					if localValue5_n5 <= localValue414_v414 then
						state = 9
					else
						state = 50
					end
				elseif state == 9 then
					localValue415_v415 = localValue5_n5
					state = 10
				elseif state == 10 then
					localValue416_v416 = tagged[localValue415_v415]

					local pairsIterator_v441, pairsState_v442, pairsInitialKey_v443 = pairs(localValue416_v416:GetAttributes())

					localValue417_v417 = geniter(pairsIterator_v441, pairsState_v442, pairsInitialKey_v443)
					state = 11
				elseif state == 11 then
					local packedResults_v444 = table.pack(localValue417_v417())

					if packedResults_v444[1] then
						state = 12
					else
						state = 31
					end
				elseif state == 12 then
					if BerryArray and not table.find(BerryArray, t311_104_1[3]) then
						state = 11
					else
						state = 13
					end
				elseif state == 13 then
					_tp(localValue416_v416.Parent:GetPivot())
					localValue6_n6 = 1
					localValue419_v419 = #tagged
					state = 15
				elseif state == 14 then
					if localValue6_n6 >= localValue419_v419 then
						state = 22
					else
						state = 29
					end
				elseif state == 15 then
					if localValue6_n6 <= localValue419_v419 then
						state = 16
					else
						state = 29
					end
				elseif state == 16 then
					localValue420_v420 = localValue6_n6
					state = 17
				elseif state == 17 then
					state = 18
				elseif state == 18 then
					forIter, forState, forControl = pairs(tagged[localValue420_v420]:GetChildren())

					if type(forIter) == 'table' then
						local forMeta = getmetatable(forIter)

						if type(forMeta) == 'table' and forMeta['__iter'] then
							forIter, forState, forControl = (forMeta['__iter'](forIter))
						else
							forIter, forState, forControl = next, forIter, nil
						end
					end

					state = 19
				elseif state == 19 then
					local localValue446_v446

					localValue446_v446, localValue424_v424 = (forIter(forState, forControl))

					if localValue446_v446 == nil then
						state = 20
					else
						forControl = localValue446_v446
						state = 27
					end
				elseif state == 20 then
					localValue426_v426 += r_2_

					if r_2_ <= 0 then
						state = 21
					else
						state = 23
					end
				elseif state == 21 then
					if localValue426_v426 >= a_2_ then
						state = 22
					else
						state = 24
					end
				elseif state == 22 then
					localValue420_v420 = localValue6_n6
					state = 17
				elseif state == 23 then
					if localValue426_v426 <= a_2_ then
						state = 16
					else
						state = 24
					end
				elseif state == 24 then
					localValue426_v426 = localValue417_v417
					a_2_ = a_2
					r_2_ = r_2
					state = 25
				elseif state == 25 then
					local packedResults_v447 = table.pack(localValue417_v417())

					if packedResults_v447[1] then
						state = 26
					else
						state = 31
					end
				elseif state == 26 then
					if BerryArray and not table.find(BerryArray, t311_327_1[3]) then
						state = 25
					else
						state = 13
					end
				elseif state == 27 then
					if BerryArray and not table.find(BerryArray, localValue424_v424.Name) then
						state = 19
					else
						state = 28
					end
				elseif state == 28 then
					_tp(localValue424_v424.WorldPivot)
					fireproximityprompt(localValue424_v424.ProximityPrompt, math.huge)
					state = 19
				elseif state == 29 then
					localValue426_v426 = localValue417_v417
					a_2_ = a_2
					r_2_ = r_2
					state = 30
				elseif state == 30 then
					local packedResults_v448 = table.pack(localValue417_v417())

					if packedResults_v448[1] then
						state = 49
					else
						state = 31
					end
				elseif state == 31 then
					localValue429_v429 += localValue7_n7

					if localValue7_n7 <= 0 then
						state = 32
					else
						state = 34
					end
				elseif state == 32 then
					if localValue429_v429 >= localValue430_v430 then
						state = 33
					else
						state = 35
					end
				elseif state == 33 then
					localValue415_v415 = localValue5_n5
					state = 10
				elseif state == 34 then
					if localValue429_v429 <= localValue430_v430 then
						state = 9
					else
						state = 35
					end
				elseif state == 35 then
					state = 36
				elseif state == 36 then
					if task.wait(Sec) then
						state = 38
					else
						state = 37
					end
				else
					if state == 37 then
						return
					end

					if state == 38 then
						if _G.AutoBerryH then
							state = 39
						else
							state = 36
						end
					elseif state == 39 then
						local CollectionService = game:GetService("CollectionService")

						LocalPlayer2 = game:GetService("Players").LocalPlayer
						tagged = CollectionService:GetTagged("BerryBush")

						if #tagged == 0 then
							state = 40
						else
							state = 48
						end
					elseif state == 40 then
						TeleportService_ = game:GetService("TeleportService")
						localValue10_t10 = {}

						local ok = pcall(function()
							localValue10_t10 = game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
						end)

						if ok and localValue10_t10.data then
							state = 41
						else
							state = 47
						end
					elseif state == 41 then
						localValue433_v433, localValue434_v434, localValue435_v435 = pairs(localValue10_t10.data)
						state = 42
					elseif state == 42 then
						forIter2, forState2, forControl2 = localValue433_v433, localValue434_v434, localValue435_v435

						if type(forIter2) == 'table' then
							local forMeta2 = getmetatable(forIter2)

							if type(forMeta2) == 'table' and forMeta2['__iter'] then
								forIter2, forState2, forControl2 = (forMeta2['__iter'](forIter2))
							else
								forIter2, forState2, forControl2 = next, forIter2, nil
							end
						end

						state = 43
					elseif state == 43 then
						local localValue453_v453

						localValue453_v453, localValue439_v439 = (forIter2(forState2, forControl2))

						if localValue453_v453 == nil then
							state = 46
						else
							forControl2 = localValue453_v453
							state = 44
						end
					elseif state == 44 then
						if not (localValue439_v439.playing < localValue439_v439.maxPlayers) or localValue439_v439.id == game.JobId then
							state = 43
						else
							state = 45
						end
					elseif state == 45 then
						TeleportService_:TeleportToPlaceInstance(game.PlaceId, localValue439_v439.id, LocalPlayer2)
						state = 46
					elseif state == 46 then
						state = 47
					elseif state == 47 then
						state = 36
					elseif state == 48 then
						localValue5_n5 = 1
						localValue7_n7 = 1
						localValue430_v430 = #tagged + 0
						localValue429_v429 = localValue5_n5 - localValue7_n7
						state = 31
					elseif state == 49 then
						if BerryArray and not table.find(BerryArray, t311_215_1[3]) then
							state = 30
						else
							state = 13
						end
					elseif state == 50 then
						localValue429_v429 = X_0
						localValue430_v430 = a_0
						localValue7_n7 = r_0
						state = 2
					end
				end
			end
		end
	end)
end

task.spawn(function()
	while task.wait() do
		if _G.AutoKillMob then
			local exitTo

			repeat
				pcall(function()
					if game:GetService("Workspace").Enemies:FindFirstChild(getgenv().SelectMob) then
						for _, child in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
							if child.Name == getgenv().SelectMob and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
								while true do
									game:GetService("RunService").Heartbeat:Wait()
									Attack.Kill(child, _G.AutoKillMob)

									if _G.AutoKillMob then
										if not child.Parent or child.Humanoid.Health <= 0 then
											break
										end
									else
										break
									end
								end
							end
						end
					end
				end)
				exitTo = nil

				while task.wait() do
					if _G.AutoKillMob then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
Sea1_Islands = {
	Pirates = {
		CFrame = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929),
		Mobs = { "Bandit" }
	},
	Marine = {
		CFrame = CFrame.new(-2709.67944, 24.5206585, 2104.24585, -0.744724929, -3.97967455e-08, -0.667371571, 4.32403588e-08, 1, -1.07884304e-07, 0.667371571, -1.09201515e-07, -0.744724929),
		Mobs = { "Trainee" }
	},
	Jungle = {
		CFrame = CFrame.new(-1600, 36, 150),
		Mobs = {
			"Monkey",
			"Gorilla"
		}
	},
	["Pirate Village"] = {
		CFrame = CFrame.new(-1100, 4, 3850),
		Mobs = {
			"Pirate",
			"Brute"
		}
	},
	Desert = {
		CFrame = CFrame.new(1090, 7, 4370),
		Mobs = {
			"Desert Bandit",
			"Desert Officer"
		}
	},
	["Frozen Village"] = {
		CFrame = CFrame.new(1200, 28, -1500),
		Mobs = {
			"Snow Bandit",
			"Snowman"
		}
	},
	["Marine Fortress"] = {
		CFrame = CFrame.new(-4500, 20, 4250),
		Mobs = { "Chief Petty Officer" }
	},
	["Skylands Lower"] = {
		CFrame = CFrame.new(-5000, 700, -2500),
		Mobs = {
			"Sky Bandit",
			"Dark Master"
		}
	},
	Prison = {
		CFrame = CFrame.new(4875, 6, 735),
		Mobs = {
			"Prisoner",
			"Dangerous Prisoner"
		}
	},
	Colosseum = {
		CFrame = CFrame.new(-1500, 60, -290),
		Mobs = {
			"Toga Warrior",
			"Gladiator"
		}
	},
	["Magma Village"] = {
		CFrame = CFrame.new(-5200, 8, 8400),
		Mobs = {
			"Military Soldier",
			"Military Spy"
		}
	},
	["Underwater City"] = {
		CFrame = CFrame.new(61160, 5, 1819),
		Mobs = {
			"Fishman Warrior",
			"Fishman Commando"
		}
	},
	["Skylands Upper"] = {
		CFrame = CFrame.new(-7880, 5545, -380),
		Mobs = {
			"God's Guard",
			"Shanda",
			"Royal Squad",
			"Royal Soldier"
		}
	},
	["Fountain City"] = {
		CFrame = CFrame.new(5258, 38, 4050),
		Mobs = {
			"Galley Pirate",
			"Galley Captain"
		}
	}
}
Core.Sea1_Islands = Sea1_Islands
getgenv().Sea1_Islands = Sea1_Islands
Sea2_Islands = {
	["Kingdom of Rose"] = {
		CFrame = CFrame.new(600, 73, 1000),
		Mobs = {
			"Raider",
			"Mercenary",
			"Swan Pirate",
			"Factory Staff"
		}
	},
	["Green Zone"] = {
		CFrame = CFrame.new(-2400, 73, -2700),
		Mobs = {
			"Marine Lieutenant",
			"Marine Captain"
		}
	},
	["Graveyard Island"] = {
		CFrame = CFrame.new(-5500, 8, -700),
		Mobs = {
			"Zombie",
			"Vampire"
		}
	},
	["Snow Mountain"] = {
		CFrame = CFrame.new(600, 400, -5300),
		Mobs = {
			"Snow Trooper",
			"Winter Warrior"
		}
	},
	["Hot and Cold (Cold)"] = {
		CFrame = CFrame.new(-6000, 15, -4500),
		Mobs = {
			"Lab Subordinate",
			"Horned Warrior"
		}
	},
	["Hot and Cold (Hot)"] = {
		CFrame = CFrame.new(-5400, 15, -5900),
		Mobs = {
			"Magma Ninja",
			"Lava Pirate"
		}
	},
	["Cursed Ship"] = {
		CFrame = CFrame.new(923, 126, 32852),
		Mobs = {
			"Ship Deckhand",
			"Ship Engineer",
			"Ship Steward",
			"Ship Officer"
		}
	},
	["Ice Castle"] = {
		CFrame = CFrame.new(5500, 28, -6800),
		Mobs = {
			"Arctic Warrior",
			"Snow Lurker"
		}
	},
	["Forgotten Island"] = {
		CFrame = CFrame.new(-3050, 237, -10150),
		Mobs = {
			"Sea Soldier",
			"Water Fighter"
		}
	}
}
Core.Sea2_Islands = Sea2_Islands
getgenv().Sea2_Islands = Sea2_Islands
Sea3_Islands = {
	["Port Town"] = {
		CFrame = CFrame.new(-290, 7, 5300),
		Mobs = {
			"Pirate Millionaire",
			"Pistol Billionaire"
		}
	},
	["Hydra Island"] = {
		CFrame = CFrame.new(5700, 600, 200),
		Mobs = {
			"Dragon Crew Warrior",
			"Dragon Crew Archer",
			"Female Islander",
			"Giant Islander"
		}
	},
	["Great Tree"] = {
		CFrame = CFrame.new(2300, 25, -6400),
		Mobs = {
			"Marine Commodore",
			"Marine Rear Admiral"
		}
	},
	["Floating Turtle"] = {
		CFrame = CFrame.new(-12500, 330, -7500),
		Mobs = {
			"Fishman Raider",
			"Fishman Captain",
			"Forest Pirate",
			"Mythological Pirate",
			"Jungle Pirate",
			"Musketeer Pirate"
		}
	},
	["Haunted Castle"] = {
		CFrame = CFrame.new(-9500, 140, 5500),
		Mobs = {
			"Reborn Skeleton",
			"Living Zombie",
			"Demonic Soul",
			"Posessed Mummy"
		}
	},
	["Sea of Treats"] = {
		CFrame = CFrame.new(-2100, 38, -12000),
		Mobs = {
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
			"Snow Demon"
		}
	},
	["Tiki Outpost"] = {
		CFrame = CFrame.new(-16200, 90, -17300),
		Mobs = {
			"Isle Outlaw",
			"Island Boy",
			"Sun-kissed Warrior",
			"Isle Champion"
		}
	},
	["Submerged Island"] = {
		CFrame = CFrame.new(-3200, -10, -10000),
		Mobs = {
			"Reef Bandit",
			"Coral Pirate",
			"Sea Chanter",
			"Ocean Prophet",
			"High Disciple",
			"Grand Devotee"
		}
	}
}
Core.Sea3_Islands = Sea3_Islands
getgenv().Sea3_Islands = Sea3_Islands
Core.Island = World1 and Sea1_Islands or World2 and Sea2_Islands or World3 and Sea3_Islands or {}
IslandData = Core.Island
getgenv().IslandData = IslandData
Core.GetMobs = function()
	local emptyTable_t11 = {}
	local IslandData_ = IslandData or Core.Island

	if not IslandData_ then
		IslandData_ = World1 and Sea1_Islands or World2 and Sea2_Islands or World3 and Sea3_Islands
	end

	IslandData_ = IslandData_ or {}

	for _, v in pairs(IslandData_) do
		if v.Mobs then
			for _, mob in ipairs(v.Mobs) do
				if not table.find(emptyTable_t11, mob) then
					table.insert(emptyTable_t11, mob)
				end
			end
		end
	end

	table.sort(emptyTable_t11)

	return emptyTable_t11
end
getgenv().GetMobs = Core.GetMobs

do
	task.spawn(function()
		while task.wait(0.2) do
			if _G.AutoFarmIsland and _G.SelectIsland and IslandData then
				local localValue463_v463 = IslandData[_G.SelectIsland]

				if localValue463_v463 then
					local CFrame_ = localValue463_v463.CFrame
					local emptyTable_t12 = {}

					for _, mob in ipairs(localValue463_v463.Mobs) do
						emptyTable_t12[mob] = true
					end

					local isEnabled_v468 = false

					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if emptyTable_t12[child.Name] and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
							isEnabled_v468 = true

							while true do
								task.wait()
								_tp(child.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
								Attack.Kill(child, true)

								if _G.AutoFarmIsland then
									if not child.Parent or child.Humanoid.Health <= 0 then
										break
									end
								else
									break
								end
							end
						end
					end

					if not isEnabled_v468 then
						_tp(CFrame_)
					end
				end
			end
		end
	end)
end

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			if _G.FarmEliteHunt then
				local Quest = GuiShown("Quest")

				QuestText()

				if Quest then
					local localValue472_v472
					local pairsIterator_v473, pairsState_v474, pairsInitialKey_v475 = pairs({
						"Diablo",
						"Urban",
						"Deandre"
					})
					local geniterResult_v476 = geniter(pairsIterator_v473, pairsState_v474, pairsInitialKey_v475)

					while true do
						local packedResults_v477 = table.pack(geniterResult_v476())

						if packedResults_v477[1] then
							local localValue478_v478 = packedResults_v477[3]

							if QuestHas(localValue478_v478) then
								localValue472_v472 = localValue478_v478

								break
							end
						else
							break
						end
					end

					if localValue472_v472 then
						local localValue479_v479
						local children_v480, children_v481, children_v482 = pairs(replicated:GetChildren())
						local geniterResult_v483 = geniter(children_v480, children_v481, children_v482)

						while true do
							local packedResults_v484 = table.pack(geniterResult_v483())

							if packedResults_v484[1] then
								local localValue485_v485 = packedResults_v484[3]

								if localValue485_v485.Name == localValue472_v472 and localValue485_v485:FindFirstChild("HumanoidRootPart") then
									localValue479_v479 = localValue485_v485

									break
								end
							else
								break
							end
						end

						if not localValue479_v479 then
							local children_v486, children_v487, children_v488 = pairs(Enemies:GetChildren())

							for _, v in children_v486, children_v487, children_v488 do
								if v.Name == localValue472_v472 then
									if Attack.Alive(v) then
										localValue479_v479 = v

										break
									end
								end
							end
						end

						if localValue479_v479 and localValue479_v479:FindFirstChild("HumanoidRootPart") then
							_tp(localValue479_v479.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

							while true do
								task.wait()
								Attack.Kill(localValue479_v479, _G.FarmEliteHunt)

								if _G.FarmEliteHunt then
									if not localValue479_v479.Parent or localValue479_v479.Humanoid.Health <= 0 or not GuiShown("Quest") then
										break
									end
								else
									break
								end
							end
						else
							task.wait(5)
						end
					else
						replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
					end
				else
					local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter")

					if response == nil or string.find(tostring(response), "Cooldown") then
						task.wait(10)

						return
					end

					task.wait(1)
				end
			end
		end)
	end
end)
HopServer = function()
	local HttpService = game:GetService("HttpService")
	local TeleportService_ = game:GetService("TeleportService")
	local value_s3 = ""
	local isEnabled_v495 = false

	repeat
		local ok, result = pcall(function()
			return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. value_s3)
		end)

		if ok and result then
			local data = HttpService:JSONDecode(result)

			if data.data then
				for _, v in pairs(data.data) do
					if v.playing < v.maxPlayers and v.id ~= game.JobId then
						isEnabled_v495 = true
						TeleportService_:TeleportToPlaceInstance(game.PlaceId, v.id)

						break
					end
				end

				value_s3 = data.nextPageCursor or ""
			end
		end
	until not value_s3 or isEnabled_v495
end
task.spawn(function()
	while task.wait(1) do
		pcall(function()
			if not _G.FarmEliteH then
				return
			end

			local Quest = GuiShown("Quest")

			QuestText()

			if Quest then
				local localValue502_v502
				local pairsIterator_v503, pairsState_v504, pairsInitialKey_v505 = pairs({
					"Diablo",
					"Urban",
					"Deandre"
				})
				local geniterResult_v506 = geniter(pairsIterator_v503, pairsState_v504, pairsInitialKey_v505)

				while true do
					local packedResults_v507 = table.pack(geniterResult_v506())

					if packedResults_v507[1] then
						local localValue508_v508 = packedResults_v507[3]

						if QuestHas(localValue508_v508) then
							localValue502_v502 = localValue508_v508

							break
						end
					else
						break
					end
				end

				if localValue502_v502 then
					local localValue509_v509
					local children_v510, children_v511, children_v512 = pairs(replicated:GetChildren())
					local geniterResult_v513 = geniter(children_v510, children_v511, children_v512)

					while true do
						local packedResults_v514 = table.pack(geniterResult_v513())

						if packedResults_v514[1] then
							local localValue515_v515 = packedResults_v514[3]

							if localValue515_v515.Name == localValue502_v502 and localValue515_v515:FindFirstChild("HumanoidRootPart") then
								localValue509_v509 = localValue515_v515

								break
							end
						else
							break
						end
					end

					local children_v516, children_v517, children_v518 = pairs(workspace.Enemies:GetChildren())

					for _, v in children_v516, children_v517, children_v518 do
						if v.Name == localValue502_v502 and Attack.Alive(v) then
							localValue509_v509 = v

							break
						end
					end

					if localValue509_v509 and localValue509_v509:FindFirstChild("HumanoidRootPart") then
						_tp(localValue509_v509.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

						while true do
							task.wait()
							Attack.Kill(localValue509_v509, _G.FarmEliteH)

							if _G.FarmEliteH then
								if not localValue509_v509.Parent or localValue509_v509.Humanoid.Health <= 0 or not GuiShown("Quest") then
									break
								end
							else
								break
							end
						end
					else
						task.wait(5)
						HopServer()
					end
				else
					replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
				end

				return
			else
				local response = replicated.Remotes.CommF_:InvokeServer("EliteHunter")

				if response == nil or string.find(tostring(response), "Cooldown") then
					HopServer()

					return
				end

				task.wait(1)
			end
		end)
	end
end)
task.spawn(function()
	local vector3 = Vector3.new(-5097.93164, 316.447021, -3142.66602)
	local cFrame3 = CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781)
	local localValue8_n8 = 0

	if task.wait(Sec) then
		repeat
			pcall(function()
				if _G.AutoRipIngay then
					local getConnectionEnemiesResult_v525 = GetConnectionEnemies({
						"rip_indra",
						"rip_indra True Form"
					})

					if getConnectionEnemiesResult_v525 then
						local currentTime_v526 = tick() + 120

						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v525, _G.AutoRipIngay)

							if _G.AutoRipIngay then
								if not getConnectionEnemiesResult_v525.Parent or getConnectionEnemiesResult_v525.Humanoid.Health <= 0 or currentTime_v526 < tick() then
									break
								end
							else
								break
							end
						end
					else
						if plr.Character then
							local HumanoidRootPart = plr.Character:FindFirstChild("HumanoidRootPart")

							if HumanoidRootPart and (HumanoidRootPart.Position - cFrame3.Position).Magnitude > 400 and tick() - localValue8_n8 > 5 then
								localValue8_n8 = tick()
								replicated.Remotes.CommF_:InvokeServer("requestEntrance", vector3)
								task.wait(0.1)
							end
						end

						_tp(cFrame3)
					end
				end
			end)
		until not task.wait(Sec)
	end
end)
AuraSkin = function(skinName_p75)
	local dataTable_t13 = { {
		StorageName = skinName_p75,
		Type = "AuraSkin",
		Context = "Equip"
	} }

	replicated:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/FruitCustomizerRF"):InvokeServer(unpack(dataTable_t13))
end
VaildColor = function(color_p76)
	if color_p76 then
		if color_p76.BrickColor then
			return tostring(color_p76.BrickColor) == "Lime green"
		end
	end
end

do
	HakiCalculate = function(color_p77)
		local dataTable_t14 = {
			["Really red"] = "Pure Red",
			Oyster = "Snow White",
			["Hot pink"] = "Winter Sky"
		}

		if color_p77 then
			if color_p77.BrickColor then
				return dataTable_t14[tostring(color_p77.BrickColor)]
			end
		end
	end
end

task.spawn(function()
	while task.wait(Sec) do
		if _G.AutoUnHaki then
			pcall(function()
				local Summoner = workspace.Map["Boat Castle"]:FindFirstChild("Summoner")

				if not Summoner then
					return
				end

				if Summoner:FindFirstChild("Circle") then
					local pairs_ = pairs
					local Circle = Summoner:FindFirstChild("Circle")

					for _, child in pairs_(Circle:GetChildren()) do
						if child.Name == "Part" then
							local Part2 = child:FindFirstChild("Part")

							if VaildColor(Part2) == false then
								AuraSkin(HakiCalculate(child))

								while true do
									task.wait()
									_tp(child.CFrame)

									if VaildColor(Part2) == true then
										break
									elseif not _G.AutoUnHaki then
										break
									end
								end
							end
						end
					end
				end
			end)
		end
	end
end)

do
	task.spawn(function()
		while task.wait() do
			if _G.Auto_Cake_Prince and not _G.AutoRaidCastle then
				local exitTo

				repeat
					pcall(function()
						local LocalPlayer2 = game.Players.LocalPlayer
						local Character = LocalPlayer2.Character

						Character = Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

						local CakeLoaf = workspace.Map:FindFirstChild("CakeLoaf")
						local BigMirror = CakeLoaf and CakeLoaf:FindFirstChild("BigMirror")

						if not Character then
							return
						end

						if _G.AcceptQuestC and not _G.CheckQuestVisible(LocalPlayer2) then
							local cFrame3 = CFrame.new(-1927.92, 37.8, -12842.54)

							_tp(cFrame3)

							while (cFrame3.Position - Character.Position).Magnitude > 50 do
								task.wait(0.2)
							end

							local randomNumber_v542 = math.random(1, 4)
							local dataTable_t15 = {
								{
									"StartQuest",
									"CakeQuest2",
									2
								},
								{
									"StartQuest",
									"CakeQuest2",
									1
								},
								{
									"StartQuest",
									"CakeQuest1",
									1
								},
								{
									"StartQuest",
									"CakeQuest1",
									2
								}
							}

							pcall(function()
								game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(dataTable_t15[randomNumber_v542]))
							end)
						end

						if not CakeLoaf then
							_tp(CFrame.new(-2077, 252, -12373))
							task.wait(2)

							return
						end

						if BigMirror and (BigMirror.Other.Transparency == 0 or workspace.Enemies:FindFirstChild("Cake Prince")) then
							local getConnectionEnemiesResult_v544 = GetConnectionEnemies("Cake Prince")

							if getConnectionEnemiesResult_v544 then
								while true do
									task.wait()
									Attack.Kill2(getConnectionEnemiesResult_v544, _G.Auto_Cake_Prince)

									if _G.Auto_Cake_Prince then
										if not getConnectionEnemiesResult_v544.Parent or getConnectionEnemiesResult_v544.Humanoid.Health <= 0 then
											break
										end
									else
										break
									end
								end
							else
								_tp(CFrame.new(-2151.82, 149.32, -12404.91))
							end
						else
							local getConnectionEnemiesResult_v545 = GetConnectionEnemies({
								"Cookie Crafter",
								"Cake Guard",
								"Baking Staff",
								"Head Baker"
							})

							if getConnectionEnemiesResult_v545 then
								while true do
									task.wait()
									Attack.Kill(getConnectionEnemiesResult_v545, _G.Auto_Cake_Prince)

									if _G.Auto_Cake_Prince then
										if not getConnectionEnemiesResult_v545.Parent or getConnectionEnemiesResult_v545.Humanoid.Health <= 0 or BigMirror and BigMirror.Other.Transparency == 0 then
											break
										end
									else
										break
									end
								end
							else
								_tp(CFrame.new(-2077, 252, -12373))
							end
						end
					end)
					exitTo = nil

					while task.wait() do
						if _G.Auto_Cake_Prince and not _G.AutoRaidCastle then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1

				return
			end
		end
	end)
end

do
	task.spawn(function()
		while task.wait(2) do
			if _G.AutoSpawnCP then
				pcall(function()
					local CommF_ = game.ReplicatedStorage.Remotes.CommF_
					local BigMirror = workspace.Map.CakeLoaf:FindFirstChild("BigMirror")

					if not BigMirror then
						return
					end

					if workspace.Enemies:FindFirstChild("Cake Prince") then
						return
					end

					if BigMirror.Other.Transparency == 0 then
						return
					end

					CommF_:InvokeServer("CakePrinceSpawner", true)
				end)
			end
		end
	end)
end

task.spawn(function()
	while task.wait() do
		if _G.AutoDoughKing then
			pcall(function()
				if not workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
					if GetBP("Red Key") then
						replicated.Remotes.CommF_:InvokeServer("CakeScientist", "Check")
						replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
					end
				elseif workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
					if GetBP("Red Key") then
						while true do
							task.wait()
							_tp(CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782))

							if getgenv().AutoDoughKing then
								if (plr.Character.HumanoidRootPart.CFrame - CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782)).Magnitude <= 5 then
									break
								end
							else
								break
							end
						end

						EquipWeapon("Red Key")
					end
				elseif GetConnectionEnemies("Dough King") then
					local getConnectionEnemiesResult_v548 = GetConnectionEnemies("Dough King")

					if getConnectionEnemiesResult_v548 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v548, _G.AutoDoughKing)

							if _G.AutoDoughKing then
								if not getConnectionEnemiesResult_v548.Parent or getConnectionEnemiesResult_v548.Humanoid.Health <= 0 then
									break
								end
							else
								break
							end
						end
					else
						_tp(CFrame.new(-1943.676513671875, 251.50956726074219, -12337.880859375))
					end
				end

				if GetBP("Sweet Chalice") then
					replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
					_G.AutoAttackDoughKing = true
				else
					_G.AutoAttackDoughKing = false
				end

				if GetBP("God's Chalice") and GetM("Conjured Cocoa") >= 10 then
					replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
				end

				if plr.Backpack:FindFirstChild("God's Chalice") then
					if plr.Character:FindFirstChild("God's Chalice") then
						_G.FarmEliteHunt = true
					else
						_G.FarmEliteHunt = false
					end
				else
					_G.FarmEliteHunt = true
				end

				if GetM("Conjured Cocoa") <= 10 then
					local getConnectionEnemiesResult_v549 = GetConnectionEnemies({
						"Cocoa Warrior",
						"Chocolate Bar Battler"
					})

					if getConnectionEnemiesResult_v549 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v549, _G.AutoDoughKing)

							if _G.AutoDoughKing == false then
								break
							elseif not getConnectionEnemiesResult_v549.Parent or getConnectionEnemiesResult_v549.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(402.71890258789062, 81.060501098632812, -12259.54296875))
					end
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait() do
		if _G.AutoAttackDoughKing then
			pcall(function()
				local getConnectionEnemiesResult_v550 = GetConnectionEnemies("Dough King")

				if getConnectionEnemiesResult_v550 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v550, _G.AutoAttackDoughKing)

						if _G.AutoAttackDoughKing then
							if not getConnectionEnemiesResult_v550.Parent or getConnectionEnemiesResult_v550.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					_tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
				end
			end)
		end
	end
end)

do
	task.spawn(function()
		while task.wait() do
			if _G.AutoHop_Dough then
				pcall(function()
					local getConnectionEnemiesResult_v551 = GetConnectionEnemies("Dough King")

					if getConnectionEnemiesResult_v551 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v551, _G.AutoHop_Dough)

							if _G.AutoHop_Dough then
								if not getConnectionEnemiesResult_v551.Parent or getConnectionEnemiesResult_v551.Humanoid.Health <= 0 then
									break
								end
							else
								break
							end
						end
					else
						_tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
						task.wait(2)
						HopServer()
					end
				end)
			end
		end
	end)
end

task.spawn(function()
	local LocalPlayer2 = game.Players.LocalPlayer
	local dataTable_t16 = {
		"Reborn Skeleton",
		"Living Zombie",
		"Demonic Soul",
		"Posessed Mummy"
	}
	local dataTable_t17 = {
		{
			"HauntedQuest1",
			1,
			"Reborn Skeleton",
			1975
		},
		{
			"HauntedQuest1",
			2,
			"Living Zombie",
			2000
		},
		{
			"HauntedQuest2",
			1,
			"Demonic Soul",
			2025
		},
		{
			"HauntedQuest2",
			2,
			"Posessed Mummy",
			2050
		}
	}
	local dataTable_t18 = {
		CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125),
		PosMsList["Reborn Skeleton"],
		PosMsList["Living Zombie"],
		PosMsList["Demonic Soul"]
	}
	local localValue9_n9 = 1
	local now

	QuestWantedMob = function()
		if not GuiShown("Quest") then
			return nil
		end

		for _, v in ipairs(dataTable_t17) do
			if CheckHasQuest(v[3]) then
				return v[3]
			end
		end

		return nil
	end

	while task.wait(0.5) do
		if _G.AutoFarm_Bone then
			local exitTo

			repeat
				pcall(function()
					local HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return
					end

					local localValue562_v562, GetNearestEnemy_, localValue564_v564, localValue565_v565, localValue566_v566, GetConnectionEnemies_, localValue568_v568, GetConnectionEnemies_2, localValue570_v570, localValue571_v571, localValue572_v572, now2, now3

					if not _G.AcceptQuestB or _G.CheckQuestVisible(LocalPlayer2) then
						localValue562_v562 = QuestWantedMob()
						GetNearestEnemy_ = GetNearestEnemy

						if localValue562_v562 then
							localValue564_v564 = { localValue562_v562 } or dataTable_t16
							localValue565_v565 = GetNearestEnemy_(localValue564_v564)

							if localValue565_v565 then
								now = nil
								localValue566_v566 = tick() + 30

								while true do
									task.wait()
									Attack.Kill(localValue565_v565, true)

									if _G.AutoFarm_Bone then
										if not localValue565_v565.Parent or localValue565_v565.Humanoid.Health <= 0 or localValue566_v566 < tick() then
											break
										end
									else
										break
									end
								end
							else
								GetConnectionEnemies_ = GetConnectionEnemies
								localValue568_v568 = localValue562_v562

								if localValue568_v568 then
									localValue568_v568 = { localValue562_v562 }
									localValue568_v568 = localValue568_v568 or dataTable_t16

									if GetConnectionEnemies_(localValue568_v568) then
										GetConnectionEnemies_2 = GetConnectionEnemies
										localValue570_v570 = localValue562_v562

										if localValue570_v570 then
											localValue570_v570 = { localValue562_v562 } or dataTable_t16
											localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										else
											localValue570_v570 = dataTable_t16
											localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										end
									else
										if localValue562_v562 and PosMsList[localValue562_v562] then
											localValue572_v572 = PosMsList[localValue562_v562]
											_tp(localValue572_v572)

											return
										end

										localValue572_v572 = dataTable_t18[localValue9_n9]

										if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
											now = nil
											_tp(localValue572_v572)

											return
										end

										now2 = now or tick()
										now = now2
										now3 = tick()

										if now3 - now > 5 then
											localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
											now = nil
										end

										_tp(localValue572_v572)

										return
									end
								else
									localValue568_v568 = dataTable_t16

									if GetConnectionEnemies_(localValue568_v568) then
										GetConnectionEnemies_2 = GetConnectionEnemies
										localValue570_v570 = localValue562_v562

										if localValue570_v570 then
											localValue570_v570 = { localValue562_v562 } or dataTable_t16
											localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										else
											localValue570_v570 = dataTable_t16
											localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										end
									else
										if localValue562_v562 and PosMsList[localValue562_v562] then
											localValue572_v572 = PosMsList[localValue562_v562]
											_tp(localValue572_v572)

											return
										end

										localValue572_v572 = dataTable_t18[localValue9_n9]

										if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
											now = nil
											_tp(localValue572_v572)

											return
										end

										now2 = now or tick()
										now = now2
										now3 = tick()

										if now3 - now > 5 then
											localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
											now = nil
										end

										_tp(localValue572_v572)

										return
									end
								end
							end
						else
							local getNearestEnemyResult_v575 = GetNearestEnemy_(dataTable_t16)

							if getNearestEnemyResult_v575 then
								now = nil

								local currentTime_v576 = tick() + 30

								while true do
									task.wait()
									Attack.Kill(getNearestEnemyResult_v575, true)

									if _G.AutoFarm_Bone then
										if not getNearestEnemyResult_v575.Parent or getNearestEnemyResult_v575.Humanoid.Health <= 0 or currentTime_v576 < tick() then
											break
										end
									else
										break
									end
								end
							else
								GetConnectionEnemies_ = GetConnectionEnemies

								if GetConnectionEnemies_(dataTable_t16) then
									GetConnectionEnemies_2 = GetConnectionEnemies
									localValue571_v571 = GetConnectionEnemies_2(dataTable_t16)

									if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
										_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

										return
									end
								else
									if localValue562_v562 and PosMsList[localValue562_v562] then
										localValue572_v572 = PosMsList[localValue562_v562]
										_tp(localValue572_v572)

										return
									end

									localValue572_v572 = dataTable_t18[localValue9_n9]

									if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
										now = nil
										_tp(localValue572_v572)

										return
									end

									now = now or tick()
									now3 = tick()

									if now3 - now > 5 then
										localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
										now = nil
									end

									_tp(localValue572_v572)

									return
								end
							end
						end

						return
					end

					local cFrame3 = CFrame.new(-9516.99316, 172.01718, 6078.46533)
					local currentTime_v578 = tick() + 45

					repeat
						_tp(cFrame3)
						task.wait(0.5)
						HumanoidRootPart = LocalPlayer2.Character and LocalPlayer2.Character:FindFirstChild("HumanoidRootPart")
					until not _G.AutoFarm_Bone or not HumanoidRootPart or (cFrame3.Position - HumanoidRootPart.Position).Magnitude <= 50 or currentTime_v578 < tick()

					if _G.AutoFarm_Bone then
						if HumanoidRootPart and not ((cFrame3.Position - HumanoidRootPart.Position).Magnitude > 50) then
							local Value = LocalPlayer2.Data.Level.Value
							local emptyTable_t19 = {}

							for _, v in ipairs(dataTable_t17) do
								if v[4] <= Value then
									table.insert(emptyTable_t19, v)
								end
							end

							if #emptyTable_t19 > 0 then
								local randomNumber_v583 = emptyTable_t19[math.random(1, #emptyTable_t19)]

								game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", randomNumber_v583[1], randomNumber_v583[2])
							end

							localValue562_v562 = QuestWantedMob()
							GetNearestEnemy_ = GetNearestEnemy
							localValue564_v564 = localValue562_v562

							if localValue564_v564 then
								localValue564_v564 = { localValue562_v562 } or dataTable_t16
								localValue565_v565 = GetNearestEnemy_(localValue564_v564)

								if localValue565_v565 then
									now = nil
									localValue566_v566 = tick() + 30

									while true do
										task.wait()
										Attack.Kill(localValue565_v565, true)

										if _G.AutoFarm_Bone then
											if not localValue565_v565.Parent or localValue565_v565.Humanoid.Health <= 0 or localValue566_v566 < tick() then
												break
											end
										else
											break
										end
									end
								else
									GetConnectionEnemies_ = GetConnectionEnemies
									localValue568_v568 = localValue562_v562

									if localValue568_v568 then
										localValue568_v568 = { localValue562_v562 }
										localValue568_v568 = localValue568_v568 or dataTable_t16

										if GetConnectionEnemies_(localValue568_v568) then
											GetConnectionEnemies_2 = GetConnectionEnemies
											localValue570_v570 = localValue562_v562

											if localValue570_v570 then
												localValue570_v570 = { localValue562_v562 } or dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
												end
											else
												localValue570_v570 = dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

													return
												end
											end
										else
											if localValue562_v562 and PosMsList[localValue562_v562] then
												localValue572_v572 = PosMsList[localValue562_v562]
											else
												localValue572_v572 = dataTable_t18[localValue9_n9]

												if (localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60 then
													now2 = now or tick()
													now = now2
													now3 = tick()

													if now3 - now > 5 then
														localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
														now = nil
													end
												else
													now = nil
												end
											end

											_tp(localValue572_v572)
										end
									else
										localValue568_v568 = dataTable_t16

										if GetConnectionEnemies_(localValue568_v568) then
											GetConnectionEnemies_2 = GetConnectionEnemies
											localValue570_v570 = localValue562_v562

											if localValue570_v570 then
												localValue570_v570 = { localValue562_v562 } or dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

													return
												end
											else
												localValue570_v570 = dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

													return
												end
											end
										else
											if localValue562_v562 and PosMsList[localValue562_v562] then
												localValue572_v572 = PosMsList[localValue562_v562]
												_tp(localValue572_v572)

												return
											end

											localValue572_v572 = dataTable_t18[localValue9_n9]

											if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
												now = nil
												_tp(localValue572_v572)

												return
											end

											now2 = now or tick()
											now = now2
											now3 = tick()

											if now3 - now > 5 then
												localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
												now = nil
											end

											_tp(localValue572_v572)

											return
										end
									end
								end
							else
								localValue565_v565 = GetNearestEnemy_(dataTable_t16)

								if localValue565_v565 then
									now = nil
									localValue566_v566 = tick() + 30

									while true do
										task.wait()
										Attack.Kill(localValue565_v565, true)

										if _G.AutoFarm_Bone then
											if not localValue565_v565.Parent or localValue565_v565.Humanoid.Health <= 0 or localValue566_v566 < tick() then
												break
											end
										else
											break
										end
									end
								else
									GetConnectionEnemies_ = GetConnectionEnemies
									localValue568_v568 = localValue562_v562

									if localValue568_v568 then
										localValue568_v568 = { localValue562_v562 }
										localValue568_v568 = localValue568_v568 or dataTable_t16

										if GetConnectionEnemies_(localValue568_v568) then
											GetConnectionEnemies_2 = GetConnectionEnemies
											localValue570_v570 = localValue562_v562

											if localValue570_v570 then
												localValue570_v570 = { localValue562_v562 } or dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

													return
												end
											else
												localValue570_v570 = dataTable_t16
												localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

												if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
													_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

													return
												end
											end
										else
											if localValue562_v562 and PosMsList[localValue562_v562] then
												localValue572_v572 = PosMsList[localValue562_v562]
												_tp(localValue572_v572)

												return
											end

											localValue572_v572 = dataTable_t18[localValue9_n9]

											if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
												now = nil
												_tp(localValue572_v572)

												return
											end

											now2 = now or tick()
											now = now2
											now3 = tick()

											if now3 - now > 5 then
												localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
												now = nil
											end

											_tp(localValue572_v572)

											return
										end
									elseif GetConnectionEnemies_(dataTable_t16) then
										GetConnectionEnemies_2 = GetConnectionEnemies
										localValue570_v570 = localValue562_v562

										if localValue570_v570 then
											localValue570_v570 = { localValue562_v562 } or dataTable_t16
											localValue571_v571 = GetConnectionEnemies_2(localValue570_v570)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										else
											localValue571_v571 = GetConnectionEnemies_2(dataTable_t16)

											if localValue571_v571 and localValue571_v571:FindFirstChild("HumanoidRootPart") then
												_tp(localValue571_v571.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

												return
											end
										end
									else
										if localValue562_v562 and PosMsList[localValue562_v562] then
											localValue572_v572 = PosMsList[localValue562_v562]
											_tp(localValue572_v572)

											return
										end

										localValue572_v572 = dataTable_t18[localValue9_n9]

										if not ((localValue572_v572.Position - HumanoidRootPart.Position).Magnitude <= 60) then
											now = nil
											_tp(localValue572_v572)

											return
										end

										now = now or tick()

										if tick() - now > 5 then
											localValue9_n9 = localValue9_n9 % #dataTable_t18 + 1
											now = nil
										end

										_tp(localValue572_v572)

										return
									end
								end
							end

							return
						end
					end
				end)
				exitTo = nil

				while task.wait(0.5) do
					if _G.AutoFarm_Bone then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		if _G.AutoHytHallow then
			pcall(function()
				local getConnectionEnemiesResult_v584 = GetConnectionEnemies("Soul Reaper")

				if getConnectionEnemiesResult_v584 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v584, _G.AutoHytHallow)

						if getConnectionEnemiesResult_v584.Humanoid.Health <= 0 then
							break
						elseif _G.AutoHytHallow == false then
							break
						end
					end
				elseif GetBP("Hallow Essence") then
					while true do
						task.wait(0.1)
						_tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))

						if _G.AutoHytHallow == false then
							break
						elseif plr.Character.HumanoidRootPart.CFrame == CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125) then
							break
						end
					end

					EquipWeapon("Hallow Essence")
				else
					while true do
						task.wait(0.1)
						replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)

						if _G.AutoHytHallow == false then
							break
						elseif GetBP("Hallow Essence") then
							break
						end
					end
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.Auto_Random_Bone then
				repeat
					task.wait()
					replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
				until not _G.Auto_Random_Bone
			end
		end)
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		if _G.TryLucky then
			local cFrame3 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

			if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
				if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
					replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
				end
			else
				_tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
			end
		end
	end
end)
task.spawn(function()
	local exitTo3

	while task.wait(Sec) do
		if _G.Praying then
			local cFrame3 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

			if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
				if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
					exitTo3 = 2

					break
				end
			else
				exitTo3 = 1

				break
			end
		end
	end

	local exitTo2, cFrame3

	if exitTo3 == 1 then
		repeat
			_tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
			exitTo2 = nil

			while task.wait(Sec) do
				if _G.Praying then
					cFrame3 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

					if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
						if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
							replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
						end
					else
						exitTo2 = 1

						break
					end
				end
			end
		until exitTo2 ~= 1
	elseif exitTo3 == 2 then
		local exitTo4

		while true do
			replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)

			local exitTo

			while true do
				if not task.wait(Sec) then
					exitTo = 1

					break
				end

				if _G.Praying then
					local cFrame4 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

					if plr.Character.HumanoidRootPart.CFrame == cFrame4 then
						if plr.Character.HumanoidRootPart.CFrame ~= cFrame4 then
							continue
						end
					else
						exitTo = 2

						break
					end
				else
					continue
				end

				break
			end

			if exitTo == 1 then
				break
			end

			if exitTo == 2 then
				exitTo4 = 1

				break
			end
		end

		if exitTo4 == 1 then
			repeat
				_tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
				exitTo2 = nil

				while task.wait(Sec) do
					if _G.Praying then
						cFrame3 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)

						if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
							if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
								replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
							end
						else
							exitTo2 = 1

							break
						end
					end
				end
			until exitTo2 ~= 1
		end
	end
end)
Check_Eye = function()
	local IslandModel = workspace.Map.TikiOutpost.IslandModel
	local localValue10_n10 = 0

	for _, v in ipairs({
		IslandModel.Eye1,
		IslandModel.Eye2,
		IslandModel.IslandChunks.E.Eye3,
		IslandModel.IslandChunks.E.Eye4
	}) do
		if v and v.Transparency ~= 1 then
			localValue10_n10 += 1
		end
	end

	return localValue10_n10, localValue10_n10 == 4
end

do
	task.spawn(function()
		while task.wait(Sec) do
			if _G.FarmTyrant then
				pcall(function()
					if not plr.Character then
						return
					end

					local HumanoidRootPart = plr.Character:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return
					end

					local vector3 = Vector3.new(-16268.287, 152.616, 1390.773)

					if (HumanoidRootPart.Position - vector3).Magnitude > 5 then
						_tp(CFrame.new(vector3))

						while true do
							task.wait()

							if _G.FarmTyrant then
								if plr.Character then
									if not plr.Character:FindFirstChild("HumanoidRootPart") or not ((plr.Character.HumanoidRootPart.Position - vector3).Magnitude <= 5) then
										continue
									end
								else
									continue
								end

								break
							end

							break
						end
					end

					local TyrantOfTheSkies = workspace.Enemies:FindFirstChild("Tyrant of the Skies")

					if TyrantOfTheSkies and TyrantOfTheSkies:FindFirstChild("Humanoid") then
						if TyrantOfTheSkies.Humanoid.Health > 0 then
							while _G.FarmTyrant do
								if Attack and Attack.Kill then
									Attack.Kill(TyrantOfTheSkies, _G.FarmTyrant)
								end

								task.wait()

								if not _G.FarmTyrant or not TyrantOfTheSkies.Parent or TyrantOfTheSkies.Humanoid.Health <= 0 then
									break
								end
							end

							return
						end
					end

					for _, v in ipairs({
						"Serpent Hunter",
						"Skull Slayer",
						"Isle Champion",
						"Sun-kissed Warrior"
					}) do
						if not _G.FarmTyrant then
							break
						end

						for _, child in pairs(workspace.Enemies:GetChildren()) do
							if not _G.FarmTyrant then
								break
							end

							if child and child.Name == v and child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 then
								if (HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude > 5000 then
									_tp(child.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))

									local now = tick()

									repeat
										task.wait()
										HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
									until not _G.FarmTyrant or not HumanoidRootPart or (HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude <= 6 or tick() - now > 8
								end

								while _G.FarmTyrant do
									if Attack and Attack.Kill then
										Attack.Kill(child, _G.FarmTyrant)
									end

									task.wait()

									if not _G.FarmTyrant or not child.Parent or child.Humanoid.Health <= 0 then
										break
									end
								end
							end
						end
					end
				end)
			end
		end
	end)
end

sendSkillKey = function(keyCode_p78)
	local VirtualInputManager = game:GetService("VirtualInputManager")

	VirtualInputManager:SendKeyEvent(true, keyCode_p78, false, game)
	task.wait(0.05)
	VirtualInputManager:SendKeyEvent(false, keyCode_p78, false, game)
end

do
	equipAndUseSkill = function(targetCharacter_p79)
		if plr.Character then
			if plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
				for _, child in pairs(plr.Backpack:GetChildren()) do
					if child:IsA("Tool") and child.ToolTip == targetCharacter_p79 then
						child.Parent = plr.Character
						task.wait(0.12)

						for _, v in ipairs({
							"Z",
							"X",
							"C",
							"V",
							"F"
						}) do
							if not _G.FarmPhaBinh then
								break
							end

							pcall(function()
								sendSkillKey(v)
							end)
							task.wait(0.12)
						end

						child.Parent = plr.Backpack

						return
					end
				end

				return
			end
		end
	end
end

local phaBinhPoints = {
	CFrame.new(-16332.5263671875, 158.07200622558594, 1440.324951171875),
	CFrame.new(-16288.609375, 158.16700744628906, 1470.3680419921875),
	CFrame.new(-16245.412109375, 158.43699645996094, 1463.365966796875),
	CFrame.new(-16212.46875, 158.16700744628906, 1466.343994140625),
	CFrame.new(-16211.9462890625, 158.07200622558594, 1322.39794921875),
	CFrame.new(-16260.921875, 154.92100524902344, 1323.615966796875),
	CFrame.new(-16297.0595703125, 159.322998046875, 1317.2239990234375),
	CFrame.new(-16335.0966796875, 159.33399963378906, 1324.885986328125)
}

Core.PhaBinhPoints = phaBinhPoints
task.spawn(function()
	while task.wait(Sec) do
		if _G.FarmPhaBinh then
			pcall(function()
				if plr and plr.Character then
					if plr.Character:FindFirstChild("HumanoidRootPart") then
						if plr.Character:FindFirstChild("Humanoid") then
							if plr.Character.Humanoid.Health > 0 then
								for _, phaBinhPoint in ipairs(phaBinhPoints) do
									if not _G.FarmPhaBinh then
										break
									end

									_tp(phaBinhPoint)

									local isEnabled_v613 = false
									local now = tick()

									while tick() - now < 12 and _G.FarmPhaBinh do
										local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

										if not HumanoidRootPart then
											break
										end

										if not ((HumanoidRootPart.Position - phaBinhPoint.Position).Magnitude <= 3) then
											task.wait(0.1)

											continue
										end

										isEnabled_v613 = true

										break
									end

									if _G.FarmPhaBinh and isEnabled_v613 then
										equipAndUseSkill("Melee")
										equipAndUseSkill("Sword")
										equipAndUseSkill("Gun")
									end
								end

								return
							end
						end
					end
				end
			end)
		end
	end
end)

do
	task.spawn(function()
		processEnemy = function(enemyModel_p80, targetPosition_p81)
			if enemyModel_p80:FindFirstChild("Humanoid") and enemyModel_p80:FindFirstChild("HumanoidRootPart") and enemyModel_p80.Humanoid.Health > 0 and enemyModel_p80.Name == targetPosition_p81 then
				while true do
					task.wait()
					Attack.Kill(enemyModel_p80, getgenv().AutoMaterial)

					if getgenv().AutoMaterial then
						if not enemyModel_p80.Parent or enemyModel_p80.Humanoid.Health <= 0 then
							break
						end
					else
						break
					end
				end
			end
		end
		handleEnemySpawns = function()
			for _, child in pairs(game:GetService("Workspace")._WorldOrigin.EnemySpawns:GetChildren()) do
				for _, v in ipairs(MMon) do
					if string.find(child.Name, v) and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - child.Position).Magnitude >= 10 then
						_tp(child.CFrame * Pos)
					end
				end
			end
		end

		while task.wait() do
			if getgenv().AutoMaterial then
				pcall(function()
					if getgenv().SelectMaterial then
						MaterialMon(getgenv().SelectMaterial)
						_tp(MPos)
					end

					for _, v in ipairs(MMon) do
						for _, child in pairs(workspace.Enemies:GetChildren()) do
							processEnemy(child, v)
						end
					end

					handleEnemySpawns()
				end)
			end
		end
	end)
end

task.spawn(function()
	while task.wait(Sec) do
		if _G.FarmBoss then
			pcall(function()
				local questBetaResult_v624 = QuestBeta()[2] ~= nil and QuestBeta()[3] ~= nil

				if _G.AcceptQuestBoss and questBetaResult_v624 then
					if GuiShown("Quest") and not QuestHas(QuestBeta()[0]) then
						replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
					end

					if not GuiShown("Quest") then
						_tp(QuestBeta()[5])

						if (Root.Position - QuestBeta()[5].Position).Magnitude <= 5 then
							replicated.Remotes.CommF_:InvokeServer("StartQuest", QuestBeta()[3], QuestBeta()[2])
						end
					elseif GuiShown("Quest") then
						if workspace.Enemies:FindFirstChild(QuestBeta()[1]) then
							for _, child in pairs(workspace.Enemies:GetChildren()) do
								if Attack.Alive(child) and child.Name == QuestBeta()[1] then
									if QuestHas(QuestBeta()[0]) then
										while true do
											task.wait()
											Attack.Kill(child, _G.FarmBoss)

											if _G.FarmBoss then
												if child.Humanoid.Health <= 0 or not child.Parent or not GuiShown("Quest") then
													break
												end
											else
												break
											end
										end
									else
										replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
									end
								end
							end
						else
							_tp(QuestBeta()[4])

							if replicated:FindFirstChild(QuestBeta()[1]) then
								_tp(replicated:FindFirstChild(QuestBeta()[1]).HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
							end
						end
					end
				elseif workspace.Enemies:FindFirstChild(QuestBeta()[1]) then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if Attack.Alive(child) and child.Name == QuestBeta()[1] then
							while true do
								task.wait()
								Attack.Kill(child, _G.FarmBoss)

								if _G.FarmBoss then
									if child.Humanoid.Health <= 0 or not child.Parent then
										break
									end
								else
									break
								end
							end
						end
					end
				else
					_tp(QuestBeta()[4])

					if replicated:FindFirstChild(QuestBeta()[1]) then
						_tp(replicated:FindFirstChild(QuestBeta()[1]).HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
					end
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(0.3) do
		if _G.AutoFarmAllBoss then
			pcall(function()
				local LocalPlayer2 = game.Players.LocalPlayer

				if LocalPlayer2.Character then
					if LocalPlayer2.Character:FindFirstChild("HumanoidRootPart") then
						local HumanoidRootPart = LocalPlayer2.Character.HumanoidRootPart
						local localValue631_v631
						local huge = math.huge

						for _, child in pairs(workspace.Enemies:GetChildren()) do
							if child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 then
								if table.find(BossList, child.Name) then
									local Magnitude = (HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude

									if Magnitude < huge then
										localValue631_v631 = child
										huge = Magnitude
									end
								end
							end
						end

						if localValue631_v631 and localValue631_v631:FindFirstChild("HumanoidRootPart") then
							local HumanoidRootPart2 = localValue631_v631.HumanoidRootPart
							local Humanoid = localValue631_v631.Humanoid

							repeat
								task.wait(0.1)

								if not _G.AutoFarmAllBoss then
									break
								end

								local cFrame_v638 = HumanoidRootPart2.CFrame * CFrame.new(0, 5, 0)

								if (HumanoidRootPart.Position - cFrame_v638.Position).Magnitude > 100 then
									LocalPlayer2.Character:PivotTo(cFrame_v638)
								else
									_tp(cFrame_v638)
								end

								if Attack and typeof(Attack.Kill) == "function" then
									Attack.Kill(localValue631_v631, true)
								end
							until not localValue631_v631.Parent or Humanoid.Health <= 0 or not _G.AutoFarmAllBoss
						end

						return
					end
				end
			end)
		end
	end
end)

do
	RunSer.RenderStepped:Connect(function()
		pcall(function()
			if _G.FarmMastery_Dev or _G.FarmMastery_G or _G.FarmMastery_S then
				for _, child in pairs(plr.PlayerGui.Notifications:GetChildren()) do
					if child.Name == "NotificationTemplate" and string.find(child.Text, "Skill locked!") then
						child:Destroy()
					end
				end
			end
		end)
	end)
end

do
	local function localFunction641_v641(localFunction641Argument1_p82)
		if localFunction641Argument1_p82 == "Cake" then
			return GetConnectionEnemies(mastery1), CFrame.new(-1943.676513671875, 251.50956726074219, -12337.880859375)
		end

		if localFunction641Argument1_p82 == "Bone" then
			return GetConnectionEnemies(mastery2), CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)
		end

		if localFunction641Argument1_p82 == "Selected Mob" then
			if getgenv().SelectMob then
				local SelectMob = getgenv().SelectMob
				local getConnectionEnemiesResult_v643 = GetConnectionEnemies({ SelectMob })
				local CFrame_

				if not getConnectionEnemiesResult_v643 and IslandData then
					for _, v in pairs(IslandData) do
						if v.Mobs and table.find(v.Mobs, SelectMob) and v.CFrame then
							CFrame_ = v.CFrame

							break
						end
					end
				end

				return getConnectionEnemiesResult_v643, CFrame_
			end
		end

		if World3 then
			return GetConnectionEnemies(mastery1), CFrame.new(-1943.676513671875, 251.50956726074219, -12337.880859375)
		end

		if getgenv().SelectMob then
			return GetConnectionEnemies({ getgenv().SelectMob }), nil
		end

		return nil, nil
	end

	task.spawn(function()
		while task.wait(Sec) do
			if _G.FarmMastery_Dev or _G.Auto_Fruit_Mastery then
				pcall(function()
					local SelectIslandMastery = getgenv().SelectIslandMastery or _G.SelectIslandMastery
					local v641Result1_v648, v641Result2_v649 = localFunction641_v641(SelectIslandMastery or SelectIsland or "Cake")

					if v641Result1_v648 then
						HealthM = v641Result1_v648.Humanoid.MaxHealth * (_G.MasteryHealthPct or 70) / 100

						repeat
							task.wait()
							MousePos = v641Result1_v648.HumanoidRootPart.Position

							local Mas = Attack.Mas
							local localValue651_v651 = v641Result1_v648

							Mas(localValue651_v651, _G.FarmMastery_Dev or _G.Auto_Fruit_Mastery)
						until not _G.FarmMastery_Dev and not _G.Auto_Fruit_Mastery or v641Result1_v648.Humanoid.Health <= 0 or not v641Result1_v648.Parent
					elseif v641Result2_v649 then
						_tp(v641Result2_v649)
					end
				end)
			end
		end
	end)
	task.spawn(function()
		while task.wait(Sec) do
			if _G.FarmMastery_G or _G.Auto_Gun_Mastery then
				local exitTo

				repeat
					pcall(function()
						local v641Result1_v653, v641Result2_v654 = localFunction641_v641(getgenv().SelectIslandMastery or _G.SelectIslandMastery or SelectIsland or "Cake")

						if v641Result1_v653 then
							HealthM = v641Result1_v653.Humanoid.MaxHealth * (_G.MasteryHealthPct or 70) / 100

							repeat
								task.wait()
								MousePos = v641Result1_v653.HumanoidRootPart.Position
								Attack.Masgun(v641Result1_v653, _G.FarmMastery_G or _G.Auto_Gun_Mastery)

								local Modules = replicated:FindFirstChild("Modules")
								local Net = Modules and Modules:FindFirstChild("Net")
								local REShootGunEvent = Net and Net:FindFirstChild("RE/ShootGunEvent")
								local Tool = plr.Character:FindFirstChildOfClass("Tool")

								if Tool and Tool.ToolTip == "Gun" then
									if Tool.Name == "Skull Guitar" then
										SoulGuitar = true
										Tool.RemoteEvent:FireServer("TAP", MousePos)
										vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
										task.wait(0.05)
										vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
										task.wait(0.05)
									else
										SoulGuitar = false

										if REShootGunEvent then
											REShootGunEvent:FireServer(MousePos, { v641Result1_v653.HumanoidRootPart })
										end

										vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
										task.wait(0.05)
										vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
										task.wait(0.05)
									end
								end
							until not _G.FarmMastery_G and not _G.Auto_Gun_Mastery or v641Result1_v653.Humanoid.Health <= 0 or not v641Result1_v653.Parent

							SoulGuitar = false
						elseif v641Result2_v654 then
							_tp(v641Result2_v654)
						end
					end)
					exitTo = nil

					while task.wait(Sec) do
						if _G.FarmMastery_G or _G.Auto_Gun_Mastery then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1

				return
			end
		end
	end)
	task.spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.FarmMastery_S or _G.Auto_Mastery_All_Sword then
					local v641Result1_v659, v641Result2_v660 = localFunction641_v641(getgenv().SelectIslandMastery or _G.SelectIslandMastery or SelectIsland or "Cake")
					local next_ = next
					local response, invokeServerResult_v663 = replicated.Remotes.CommF_:InvokeServer("getInventory")
					local exitTo
					local Name

					for _, v in next_, response, invokeServerResult_v663 do
						if type(v) == "table" then
							if v.Type == "Sword" then
								Name = v.Name

								if tonumber(v.Mastery) >= 1 and tonumber(v.Mastery) <= 599 then
									exitTo = 1

									break
								elseif tonumber(v.Mastery) >= 600 and not GetBP(Name) then
									replicated.Remotes.CommF_:InvokeServer("LoadItem", Name)
								end
							end
						end
					end

					if exitTo == 1 then
						if not GetBP(Name) then
							replicated.Remotes.CommF_:InvokeServer("LoadItem", Name)
						elseif v641Result1_v659 then
							repeat
								task.wait()
								Attack.Sword(v641Result1_v659, _G.FarmMastery_S or _G.Auto_Mastery_All_Sword)
							until not _G.FarmMastery_S and not _G.Auto_Mastery_All_Sword or not v641Result1_v659.Parent or v641Result1_v659.Humanoid.Health <= 0
						elseif v641Result2_v660 then
							_tp(v641Result2_v660)
						end
					end
				end
			end)
		end
	end)
end

local MagnetEvent26 = require(game.ReplicatedStorage.EventConfig.MagnetEvent26)

IsMagnetEventActive = function()
	local serverTimeNow = workspace:GetServerTimeNow()
	local _Value = MagnetEvent26.START_AT._Value

	return MagnetEvent26.ENABLED and serverTimeNow >= _Value and serverTimeNow < MagnetEvent26.NO_MORE_GAMEPLAY_AT._Value
end
_G.MagnetEventSpawnIndex = _G.MagnetEventSpawnIndex or 1

do
	local magnetBlacklistIslands = {
		sky = true,
		skyarea2 = true,
		uppersky = true,
		["upper sky"] = true,
		["underwater city"] = true,
		["fishman island"] = true,
		sewers = true,
		["sewer gangs"] = true
	}

	Core.MAGNET_BLACKLIST_ISLANDS = magnetBlacklistIslands

	local emptyTable_t20 = {}

	MagnetGetPos = function(islandName_p83)
		if not islandName_p83 then
			return
		end

		if islandName_p83:IsA("BasePart") then
			return islandName_p83.Position
		end

		local ok, result = pcall(function()
			return islandName_p83:GetPivot()
		end)
		local Position = ok and typeof(result) == "CFrame" and result.Position or nil

		return Position
	end
	MagnetIsland = function(islandName_p84)
		local Locations = workspace:FindFirstChild("_WorldOrigin") and workspace._WorldOrigin:FindFirstChild("Locations")

		if not Locations then
			return "unknown"
		end

		local Name
		local localValue678_v678

		for _, child in ipairs(Locations:GetChildren()) do
			if child:IsA("BasePart") then
				local Magnitude = (child.Position - islandName_p84).Magnitude

				if not Name or Magnitude < localValue678_v678 then
					Name = child.Name
					localValue678_v678 = Magnitude
				end
			end
		end

		return Name and string.lower(Name) or "unknown"
	end
	MagnetSkipSpawn = function(islandName_p85, mobName_p86)
		local lowerResult_v682 = string.lower(tostring(mobName_p86 or ""))
		local objectName_v683 = string.lower(tostring(islandName_p85.Name or ""))
		local attributeValue_v684 = string.lower(tostring(islandName_p85:GetAttribute("DisplayName") or ""))
		local localValue685_v685 = objectName_v683 .. " " .. attributeValue_v684

		if magnetBlacklistIslands[lowerResult_v682] or lowerResult_v682:find("fishman", 1, true) or lowerResult_v682:find("underwater", 1, true) or lowerResult_v682:find("sewer", 1, true) or localValue685_v685:find("boss", 1, true) then
			return true
		end

		return emptyTable_t20[objectName_v683] or emptyTable_t20[attributeValue_v684]
	end
end

MagnetBuildPoints = function()
	local emptyTable_t21 = {}
	local emptyTable_t22 = {}
	local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
	local EnemySpawns = _WorldOrigin and _WorldOrigin:FindFirstChild("EnemySpawns")

	if not EnemySpawns then
		return emptyTable_t21
	end

	for _, child in ipairs(EnemySpawns:GetChildren()) do
		local magnetGetPosResult_v692 = MagnetGetPos(child)

		if magnetGetPosResult_v692 then
			local magnetIslandResult_v693 = MagnetIsland(magnetGetPosResult_v692)
			local attributeValue_v694 = tostring(child:GetAttribute("DisplayName") or child.Name or "")

			if attributeValue_v694 ~= "" and not MagnetSkipSpawn(child, magnetIslandResult_v693) then
				emptyTable_t22[magnetIslandResult_v693] = emptyTable_t22[magnetIslandResult_v693] or {}
				emptyTable_t22[magnetIslandResult_v693][attributeValue_v694] = emptyTable_t22[magnetIslandResult_v693][attributeValue_v694] or {}
				emptyTable_t22[magnetIslandResult_v693][attributeValue_v694][#emptyTable_t22[magnetIslandResult_v693][attributeValue_v694] + 1] = magnetGetPosResult_v692
			end
		end
	end

	local emptyTable_t23 = {}

	for k in pairs(emptyTable_t22) do
		emptyTable_t23[#emptyTable_t23 + 1] = k
	end

	table.sort(emptyTable_t23)

	for _, v in ipairs(emptyTable_t23) do
		local localValue699_v699 = emptyTable_t22[v]
		local emptyTable_t24 = {}
		local pairsIterator_v701, pairsState_v702, pairsInitialKey_v703 = pairs(localValue699_v699)

		for k in pairsIterator_v701, pairsState_v702, pairsInitialKey_v703 do
			emptyTable_t24[#emptyTable_t24 + 1] = k
		end

		table.sort(emptyTable_t24)

		local Position
		local Locations = _WorldOrigin and _WorldOrigin:FindFirstChild("Locations")

		if Locations then
			local children_v707, children_v708, children_v709 = ipairs(Locations:GetChildren())
			local geniterResult_v710 = geniter(children_v707, children_v708, children_v709)

			while true do
				local packedResults_v711 = table.pack(geniterResult_v710())

				if packedResults_v711[1] then
					local localValue712_v712 = packedResults_v711[3]

					if localValue712_v712:IsA("BasePart") and string.lower(localValue712_v712.Name) == v then
						Position = localValue712_v712.Position

						break
					end
				else
					break
				end
			end
		end

		local ipairsIterator_v713, ipairsState_v714, ipairsInitialIndex_v715 = ipairs(emptyTable_t24)

		for _, loopIndex2_v2 in ipairsIterator_v713, ipairsState_v714, ipairsInitialIndex_v715 do
			local localValue718_v718 = localValue699_v699[loopIndex2_v2][1]

			if #emptyTable_t24 > 1 then
				emptyTable_t21[#emptyTable_t21 + 1] = {
					Island = v,
					Name = loopIndex2_v2,
					CFrame = CFrame.new(localValue718_v718 + Vector3.new(0, 40, 0))
				}
			else
				local vector3 = Vector3.new(1, 0, 0)

				if Position then
					local vector32 = Vector3.new(localValue718_v718.X - Position.X, 0, localValue718_v718.Z - Position.Z)

					if vector32.Magnitude > 0.01 then
						vector3 = vector32.Unit
					end
				end

				emptyTable_t21[#emptyTable_t21 + 1] = {
					Island = v,
					Name = loopIndex2_v2,
					CFrame = CFrame.new(localValue718_v718 + vector3 * 60 + Vector3.new(0, 40, 0))
				}
				emptyTable_t21[#emptyTable_t21 + 1] = {
					Island = v,
					Name = loopIndex2_v2,
					CFrame = CFrame.new(localValue718_v718 - vector3 * 60 + Vector3.new(0, 40, 0))
				}
			end
		end
	end

	return emptyTable_t21
end
MagnetFindTarget = function()
	local Enemies_ = workspace:FindFirstChild("Enemies")

	if not Enemies_ then
		return
	end

	local Character = game.Players.LocalPlayer.Character
	local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
	local localValue724_v724
	local localValue725_v725

	for _, child in ipairs(Enemies_:GetChildren()) do
		if child:IsA("Model") then
			if (child:GetAttribute("MagnetEnemy") == true or string.find(string.lower(child.Name), "magnetized")) and child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 and child:FindFirstChild("HumanoidRootPart") then
				local Magnitude = HumanoidRootPart and (child.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude or 0

				if not localValue724_v724 or Magnitude < localValue725_v725 then
					localValue724_v724 = child
					localValue725_v725 = Magnitude
				end
			end
		end
	end

	return localValue724_v724
end
SetMagnetStatus = function(status_p87)
	if _G.SetMagnetStatus then
		pcall(_G.SetMagnetStatus, status_p87)
	end
end
MagnetTravel = function(targetPosition_p88)
	if targetPosition_p88 then
		if typeof(targetPosition_p88.CFrame) == "CFrame" then
			local LocalPlayer2 = game.Players.LocalPlayer
			local Character = LocalPlayer2.Character

			if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
				return false
			end

			SetMagnetStatus("Patrolling - " .. tostring(targetPosition_p88.Island))
			pcall(function()
				_tp(targetPosition_p88.CFrame)
			end)

			local now = tick()

			while true do
				if _G.AutoMagnetToken then
					local magnetFindTargetResult_v732 = MagnetFindTarget()

					if magnetFindTargetResult_v732 then
						return magnetFindTargetResult_v732
					end

					local Character2 = LocalPlayer2.Character
					local HumanoidRootPart = Character2 and Character2:FindFirstChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return false
					end

					if not ((targetPosition_p88.CFrame.Position - HumanoidRootPart.Position).Magnitude <= 15) and not (tick() - now > 10) then
						task.wait(0.1)

						continue
					end

					break
				end

				break
			end

			if not _G.AutoMagnetToken then
				return false
			end

			SetMagnetStatus("Searching - " .. tostring(targetPosition_p88.Island))

			local now2 = tick()

			while _G.AutoMagnetToken and tick() - now2 < 1 do
				local magnetFindTargetResult_v736 = MagnetFindTarget()

				if magnetFindTargetResult_v736 then
					return magnetFindTargetResult_v736
				end

				task.wait(0.05)
			end

			local magnetFindTargetResult_v737 = MagnetFindTarget() or false

			return magnetFindTargetResult_v737
		end
	end

	return false
end

do
	task.spawn(function()
		local magnetEventSpawnRoute = {}
		local magnetEventSpawnIndex = 1
		local isEnabled_v740 = true

		while task.wait() do
			if _G.AutoMagnetToken then
				if isEnabled_v740 or #magnetEventSpawnRoute == 0 then
					magnetEventSpawnRoute = MagnetBuildPoints()

					if #magnetEventSpawnRoute == 0 then
						task.wait(5)

						continue
					end

					magnetEventSpawnIndex = _G.MagnetEventSpawnIndex or 1

					if magnetEventSpawnIndex > #magnetEventSpawnRoute then
						magnetEventSpawnIndex = 1
					end

					isEnabled_v740 = false
					_G.MagnetEventSpawnRoute = magnetEventSpawnRoute
				end

				local localValue741_v741 = magnetEventSpawnRoute[magnetEventSpawnIndex]

				if not localValue741_v741 then
					magnetEventSpawnIndex = 1
					localValue741_v741 = magnetEventSpawnRoute[magnetEventSpawnIndex]
				end

				local magnetTravelResult_v742 = MagnetTravel(localValue741_v741)

				if magnetTravelResult_v742 then
					SetMagnetStatus("Farming - " .. tostring(magnetTravelResult_v742.Name))

					while true do
						task.wait(0.1)

						if magnetTravelResult_v742.Parent and magnetTravelResult_v742:FindFirstChild("HumanoidRootPart") then
							_tp(magnetTravelResult_v742.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
							Attack.Kill(magnetTravelResult_v742, _G.AutoMagnetToken)

							if not _G.AutoMagnetToken or magnetTravelResult_v742.Humanoid.Health <= 0 or not magnetTravelResult_v742.Parent then
								break
							end
						else
							break
						end
					end

					magnetEventSpawnIndex += 1

					if magnetEventSpawnIndex > #magnetEventSpawnRoute then
						magnetEventSpawnIndex = 1
					end

					_G.MagnetEventSpawnIndex = magnetEventSpawnIndex
				else
					magnetEventSpawnIndex += 1

					if magnetEventSpawnIndex > #magnetEventSpawnRoute then
						magnetEventSpawnIndex = 1
					end

					_G.MagnetEventSpawnIndex = magnetEventSpawnIndex
					task.wait(0.2)
				end
			else
				SetMagnetStatus("Idle")
				_G.MagnetEventSpawnIndex = magnetEventSpawnIndex
				task.wait(1)
			end
		end
	end)
end

Spawn(function()
	while Wait(1) do
		if _G.AutoHopServer then
			local exitTo

			repeat
				pcall(function()
					if not _G.HopTimer then
						_G.HopTimer = tick()
					end

					if (_G.HopDelay or 1800) <= tick() - _G.HopTimer then
						_G.HopTimer = tick()

						if syn and syn.queue_on_teleport then
							syn.queue_on_teleport("loadstring(game:HttpGet('https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Chest'))()")
						end

						game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
					end
				end)
				exitTo = nil

				while Wait(1) do
					if _G.AutoHopServer then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)

do
	spawn(function()
		if wait(Sec) then
			repeat
				pcall(function()
					if Boud then
						local dataTable_t25 = {
							"HasBuso",
							"Buso"
						}

						if not plr.Character:FindFirstChild(dataTable_t25[1]) then
							replicated.Remotes.CommF_:InvokeServer(dataTable_t25[2])
						end
					end
				end)
			until not wait(Sec)
		end
	end)
end

spawn(function()
	while wait() do
		if getgenv().Observation then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Ken", true)
			end)
		end
	end
end)
spawn(function()
	while wait(0.2) do
		pcall(function()
			if _G.RaceClickAutov3 then
				repeat
					replicated.Remotes.CommE:FireServer("ActivateAbility")
					wait(30)
				until not _G.RaceClickAutov3
			end
		end)
	end
end)
spawn(function()
	while wait(0.2) do
		pcall(function()
			if _G.RaceClickAutov4 then
				if plr.Character:FindFirstChild("RaceEnergy") then
					if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
						Useskills("nil", "Y")
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.Safemode then
				if plr.Character.Humanoid.Health / plr.Character.Humanoid.MaxHealth * 100 < Num_self then
					shouldTween = true
					_tp(Root.CFrame * CFrame.new(0, 500, 0))
				else
					shouldTween = false
				end
			end
		end)
	end
end)

local dataTable_t26 = {
	"SlashHit",
	"CurvedRing",
	"SwordSlash",
	"SlashTail"
}

task.spawn(function()
	while task.wait(Sec) do
		if _G.DestroyHit then
			pcall(function()
				for _, child in pairs(workspace._WorldOrigin:GetChildren()) do
					if table.find(dataTable_t26, child.Name) then
						child:Destroy()
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if RDeath then
				if replicated.Effect.Container:FindFirstChild("Death") then
					replicated.Effect.Container.Death:Destroy()
				end

				if replicated.Effect.Container:FindFirstChild("Respawn") then
					replicated.Effect.Container.Respawn:Destroy()
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if RemoveDamage then
				replicated.Assets.GUI.DamageCounter.Enabled = false
				plr.PlayerGui.Notifications.Enabled = false
			else
				replicated.Assets.GUI.DamageCounter.Enabled = true
				plr.PlayerGui.Notifications.Enabled = true
			end
		end)
	end
end)
spawn(function()
	if wait() then
		repeat
			pcall(function()
				if getgenv().HopServerAdmin then
					for _, player in pairs(game.Players:GetPlayers()) do
						if table.find({
							"red_game43",
							"rip_indra",
							"Axiore",
							"Polkster",
							"wenlocktoad",
							"Daigrock",
							"toilamvidamme",
							"oofficialnoobie",
							"Uzoth",
							"Azarth",
							"arlthmetic",
							"Death_King",
							"Lunoven",
							"TheGreateAced",
							"rip_fud",
							"drip_mama",
							"layandikit12",
							"Hingoi"
						}, player.Name) then
							Hop()
						end
					end
				end
			end)
		until not wait()
	end
end)
spawn(function()
	pcall(function()
		game:GetService("RunService").Stepped:Connect(function()
			if getgenv().NoClip then
				for _, descendant in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("Part") then
						descendant.CanCollide = false
					end
				end
			end
		end)
	end)
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Melee then
				statsSetings("Melee", pSats)
			end
		end)
	end
end)
spawn(function()
	if wait(Sec) then
		repeat
			pcall(function()
				if _G.Auto_Sword then
					statsSetings("Sword", pSats)
				end
			end)
		until not wait(Sec)
	end
end)

do
	spawn(function()
		if wait(Sec) then
			repeat
				pcall(function()
					if _G.Auto_Gun then
						statsSetings("Gun", pSats)
					end
				end)
			until not wait(Sec)
		end
	end)
end

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.Auto_DevilFruit then
					statsSetings("Devil", pSats)
				end
			end)
		end
	end)
end

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.Auto_Defense then
					statsSetings("Defense", pSats)
				end
			end)
		end
	end)
end

task.spawn(function()
	while task.wait(2) do
		if _G.AutoBuyBait and _G.SelectedBait then
			pcall(function()
				replicated.Modules.Net["RF/Craft"]:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end
end)

do
	local FishReplicated = replicated:WaitForChild("FishReplicated", 10)
	local FishingRequest = FishReplicated and FishReplicated:WaitForChild("FishingRequest", 10)
	local Config = FishReplicated and require(FishReplicated.FishingClient.Config)
	local GetWaterHeightAtLocation = require(replicated.Util.GetWaterHeightAtLocation)
	local MaxLaunchDistance = Config and Config.Rod and Config.Rod.MaxLaunchDistance or 100
	local dataTable_t27 = {
		bite = false,
		biteAt = 0,
		casting = false,
		castAt = 0,
		blockedSince = nil
	}

	task.spawn(function()
		if not FishReplicated then
			return
		end

		local ok, result = pcall(function()
			return FishReplicated:WaitForChild("FishingRemote", 15)
		end)

		if ok and result then
			result.OnClientEvent:Connect(function(anonymousFunctionArgument1_p89, anonymousFunctionArgument2_p90)
				if anonymousFunctionArgument1_p89 ~= plr then
					return
				end

				if anonymousFunctionArgument2_p90 == "SpawnFishOnBob" then
					dataTable_t27.bite = true
					dataTable_t27.biteAt = tick()
				elseif anonymousFunctionArgument2_p90 == "ResetBiting" then
					dataTable_t27.bite = false
				elseif anonymousFunctionArgument2_p90 == "ReeledIn" then
					dataTable_t27.bite = false
					dataTable_t27.casting = false
				end
			end)
		end
	end)
	FindCastTarget = function(originPosition_p91, maxDistance_p92, filter_p93)
		local dataTable_t28 = {
			originPosition_p91,
			workspace.Characters,
			workspace.Enemies
		}
		local position_v761 = GetWaterHeightAtLocation(maxDistance_p92.Position)
		local attributeValue_v762 = (filter_p93:GetAttribute("MaxLaunchDistance") or MaxLaunchDistance) * 0.99751243781094523

		for _, v in ipairs({
			0,
			45,
			-45,
			90,
			-90,
			135,
			-135,
			180
		}) do
			local cFrame_v765 = CFrame.Angles(0, math.rad(v), 0) * maxDistance_p92.CFrame.LookVector
			local _, position_v767 = workspace:FindPartOnRayWithIgnoreList(Ray.new(originPosition_p91.Head.Position, cFrame_v765 * attributeValue_v762), dataTable_t28)
			local vector3_v768, vector3_v769 = workspace:FindPartOnRayWithIgnoreList(Ray.new(position_v767 + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)), dataTable_t28)

			if not vector3_v768 and not (vector3_v769.Y < position_v761) then
				continue
			end

			local vector3 = Vector3.new(position_v767.X, math.max(vector3_v769.Y, position_v761), position_v767.Z)

			if vector3_v768 and game:GetService("CollectionService"):HasTag(vector3_v768, Config.WATER_BODY_TAG) or vector3.Y <= position_v761 then
				maxDistance_p92.CFrame = CFrame.new(maxDistance_p92.Position, maxDistance_p92.Position + Vector3.new(cFrame_v765.X, 0, cFrame_v765.Z))

				return vector3
			end
		end

		local _, position_v772 = workspace:FindPartOnRayWithIgnoreList(Ray.new(originPosition_p91.Head.Position, maxDistance_p92.CFrame.LookVector * attributeValue_v762), dataTable_t28)

		return Vector3.new(position_v772.X, math.max(position_v772.Y, position_v761), position_v772.Z)
	end
	task.spawn(function()
		while task.wait(0.4) do
			if _G.AutoFishing then
				pcall(function()
					local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
					local Humanoid = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")

					if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
						return
					end

					local Tool = plr.Character:FindFirstChildOfClass("Tool")
					local _GSelectedRod = Tool and _G.SelectedRod and Tool.Name ~= _G.SelectedRod and plr.Backpack:FindFirstChild(_G.SelectedRod)

					if not Tool or not Tool:FindFirstChild("FishingRodData") or _GSelectedRod then
						local _GSelectedRod2 = _G.SelectedRod and plr.Backpack:FindFirstChild(_G.SelectedRod)

						if not _GSelectedRod2 then
							for _, child in ipairs(plr.Backpack:GetChildren()) do
								if child:IsA("Tool") and child:FindFirstChild("FishingRodData") then
									_GSelectedRod2 = child

									break
								end
							end
						end

						if _GSelectedRod2 then
							dataTable_t27.casting = false
							Humanoid:EquipTool(_GSelectedRod2)
							task.wait(0.6)
						end

						return
					end

					if dataTable_t27.bite or dataTable_t27.casting and Tool:GetAttribute("ServerState") == "Biting" then
						dataTable_t27.bite = false
						FishingRequest:InvokeServer("Catching", true)
						task.wait(_G.FishCatchDelay or math.random(35, 55) / 10)
						FishingRequest:InvokeServer("Catch", 1, 0, math.random(80, 95) / 100)
						dataTable_t27.casting = false
						task.wait(1)

						return
					end

					if dataTable_t27.casting then
						if tick() - dataTable_t27.castAt > 25 then
							pcall(function()
								FishingRequest:InvokeServer("ReeledIn")
							end)
							dataTable_t27.casting = false
						end

						return
					end

					local attribute = Tool:GetAttribute("State")
					local attribute2 = Tool:GetAttribute("ServerState")

					if (attribute == nil or attribute == "ReeledIn") and (attribute2 == nil or attribute2 == "ReeledIn") then
						dataTable_t27.blockedSince = nil
					else
						dataTable_t27.blockedSince = dataTable_t27.blockedSince or tick()

						if tick() - dataTable_t27.blockedSince < 15 then
							return
						end
					end

					local attribute3 = plr.Data.FishingData:GetAttribute("SelectedBait")

					if attribute3 == nil or attribute3 == "None" then
						return
					end

					local character_v783 = FindCastTarget(plr.Character, HumanoidRootPart, Tool)

					if not character_v783 then
						return
					end

					FishingRequest:InvokeServer("StartCasting")
					task.wait(0.2)

					local response, invokeServerResult_v785 = FishingRequest:InvokeServer("CastLineAtLocation", character_v783, 100, true)

					if response and not invokeServerResult_v785 then
						dataTable_t27.casting = true
						dataTable_t27.castAt = tick()
						dataTable_t27.blockedSince = nil
					end
				end)
			else
				dataTable_t27.casting = false
				dataTable_t27.bite = false
			end
		end
	end)
end

do
	HasQuest3 = function()
		local questDataActiveResult_v786 = QuestDataActive()

		if questDataActiveResult_v786 ~= nil then
			return questDataActiveResult_v786
		end

		local Quest = plr.PlayerGui:FindFirstChild("Quest") or plr.PlayerGui:FindFirstChild("QuestGui")

		if Quest then
			if Quest:FindFirstChild("Container") then
				if Quest.Container:FindFirstChild("QuestTitle") then
					return true
				end
			end
		end

		return false
	end
end

do
	task.spawn(function()
		while task.wait(1) do
			if _G.AutoFishingQuest then
				local exitTo

				repeat
					pcall(function()
						if not HasQuest3() then
							replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "Angler", "AskQuest")
						end
					end)
					exitTo = nil

					while task.wait(1) do
						if _G.AutoFishingQuest then
							exitTo = 1

							break
						end
					end
				until exitTo ~= 1

				return
			end
		end
	end)
end

task.spawn(function()
	while task.wait(5) do
		if _G.AutoQuestComplete then
			pcall(function()
				replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "FinishQuest")
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(5) do
		if _G.AutoSellFish then
			pcall(function()
				replicated.Modules.Net["RF/JobsRemoteFunction"]:InvokeServer("FishingNPC", "SellFish")
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(0.5) do
		if _G.AutoSkillZ then
			pcall(function()
				replicated.Modules.Net["RF/JobToolAbilities"]:InvokeServer("Z", true)
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.TravelDres and plr.Data.Level.Value >= 700 then
				if workspace.Map.Ice.Door.CanCollide == true and workspace.Map.Ice.Door.Transparency == 0 then
					replicated.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
					EquipWeapon("Key")

					while true do
						wait()
						_tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))

						if _G.TravelDres then
							if Root.Position == CFrame.new(1347.7124, 37.3751602, -1325.6488).Position then
								break
							end
						else
							break
						end
					end
				elseif workspace.Map.Ice.Door.CanCollide ~= false or workspace.Map.Ice.Door.Transparency ~= 1 then
					replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
				elseif Enemies:FindFirstChild("Ice Admiral") then
					for _, child in pairs(Enemies:GetChildren()) do
						if child.Name == "Ice Admiral" and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.Kill(child, _G.TravelDres)

								if _G.TravelDres == false then
									break
								elseif child.Humanoid.Health <= 0 then
									break
								end
							end

							replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
						end
					end
				else
					_tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.AutoZou and plr.Data.Level.Value >= 1500 then
				if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") ~= 3 then
					if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") ~= 0 then
						if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
							local Jeremy = GetConnectionEnemies("Jeremy")

							if Jeremy then
								while true do
									wait()
									Attack.Kill(Jeremy, _G.AutoZou)

									if Jeremy.Parent then
										if Jeremy.Humanoid.Health <= 0 or _G.AutoZou == false then
											break
										end
									else
										break
									end
								end
							else
								_tp(CFrame.new(2099.88159, 448.931, 648.997375))
							end
						elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
							while true do
								wait()
								_tp(CFrame.new(-1836, 11, 1714))

								if _G.AutoZou then
									if Root.Position == CFrame.new(-1836, 11, 1714).Position then
										break
									end
								else
									break
								end
							end

							if Root.CFrame == CFrame.new(-1836, 11, 1714) then
								notween(CFrame.new(-1836, 11, 1714))
							end

							notween(CFrame.new(-1850.49329, 13.1789551, 1750.89685))
							wait(0.1)
							notween(CFrame.new(-1858.87305, 19.3777466, 1712.01807))
							wait(0.1)
							notween(CFrame.new(-1803.94324, 16.5789185, 1750.89685))
							wait(0.1)
							notween(CFrame.new(-1858.55835, 16.8604317, 1724.79541))
							wait(0.1)
							notween(CFrame.new(-1869.54224, 15.987854, 1681.00659))
							wait(0.1)
							notween(CFrame.new(-1800.0979, 16.4978027, 1684.52368))
							wait(0.1)
							notween(CFrame.new(-1819.26343, 14.795166, 1717.90625))
							wait(0.1)
							notween(CFrame.new(-1813.51843, 14.8604736, 1724.79541))
						end
					elseif QuestHas("Swan Pirate") and QuestHas("50") and GuiShown("Quest") then
						local getConnectionEnemiesResult_v792 = GetConnectionEnemies("Swan Pirate")

						if getConnectionEnemiesResult_v792 then
							pcall(function()
								while true do
									wait()
									Attack.Kill(getConnectionEnemiesResult_v792, _G.AutoZou)

									if getConnectionEnemiesResult_v792.Parent then
										if getConnectionEnemiesResult_v792.Humanoid.Health <= 0 or _G.AutoZou == false or not GuiShown("Quest") then
											break
										end
									else
										break
									end
								end
							end)
						else
							_tp(CFrame.new(1057.92761, 137.614319, 1242.08069))
						end
					else
						_tp(CFrame.new(-456.28952, 73.0200958, 299.895966))
					end
				elseif replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
					if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
						TabelDevilFruitStore = {}
						TabelDevilFruitOpen = {}

						for _, v in pairs(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
							for k, loopIndex2_v2 in pairs(v) do
								if k == "Name" then
									table.insert(TabelDevilFruitStore, loopIndex2_v2)
								end
							end
						end

						local next_ = next
						local response, foundRemotes_v799 = game.ReplicatedStorage:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

						for _, v in next_, response, foundRemotes_v799 do
							if v.Price >= 1000000 then
								table.insert(TabelDevilFruitOpen, v.Name)
							end
						end

						for _, v in pairs(TabelDevilFruitOpen) do
							for _, loopIndex2_v2 in pairs(TabelDevilFruitStore) do
								if v == loopIndex2_v2 then
									if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
										if plr.Backpack:FindFirstChild(loopIndex2_v2) then
											replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
											replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
											replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
										else
											replicated.Remotes.CommF_:InvokeServer("F_", "LoadFruit", loopIndex2_v2)
										end
									end
								end
							end
						end

						replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
						replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
						replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
					end
				else
					replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")

					if replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 0 then
						local ripIndra = GetConnectionEnemies("rip_indra")

						if ripIndra then
							while true do
								wait()
								Attack.Kill(ripIndra, _G.AutoZou)

								if _G.AutoZou then
									if not ripIndra.Parent or ripIndra.Humanoid.Health <= 0 then
										break
									end
								else
									break
								end
							end

							Check = 2

							repeat
								wait()
								replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
							until Check == 1
						else
							replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Check")
							wait(0.1)
							replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Begin")
						end
					elseif replicated.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check") == 1 then
						replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
					else
						local getConnectionEnemiesResult_v807 = GetConnectionEnemies("Don Swan")

						if getConnectionEnemiesResult_v807 then
							while true do
								wait()
								Attack.Kill(getConnectionEnemiesResult_v807, _G.AutoZou)

								if _G.AutoZou then
									if not getConnectionEnemiesResult_v807.Parent or getConnectionEnemiesResult_v807.Humanoid.Health <= 0 then
										break
									end
								else
									break
								end
							end
						else
							while true do
								wait()
								_tp(CFrame.new(2288.802, 15.1870775, 863.034607))

								if _G.AutoZou then
									if Root.Position == CFrame.new(2288.802, 15.1870775, 863.034607).Position then
										break
									end
								else
									break
								end
							end

							if Root.CFrame == CFrame.new(2288.802, 15.1870775, 863.034607) then
								notween(CFrame.new(2288.802, 15.1870775, 863.034607))
							end
						end
					end
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.Auto_Tushita then
					if workspace.Map.Turtle:FindFirstChild("TushitaGate") then
						if GetBP("Holy Torch") then
							EquipWeapon("Holy Torch")
							task.wait(1)

							while true do
								task.wait()
								_tp(CFrame.new(-10752, 417, -9366))

								if _G.Auto_Tushita then
									if (CFrame.new(-10752, 417, -9366).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
										break
									end
								else
									break
								end
							end

							wait(0.7)

							while true do
								task.wait()
								_tp(CFrame.new(-11672, 334, -9474))

								if _G.Auto_Tushita then
									if (CFrame.new(-11672, 334, -9474).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
										break
									end
								else
									break
								end
							end

							wait(0.7)

							while true do
								task.wait()
								_tp(CFrame.new(-12132, 521, -10655))

								if _G.Auto_Tushita then
									if (CFrame.new(-12132, 521, -10655).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
										break
									end
								else
									break
								end
							end

							wait(0.7)

							while true do
								task.wait()
								_tp(CFrame.new(-13336, 486, -6985))

								if _G.Auto_Tushita then
									if (CFrame.new(-13336, 486, -6985).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
										break
									end
								else
									break
								end
							end

							wait(0.7)

							while true do
								task.wait()
								_tp(CFrame.new(-13489, 332, -7925))

								if _G.Auto_Tushita then
									if (CFrame.new(-13489, 332, -7925).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
										break
									end
								else
									break
								end
							end
						else
							_tp(CFrame.new(5148.03613, 162.352493, 910.548218))
							wait(0.7)
						end
					else
						local Longma = GetConnectionEnemies("Longma")

						if Longma then
							while true do
								task.wait()
								Attack.Kill(Longma, _G.Auto_Tushita)

								if Longma.Humanoid.Health <= 0 then
									break
								elseif not _G.Auto_Tushita or not Longma.Parent then
									break
								end
							end
						elseif replicated:FindFirstChild("Longma") then
							_tp(replicated:FindFirstChild("Longma").HumanoidRootPart.CFrame * CFrame.new(0, 40, 0))
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Yama then
				if replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") < 30 then
					_G.FarmEliteHunt = true
				elseif replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress") > 30 then
					_G.FarmEliteHunt = false

					if (workspace.Map.Waterfall.SealedKatana.Handle.Position - plr.Character.HumanoidRootPart.Position).Magnitude >= 20 then
						_tp(workspace.Map.Waterfall.SealedKatana.Handle.CFrame)

						local Ghost = GetConnectionEnemies("Ghost")

						if Ghost then
							while true do
								wait()
								Attack.Kill(Ghost, _G.Auto_Yama)

								if Ghost.Humanoid.Health <= 0 then
									break
								elseif not Ghost.Parent or not _G.Auto_Yama then
									break
								end
							end

							fireclickdetector(workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector)
						end
					end
				end
			end
		end)
	end
end)
task.spawn(function()
	while wait() do
		if _G.Auto_Soul_Guitar then
			pcall(function()
				local getConnectionEnemiesResult_v810 = GetConnectionEnemies("Living Zombie")

				if getConnectionEnemiesResult_v810 then
					getConnectionEnemiesResult_v810.HumanoidRootPart.CFrame = CFrame.new(-10138.3974609375, 138.6524658203125, 5902.89208984375)
					getConnectionEnemiesResult_v810.Head.CanCollide = false
					getConnectionEnemiesResult_v810.Humanoid.Sit = false
					getConnectionEnemiesResult_v810.HumanoidRootPart.CanCollide = false
					getConnectionEnemiesResult_v810.Humanoid.JumpPower = 0
					getConnectionEnemiesResult_v810.Humanoid.WalkSpeed = 0

					if getConnectionEnemiesResult_v810.Humanoid:FindFirstChild("Animator") then
						getConnectionEnemiesResult_v810.Humanoid:FindFirstChild("Animator"):Destroy()
					end
				end
			end)
		end
	end
end)

do
	getT = function(target_p94)
		local Rotation

		if target_p94 == 1 then
			Rotation = workspace.Map["Haunted Castle"].Tablet.Segment1.Line.Rotation
		elseif target_p94 == 3 then
			Rotation = workspace.Map["Haunted Castle"].Tablet.Segment3.Line.Rotation
		elseif target_p94 == 4 then
			Rotation = workspace.Map["Haunted Castle"].Tablet.Segment4.Line.Rotation
		elseif target_p94 == 7 then
			Rotation = workspace.Map["Haunted Castle"].Tablet.Segment7.Line.Rotation
		elseif target_p94 == 10 then
			Rotation = workspace.Map["Haunted Castle"].Tablet.Segment10.Line.Rotation
		end

		if Rotation then
			return Rotation.Z
		end
	end
end

do
	getRT = function(target_p95)
		local Rotation

		for _, child in pairs(workspace.Map["Haunted Castle"].Trophies.Quest:GetChildren()) do
			if target_p95 == 1 and child.Name == "Trophy1" and child:FindFirstChild("Handle") then
				Rotation = child.Handle.Rotation
			elseif target_p95 == 2 and child.Name == "Trophy2" and child:FindFirstChild("Handle") then
				Rotation = child.Handle.Rotation
			elseif target_p95 == 3 and child.Name == "Trophy3" and child:FindFirstChild("Handle") then
				Rotation = child.Handle.Rotation
			elseif target_p95 == 4 and child.Name == "Trophy4" and child:FindFirstChild("Handle") then
				Rotation = child.Handle.Rotation
			elseif target_p95 == 5 and child.Name == "Trophy5" and child:FindFirstChild("Handle") then
				Rotation = child.Handle.Rotation
			end

			if Rotation then
				return Rotation.Z
			end
		end
	end
end

GetFirePlacard = function(placardIndex_p96, indicatorName_p97)
	if tostring(workspace.Map["Haunted Castle"]["Placard" .. placardIndex_p96][indicatorName_p97].Indicator.BrickColor) ~= "Pearl" then
		fireclickdetector(workspace.Map["Haunted Castle"]["Placard" .. placardIndex_p96][indicatorName_p97].ClickDetector)
	end
end
spawn(function()
	repeat
		task.wait()
	until _G.Auto_Soul_Guitar

	while wait(Sec) do
		pcall(function()
			if _G.Auto_Soul_Guitar and World3 then
				replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
				replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)

				if replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check") == nil then
					_tp(CFrame.new(-8655.0166015625, 141.31669616699219, 6160.0224609375))
					replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
					replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
				elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Swamp == false then
					Quest1 = true
					Quest2 = false
					Quest3 = false
					Quest4 = false

					local getConnectionEnemiesResult_v815 = GetConnectionEnemies("Living Zombie")

					if getConnectionEnemiesResult_v815 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v815, _G.Auto_Soul_Guitar)

							if _G.Auto_Soul_Guitar then
								if getConnectionEnemiesResult_v815.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v815.Parent or workspace.Map["Haunted Castle"].SwampWater.Color ~= Color3.fromRGB(117, 0, 0) then
									break
								end
							else
								break
							end
						end
					else
						_tp(CFrame.new(-10170.7275390625, 138.6524658203125, 5934.26513671875))
					end
				elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Gravestones == false then
					Quest1 = false
					Quest2 = true
					Quest3 = false
					Quest4 = false
					GetFirePlacard("7", "Left")
					GetFirePlacard("6", "Left")
					GetFirePlacard("5", "Left")
					GetFirePlacard("4", "Right")
					GetFirePlacard("3", "Left")
					GetFirePlacard("2", "Right")
					GetFirePlacard("1", "Right")
				elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Ghost == false then
					replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
					replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost", true)
				elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Trophies == false then
					Quest1 = false
					Quest2 = false
					Quest3 = true
					Quest4 = false
					_tp(CFrame.new(-9532.8232421875, 6.4716677665710449, 6078.068359375))

					local localValue816_v816, localValue817_v817

					repeat
						wait()
						localValue817_v817 = getRT(1)
						localValue816_v816 = getT(1)

						if localValue817_v817 and localValue816_v816 then
							fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment1:FindFirstChild("ClickDetector"))
						end
					until localValue817_v817 == localValue816_v816

					local localValue818_v818, localValue819_v819

					repeat
						wait()
						localValue819_v819 = getRT(2)
						localValue818_v818 = getT(3)

						if localValue819_v819 and localValue818_v818 then
							fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment3:FindFirstChild("ClickDetector"))
						end
					until localValue819_v819 == localValue818_v818

					local localValue820_v820, localValue821_v821

					repeat
						wait()
						localValue821_v821 = getRT(3)
						localValue820_v820 = getT(4)

						if localValue821_v821 and localValue820_v820 then
							fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment4:FindFirstChild("ClickDetector"))
						end
					until localValue821_v821 == localValue820_v820

					local localValue822_v822, localValue823_v823

					repeat
						wait()
						localValue823_v823 = getRT(4)
						localValue822_v822 = getT(7)

						if localValue823_v823 and localValue822_v822 then
							fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment7:FindFirstChild("ClickDetector"))
						end
					until localValue823_v823 == localValue822_v822

					local localValue824_v824, localValue825_v825

					repeat
						wait()
						localValue825_v825 = getRT(5)
						localValue824_v824 = getT(10)

						if localValue825_v825 and localValue824_v824 then
							fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment10:FindFirstChild("ClickDetector"))
						end
					until localValue825_v825 == localValue824_v824

					while true do
						wait()
						fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment2:FindFirstChild("ClickDetector"))
						fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment5:FindFirstChild("ClickDetector"))
						fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment6:FindFirstChild("ClickDetector"))
						fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment8:FindFirstChild("ClickDetector"))
						fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment9:FindFirstChild("ClickDetector"))

						if workspace.Map["Haunted Castle"].Tablet.Segment2.Line.Rotation.Z == 0 then
							break
						elseif workspace.Map["Haunted Castle"].Tablet.Segment5.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment6.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment8.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment9.Line.Rotation.Z == 0 then
							break
						end
					end
				elseif replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check").Pipes == false then
					Quest1 = false
					Quest2 = false
					Quest3 = false
					Quest4 = true
					_tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.CFrame)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.ClickDetector)
					_tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.CFrame)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
					_tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.CFrame)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
					_tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.CFrame)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.ClickDetector)
					_tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.CFrame)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
					fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
				end
			end
		end)
	end
end)
spawn(function()
	if wait(Sec) then
		repeat
			pcall(function()
				if _G.AutoMatSoul then
					if GetWP("Skull Guitar") == false then
						if GetM("Bones") >= 500 and GetM("Ectoplasm") >= 250 and GetM("Dark Fragment") >= 1 then
							replicated.Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
						elseif not (GetM("Ectoplasm") <= 250) then
							if GetM("Dark Fragment") < 1 then
								if _G.AutoMatSoul and World2 then
									local Darkbeard = GetConnectionEnemies("Darkbeard")

									if Darkbeard then
										repeat
											task.wait()
											Attack.Kill(Darkbeard, _G.AutoMatSoul)
										until not _G.AutoMatSoul or Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent

										if not GetConnectionEnemies("Darkbeard") then
											Hop()
										end
									else
										_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))

										if not GetConnectionEnemies("Darkbeard") then
											Hop()
										end
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")

									if not GetConnectionEnemies("Darkbeard") then
										Hop()
									end
								end
							elseif GetM("Bones") <= 500 then
								if _G.AutoMatSoul and World3 then
									local getConnectionEnemiesResult_v827 = GetConnectionEnemies({
										"Reborn Skeleton",
										"Living Zombie",
										"Demonic Soul",
										"Posessed Mummy"
									})

									if getConnectionEnemiesResult_v827 then
										while true do
											task.wait()
											Attack.Kill(getConnectionEnemiesResult_v827, _G.AutoMatSoul)

											if _G.AutoMatSoul then
												if getConnectionEnemiesResult_v827.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v827.Parent or getConnectionEnemiesResult_v827.Humanoid.Health <= 0 then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(-9504.8564453125, 172.14292907714844, 6057.259765625))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelZou")
								end
							end
						elseif _G.AutoMatSoul and World2 then
							local getConnectionEnemiesResult_v828 = GetConnectionEnemies({
								"Ship Deckhand",
								"Ship Engineer",
								"Ship Steward",
								"Ship Officer",
								"Arctic Warrior"
							})

							if getConnectionEnemiesResult_v828 then
								while true do
									task.wait()
									Attack.Kill(getConnectionEnemiesResult_v828, _G.AutoMatSoul)

									if _G.AutoMatSoul then
										if not getConnectionEnemiesResult_v828.Parent or getConnectionEnemiesResult_v828.Humanoid.Health <= 0 then
											break
										end
									else
										break
									end
								end
							else
								replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
							end
						else
							replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
						end
					end
				end
			end)
		until not wait(Sec)
	end
end)
spawn(function()
	if wait(Sec) then
		repeat
			pcall(function()
				if _G.CDK then
					if tick() - (getgenv().LastCDKBossKick or 0) > 3 then
						getgenv().LastCDKBossKick = tick()
						replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good")
						replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Evil")
						replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Boss")
					end

					local getConnectionEnemiesResult_v829 = GetConnectionEnemies("Cursed Skeleton Boss")

					if getConnectionEnemiesResult_v829 then
						repeat
							wait()

							if plr.Character:FindFirstChild("Yama") then
								EquipWeapon("Yama")
								_tp(getConnectionEnemiesResult_v829.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))

								if not _G.CDK or not getConnectionEnemiesResult_v829.Parent or getConnectionEnemiesResult_v829.Humanoid.Health <= 0 then
									break
								end
							end

							if plr.Backpack:FindFirstChild("Yama") then
								EquipWeapon("Yama")
							elseif plr.Character:FindFirstChild("Tushita") then
								EquipWeapon("Tushita")
								_tp(getConnectionEnemiesResult_v829.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))

								if not _G.CDK or not getConnectionEnemiesResult_v829.Parent or getConnectionEnemiesResult_v829.Humanoid.Health <= 0 then
									break
								end
							elseif plr.Backpack:FindFirstChild("Tushita") then
								EquipWeapon("Tushita")
							end

							_tp(getConnectionEnemiesResult_v829.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0))
						until not _G.CDK or not getConnectionEnemiesResult_v829.Parent or getConnectionEnemiesResult_v829.Humanoid.Health <= 0
					else
						_tp(CFrame.new(-12318.193359375, 601.95184326171875, -6538.662109375))
						wait(0.5)
						_tp(workspace.Map.Turtle.Cursed.BossDoor.CFrame)
					end
				end
			end)
		until not wait(Sec)
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.CDK_YM and CDKEnsureDoor() then
				if CDKProgress().Finished == nil then
					replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
					replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
				elseif CDKProgress().Finished == false then
					if tonumber(CDKProgress().Evil) == -3 then
						QuestYama_1 = true
						QuestYama_2 = false
						QuestYama_3 = false

						repeat
							task.wait()

							if not workspace.Enemies:FindFirstChild("Forest Pirate") then
								_tp(CFrame.new(-13223.521484375, 428.19381713867188, -7766.06787109375))
							elseif GetConnectionEnemies("Forest Pirate") then
								_tp(workspace.Enemies:FindFirstChild("Forest Pirate").HumanoidRootPart.CFrame)
							end
						until not (tonumber(CDKProgress().Evil) ~= 1 and _G.CDK_YM)
					elseif tonumber(CDKProgress().Evil) == -4 then
						QuestYama_1 = false
						QuestYama_2 = true
						QuestYama_3 = false

						for _, child in pairs(game:GetService("Players").LocalPlayer.QuestHaze:GetChildren()) do
							for k, v in pairs(PosMsList) do
								if string.find(k, child.Name) then
									if child.Value > 0 then
										if (v.Position - Root.Position).Magnitude <= 1000 then
											if workspace.Enemies:FindFirstChild(k) then
												for _, child2 in pairs(workspace.Enemies:GetChildren()) do
													if child2:FindFirstChild("HumanoidRootPart") and child2:FindFirstChild("Humanoid") and child2:FindFirstChild("Humanoid").Health > 0 and child2:FindFirstChild("HazeESP") then
														while true do
															wait()
															Attack.Kill(child2, _G.CDK_YM)

															if _G.CDK_YM then
																if tonumber(CDKProgress().Evil) == 2 or not child2:FindFirstChild("HazeESP") or child2.Humanoid.Health <= 0 then
																	break
																end
															else
																break
															end
														end
													end
												end

												continue
											end
										end

										_tp(v)
									end
								end
							end
						end
					elseif tonumber(CDKProgress().Evil) == -5 then
						QuestYama_1 = false
						QuestYama_2 = false
						QuestYama_3 = true

						if workspace.Map:FindFirstChild("HellDimension") and (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000 then
							for k in pairs(workspace.Map.HellDimension.Exit:GetChildren()) do
								if tonumber(k) == 2 then
									while true do
										task.wait()
										Root.CFrame = workspace.Map.HellDimension.Exit.CFrame

										if _G.CDK_YM then
											if tonumber(CDKProgress().Evil) == 3 then
												break
											end
										else
											break
										end
									end
								end
							end

							EquipWeapon(_G.SelectWeapon)

							if tonumber(CDKProgress().Evil) ~= 3 then
								repeat
									task.wait()

									repeat
										task.wait()
										_tp(workspace.Map.HellDimension.Torch1.Particles.CFrame)

										for _, descendant in pairs(workspace.Map.HellDimension:GetDescendants()) do
											if descendant:IsA("ProximityPrompt") then
												fireproximityprompt(descendant)
											end
										end
									until (workspace.Map.HellDimension.Torch1.Particles.Position - Root.Position).Magnitude < 5

									wait(2)
									_G.T1Yama = true
								until not _G.CDK_YM or _G.T1Yama or tonumber(CDKProgress().Evil) == 3

								repeat
									task.wait()

									repeat
										task.wait()
										_tp(workspace.Map.HellDimension.Torch2.Particles.CFrame)

										for _, descendant in pairs(workspace.Map.HellDimension:GetDescendants()) do
											if descendant:IsA("ProximityPrompt") then
												fireproximityprompt(descendant)
											end
										end
									until (workspace.Map.HellDimension.Torch2.Particles.Position - Root.Position).Magnitude < 5

									wait(2)
									_G.T2Yama = true
								until _G.T2Yama or _G.CDK_YM == false or tonumber(CDKProgress().Evil) == 3

								repeat
									wait()

									repeat
										task.wait()
										_tp(workspace.Map.HellDimension.Torch3.Particles.CFrame)

										for _, descendant in pairs(workspace.Map.HellDimension:GetDescendants()) do
											if descendant:IsA("ProximityPrompt") then
												fireproximityprompt(descendant)
											end
										end
									until (workspace.Map.HellDimension.Torch3.Particles.Position - Root.Position).Magnitude < 5

									wait(2)
									_G.T3Yama = true
								until _G.T3Yama or _G.CDK_YM == false or tonumber(CDKProgress().Evil) == 3
							end

							for _, child in pairs(workspace.Enemies:GetChildren()) do
								if (child:FindFirstChild("HumanoidRootPart").Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 300 and child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child:FindFirstChild("Humanoid").Health > 0 then
									while true do
										task.wait()
										Attack.Kill(child, _G.CDK_YM)

										if _G.CDK_YM then
											if child.Humanoid.Health <= 0 or not child.Parent or tonumber(CDKProgress().Evil) == 3 then
												break
											end
										else
											break
										end
									end
								end
							end
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.CDK_YM and tonumber(CDKProgress().Evil) == -5 then
				if not workspace.Map:FindFirstChild("HellDimension") or (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude > 1000 then
					local getConnectionEnemiesResult_v845 = GetConnectionEnemies("Soul Reaper")

					if getConnectionEnemiesResult_v845 then
						while true do
							task.wait()
							_tp(getConnectionEnemiesResult_v845.HumanoidRootPart.CFrame)

							if not (getConnectionEnemiesResult_v845.Humanoid.Health <= 0) and _G.CDK_YM and getConnectionEnemiesResult_v845.Parent and tonumber(CDKProgress().Evil) ~= 3 then
								if workspace.Map:FindFirstChild("HellDimension") and (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000 then
									break
								end
							else
								break
							end
						end
					else
						local ok5 = plr.Backpack:FindFirstChild("Hallow Essence")

						if not ok5 then
							ok5 = not not plr.Character:FindFirstChild("Hallow Essence")
						end

						if ok5 then
							repeat
								_tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
								task.wait()
							until (CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125).Position - Root.Position).Magnitude <= 8

							EquipWeapon("Hallow Essence")
						else
							local ok4 = not replicated:FindFirstChild("Soul Reaper")

							if not ok4 then
								ok4 = not (replicated:FindFirstChild("Soul Reaper").Humanoid.Health > 0)
							end

							if ok4 then
								if replicated.Remotes.CommF_:InvokeServer("Bones", "Check") < 50 then
									if workspace.Enemies:FindFirstChild("Soul Reaper") then
										replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)

										return
									end

									if replicated:FindFirstChild("Soul Reaper") then
										replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)

										return
									end

									if workspace.Map:FindFirstChild("HellDimension") then
										replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)

										return
									end

									local ok = workspace.Enemies:FindFirstChild("Reborn Skeleton")

									if not ok then
										ok = workspace.Enemies:FindFirstChild("Living Zombie")
									end

									local ok2 = ok

									if not ok2 then
										ok2 = workspace.Enemies:FindFirstChild("Demonic Soul")
									end

									local ok3 = ok2

									if not ok3 then
										ok3 = not not workspace.Enemies:FindFirstChild("Posessed Mummy")
									end

									if ok3 then
										for _, child in pairs(workspace.Enemies:GetChildren()) do
											if (child.Name == "Reborn Skeleton" or child.Name == "Living Zombie" or child.Name == "Demonic Soul" or child.Name == "Posessed Mummy") and child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child:FindFirstChild("Humanoid").Health > 0 then
												while true do
													task.wait()
													Attack.Kill(child, _G.CDK_YM)

													if _G.CDK_YM then
														if child.Humanoid.Health <= 0 or not child.Parent then
															break
														end
													else
														break
													end
												end
											end
										end
									else
										_tp(CFrame.new(-9515.2255859375, 164.0062255859375, 5785.38330078125))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
								end
							else
								_tp(replicated:FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame)
							end
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.CDK_TS and CDKEnsureDoor() then
				if CDKProgress().Finished == nil then
					replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
				elseif CDKProgress().Finished == false then
					if tonumber(CDKProgress().Good) == -3 then
						QuestTushita_1 = true
						QuestTushita_2 = false
						QuestTushita_3 = false

						while true do
							wait()
							_tp(CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875))

							if (CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3 then
								break
							elseif not _G.CDK_TS or tonumber(CDKProgress().Good) == 1 then
								break
							end
						end

						if (CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
							wait(0.7)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
							wait(0.5)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
						end

						wait(1)

						while true do
							wait()
							_tp(CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125))

							if (CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3 then
								break
							elseif not _G.CDK_TS or tonumber(CDKProgress().Good) == 1 then
								break
							end
						end

						if (CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
							wait(0.7)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
							wait(0.5)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
						end

						wait(1)

						while true do
							wait()
							_tp(CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625))

							if (CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3 then
								break
							elseif not _G.CDK_TS or tonumber(CDKProgress().Good) == 1 then
								break
							end
						end

						if (CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625).Position - game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
							wait(0.7)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"), "Check")
							wait(0.5)
							replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
						end

						wait(1)
					elseif tonumber(CDKProgress().Good) == -4 then
						QuestTushita_1 = false
						QuestTushita_2 = true
						QuestTushita_3 = false

						while true do
							wait()
							_G.AutoRaidCastle = true

							if _G.CDK_TS then
								if tonumber(CDKProgress().Good) == 2 then
									break
								end
							else
								break
							end
						end

						_G.AutoRaidCastle = false
					elseif tonumber(CDKProgress().Good) == -5 then
						QuestTushita_1 = false
						QuestTushita_2 = false
						QuestTushita_3 = true

						if workspace.Enemies:FindFirstChild("Cake Queen") then
							for _, child in pairs(workspace.Enemies:GetChildren()) do
								if child.Name == "Cake Queen" and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
									while true do
										wait()
										Attack.Kill(child, _G.CDK_TS)

										if _G.CDK_TS then
											if not child.Parent or child.Humanoid.Health <= 0 or tonumber(CDKProgress().Good) == 3 then
												break
											end
										else
											break
										end
									end
								end
							end
						else
							local ok = not replicated:FindFirstChild("Cake Queen")

							if not ok then
								ok = not (replicated:FindFirstChild("Cake Queen").Humanoid.Health > 0)
							end

							if ok then
								if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - workspace.Map.HeavenlyDimension.Spawn.Position).Magnitude <= 1000 then
									for k in pairs(workspace.Map.HeavenlyDimension.Exit:GetChildren()) do
										Ex = k
									end

									if Ex == 2 then
										while true do
											wait()
											game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Map.HeavenlyDimension.Exit.CFrame

											if _G.CDK_TS then
												if tonumber(CDKProgress().Good) == 3 then
													break
												end
											else
												break
											end
										end
									end

									repeat
										wait()

										repeat
											wait()
											_tp(CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625))

											for _, descendant in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
												if descendant:IsA("ProximityPrompt") then
													fireproximityprompt(descendant)
												end
											end
										until (CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

										wait(2)
										_G.DoneT1 = true
									until not _G.CDK_TS or _G.DoneT1

									repeat
										wait()

										repeat
											wait()
											_tp(CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875))

											for _, descendant in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
												if descendant:IsA("ProximityPrompt") then
													fireproximityprompt(descendant)
												end
											end
										until (CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

										wait(2)
										_G.DoneT2 = true
									until _G.DoneT2 or _G.CDK_TS == false

									repeat
										wait()

										repeat
											task.wait()
											_tp(CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375))

											for _, descendant in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
												if descendant:IsA("ProximityPrompt") then
													fireproximityprompt(descendant)
												end
											end
										until (CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5

										wait(2)
										_G.DoneT3 = true
									until _G.DoneT3 or _G.CDK_TS == false

									for _, child in pairs(workspace.Enemies:GetChildren()) do
										if (child:FindFirstChild("HumanoidRootPart").Position - CFrame.new(-22695.7012, 5270.93652, 3814.42847, 0.11794927, 3.32185834e-08, 0.99301964, -8.73070718e-08, 1, -2.30819008e-08, -0.99301964, -8.3975138e-08, 0.11794927).Position).Magnitude <= 300 and child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child:FindFirstChild("Humanoid").Health > 0 then
											while true do
												wait()
												Attack.Kill(child, _G.CDK_TS)

												if _G.CDK_TS then
													if child.Humanoid.Health <= 0 or not child.Parent then
														break
													end
												else
													break
												end
											end
										end
									end
								end
							else
								_tp(replicated:FindFirstChild("Cake Queen").HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
							end
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Tp_LgS then
			pcall(function()
				local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				local localValue866_v866
				local localValue867_v867

				for _, v in ipairs({
					workspace:FindFirstChild("NPCs"),
					replicated:FindFirstChild("NPCs")
				}) do
					if v then
						for _, child in ipairs(v:GetChildren()) do
							if string.find(child.Name, "Legendary Sword Dealer", 1, true) then
								local ok, result = pcall(function()
									return child:GetPivot()
								end)

								if ok then
									local Magnitude = (result.Position - HumanoidRootPart.Position).Magnitude

									if not localValue867_v867 or Magnitude < localValue867_v867 then
										localValue866_v866 = result
										localValue867_v867 = Magnitude
									end
								end
							end
						end
					end
				end

				if localValue866_v866 then
					_tp(localValue866_v866)
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.AutoPole then
			pcall(function()
				local getConnectionEnemiesResult_v875 = GetConnectionEnemies("Thunder God")

				if getConnectionEnemiesResult_v875 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v875, _G.AutoPole)

						if _G.AutoPole then
							if not getConnectionEnemiesResult_v875.Parent or getConnectionEnemiesResult_v875.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					_tp(CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.AutoPoleV2 then
				if not GetBP("Pole (1st Form)") then
					replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (1st Form)")
				end

				if not GetBP("Pole (2nd Form)") then
					replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (2nd Form)")
				end

				if GetBP("Pole (1st Form)") and GetBP("Pole (1st Form)").Level.Value <= 179 then
					_G.Level = true
				elseif GetBP("Pole (1st Form)") and GetBP("Pole (1st Form)").Level.Value >= 180 then
					_G.Level = false
				end

				if not GetBP("Rumble Fruit") then
					return
				end

				local ok2 = not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("Z")

				if not ok2 then
					ok2 = not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("X")
				end

				local ok3 = ok2

				if not ok3 then
					ok3 = not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("C")
				end

				local ok4 = ok3

				if not ok4 then
					ok4 = not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("V")
				end

				local ok5 = ok4

				if not ok5 then
					ok5 = not GetBP("Rumble Fruit").AwakenedMoves:FindFirstChild("F")
				end

				if ok5 then
					local ok = replicated.Remotes.CommF_:InvokeServer("Awakener", "Check") == nil

					if not ok then
						ok = replicated.Remotes.CommF_:InvokeServer("Awakener", "Check") == 0
					end

					if ok then
						_G.SelectChip = "Rumble"

						local response = replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)

						if response then
							response:Stop()
						end

						_G.Raiding = true
						_G.Auto_Awakener = true
					end
				else
					_G.SelectChip = nil
					_G.Raiding = false
					_G.Auto_Awakener = false

					if plr.Data.Fragments.Value >= 5000 then
						replicated.Remotes.CommF_:InvokeServer("Thunder God", "Talk")
						wait(Sec)
						replicated.Remotes.CommF_:InvokeServer("Thunder God", "Sure")
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(0.2) do
		pcall(function()
			if _G.AutoSaw then
				local getConnectionEnemiesResult_v882 = GetConnectionEnemies("The Saw")

				if getConnectionEnemiesResult_v882 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v882, _G.AutoSaw)

						if _G.AutoSaw == false then
							break
						elseif getConnectionEnemiesResult_v882.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906))
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(0.2) do
			pcall(function()
				if _G.AutoSaber and plr.Data.Level.Value >= 200 then
					if not plr.Backpack:FindFirstChild("Saber") then
						if not plr.Character:FindFirstChild("Saber") then
							if workspace.Map.Jungle.Final.Part.Transparency ~= 0 then
								local ok = workspace.Enemies:FindFirstChild("Saber Expert")

								if not ok then
									ok = not not replicated:FindFirstChild("Saber Expert")
								end

								if ok then
									for _, child in pairs(workspace.Enemies:GetChildren()) do
										if child.Name == "Saber Expert" and Attack.Alive(child) then
											while true do
												task.wait()
												Attack.Kill(child, _G.AutoSaber)

												if child.Humanoid.Health <= 0 then
													break
												elseif _G.AutoSaber == false then
													break
												end
											end

											if child.Humanoid.Health <= 0 then
												replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
											end
										end
									end
								else
									_tp(CFrame.new(-1401.85046, 29.9773273, 8.81916237, 0.85820812, 8.76083845e-08, 0.513301849, -8.55007443e-08, 1, -2.77243419e-08, -0.513301849, -2.00944328e-08, 0.85820812))
								end
							elseif workspace.Map.Jungle.QuestPlates.Door.Transparency ~= 0 then
								if workspace.Map.Desert.Burn.Part.Transparency ~= 0 then
									if replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan") ~= 0 then
										replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "GetCup")
										wait(0.5)
										EquipWeapon("Cup")
										wait(0.5)
										replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "FillCup", plr.Character.Cup)
										wait(Sec)
										replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
									elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == nil then
										replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
									elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 0 then
										local ok2 = workspace.Enemies:FindFirstChild("Mob Leader")

										if not ok2 then
											ok2 = not not replicated:FindFirstChild("Mob Leader")
										end

										if ok2 then
											_tp(CFrame.new(-2967.59521, -4.91089821, 5328.70703, 0.342208564, -0.0227849055, 0.939347804, 0.0251603816, 0.999569714, 0.0150796166, -0.939287126, 0.0184739735, 0.342634559))

											for _, child in pairs(workspace.Enemies:GetChildren()) do
												if child.Name == "Mob Leader" and Attack.Alive(child) then
													while true do
														task.wait()
														Attack.Kill(child, _G.AutoSaber)

														if child.Humanoid.Health <= 0 then
															break
														elseif _G.AutoSaber == false then
															break
														end
													end
												end
											end
										end
									elseif replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon") == 1 then
										replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
										EquipWeapon("Relic")
										_tp(CFrame.new(-1404.91504, 29.9773273, 3.80598116, 0.876514494, 5.66906877e-09, 0.481375456, 2.53851997e-08, 1, -5.79995607e-08, -0.481375456, 6.30572643e-08, 0.876514494))
									end
								elseif plr.Backpack:FindFirstChild("Torch") then
									EquipWeapon("Torch")
									firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
									firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
									_tp(CFrame.new(1114.61475, 5.04679728, 4350.22803, -0.648466587, -1.28799094e-09, 0.761243105, -5.70652914e-10, 1, 1.20584542e-09, -0.761243105, 3.47544882e-10, -0.648466587))

									return
								elseif plr.Character:FindFirstChild("Torch") then
									EquipWeapon("Torch")
									firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
									firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
									_tp(CFrame.new(1114.61475, 5.04679728, 4350.22803, -0.648466587, -1.28799094e-09, 0.761243105, -5.70652914e-10, 1, 1.20584542e-09, -0.761243105, 3.47544882e-10, -0.648466587))
								else
									_tp(CFrame.new(-1610.00757, 11.5049858, 164.001587, 0.984807551, -0.167722285, -0.0449818149, 0.17364943, 0.951244235, 0.254912198, 3.42372805e-05, -0.258850515, 0.965917408))
								end
							elseif (CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 100 then
								_tp(plr.Character.HumanoidRootPart.CFrame)
								wait(0.5)
								plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate1.Button.CFrame
								wait(0.5)
								plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate2.Button.CFrame
								wait(0.5)
								plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate3.Button.CFrame
								wait(0.5)
								plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate4.Button.CFrame
								wait(0.5)
								plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate5.Button.CFrame
								wait(0.5)
							else
								_tp(CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279))
							end
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(0.2) do
		if _G.AutoColShad then
			pcall(function()
				local Cyborg = GetConnectionEnemies("Cyborg")

				if Cyborg then
					while true do
						task.wait()
						Attack.Kill(Cyborg, _G.AutoColShad)

						if _G.AutoColShad == false then
							break
						elseif not Cyborg.Parent or Cyborg.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813))
				end
			end)
		end
	end
end)

do
	spawn(function()
		while task.wait(Sec) do
			pcall(function()
				if _G.AutoGetUsoap then
					local children_v890, children_v891, children_v892 = pairs(workspace.Characters:GetChildren())
					local geniterResult_v893 = geniter(children_v890, children_v891, children_v892)
					local exitTo
					local localValue895_v895

					while true do
						local packedResults_v896 = table.pack(geniterResult_v893())

						if packedResults_v896[1] then
							localValue895_v895 = packedResults_v896[3]

							if localValue895_v895.Name ~= plr.Name and localValue895_v895.Humanoid.Health > 0 then
								exitTo = 1

								break
							end
						else
							break
						end
					end

					if exitTo == 1 then
						while true do
							if localValue895_v895:FindFirstChild("HumanoidRootPart") and localValue895_v895.Parent and (Root.Position - localValue895_v895.HumanoidRootPart.Position).Magnitude <= 230 then
								local exitTo2

								while true do
									task.wait()
									EquipWeapon(_G.SelectWeapon)
									_tp(localValue895_v895.HumanoidRootPart.CFrame * CFrame.new(1, 1, 2))

									if _G.AutoGetUsoap == false or localValue895_v895.Humanoid.Health <= 0 or not localValue895_v895.Parent then
										break
									elseif not localValue895_v895:FindFirstChild("HumanoidRootPart") or not localValue895_v895:FindFirstChild("Humanoid") then
										exitTo2 = 1

										break
									end
								end

								if exitTo2 == 1 then
									while true do
										local packedResults_v898 = table.pack(geniterResult_v893())

										if packedResults_v898[1] then
											localValue895_v895 = packedResults_v898[3]

											if localValue895_v895.Name ~= plr.Name and localValue895_v895.Humanoid.Health > 0 then
												break
											end
										else
											return
										end
									end

									continue
								end

								local exitTo3

								while true do
									local packedResults_v900 = table.pack(geniterResult_v893())

									if packedResults_v900[1] then
										localValue895_v895 = packedResults_v900[3]

										if localValue895_v895.Name ~= plr.Name and localValue895_v895.Humanoid.Health > 0 then
											exitTo3 = 1

											break
										end
									else
										break
									end
								end

								if exitTo3 ~= 1 then
									break
								end
							else
								local exitTo4

								while true do
									local packedResults_v902 = table.pack(geniterResult_v893())

									if packedResults_v902[1] then
										localValue895_v895 = packedResults_v902[3]

										if localValue895_v895.Name ~= plr.Name and localValue895_v895.Humanoid.Health > 0 then
											exitTo4 = 1

											break
										end
									else
										break
									end
								end

								if exitTo4 ~= 1 then
									break
								end
							end
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.Greybeard then
			pcall(function()
				if GetWP("Bisento") then
					if not GetWP("Bisento") then
						return
					end

					replicated.Remotes.CommF_:InvokeServer("LoadItem", "Bisento")

					local Greybeard = GetConnectionEnemies("Greybeard")

					if Greybeard then
						while true do
							wait()
							Attack.Kill(Greybeard, _G.Greybeard)

							if _G.Greybeard == false then
								break
							elseif not Greybeard.Parent or Greybeard.Humanoid.Health <= 0 then
								break
							end
						end

						return
					end

					_tp(CFrame.new(-5023.38330078125, 28.652032852172852, 4332.3818359375))
				else
					replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
				end
			end)
		end
	end
end)

do
	spawn(function()
		while wait(0.1) do
			if _G.WardenBoss then
				pcall(function()
					local getConnectionEnemiesResult_v904 = GetConnectionEnemies("Chief Warden")

					if getConnectionEnemiesResult_v904 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v904, _G.WardenBoss)

							if _G.WardenBoss == false then
								break
							elseif not getConnectionEnemiesResult_v904.Parent or getConnectionEnemiesResult_v904.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939))
					end
				end)
			end
		end
	end)
end

do
	spawn(function()
		while wait(0.1) do
			if _G.MarinesCoat then
				pcall(function()
					local getConnectionEnemiesResult_v905 = GetConnectionEnemies("Vice Admiral")

					if getConnectionEnemiesResult_v905 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v905, _G.MarinesCoat)

							if _G.MarinesCoat == false then
								break
							elseif not getConnectionEnemiesResult_v905.Parent or getConnectionEnemiesResult_v905.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375))
					end
				end)
			end
		end
	end)
end

spawn(function()
	while wait(0.1) do
		if _G.SwanCoat then
			local exitTo

			repeat
				pcall(function()
					local Swan = GetConnectionEnemies("Swan")

					if Swan then
						while true do
							wait()
							Attack.Kill(Swan, _G.SwanCoat)

							if _G.SwanCoat == false then
								break
							elseif not Swan.Parent or Swan.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812))
					end
				end)
				exitTo = nil

				while wait(0.1) do
					if _G.SwanCoat then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
spawn(function()
	pcall(function()
		while wait(0.1) do
			if _G.IceBossRen then
				local getConnectionEnemiesResult_v908 = GetConnectionEnemies("Awakened Ice Admiral")

				if getConnectionEnemiesResult_v908 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v908, _G.IceBossRen)

						if _G.IceBossRen == false then
							break
						elseif not getConnectionEnemiesResult_v908.Parent or getConnectionEnemiesResult_v908.Humanoid.Health <= 0 then
							break
						end
					end
				else
					local exitTo

					repeat
						_tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
						exitTo = nil

						while wait(0.1) do
							if _G.IceBossRen then
								local getConnectionEnemiesResult_v910 = GetConnectionEnemies("Awakened Ice Admiral")

								if not getConnectionEnemiesResult_v910 then
									exitTo = 1

									break
								end

								while true do
									task.wait()
									Attack.Kill(getConnectionEnemiesResult_v910, _G.IceBossRen)

									if _G.IceBossRen == false then
										break
									elseif not getConnectionEnemiesResult_v910.Parent or getConnectionEnemiesResult_v910.Humanoid.Health <= 0 then
										break
									end
								end
							end
						end
					until exitTo ~= 1

					return
				end
			end
		end
	end)
end)
spawn(function()
	while wait(0.1) do
		pcall(function()
			if _G.KeysRen then
				if plr.Backpack:FindFirstChild(RenMon[3]) then
					EquipWeapon(RenMon[3])
					wait(0.1)
					_tp(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))

					return
				end

				if plr.Character:FindFirstChild(RenMon[3]) then
					EquipWeapon(RenMon[3])
					wait(0.1)
					_tp(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))
				else
					local getConnectionEnemiesResult_v911 = GetConnectionEnemies(RenMon)

					if getConnectionEnemiesResult_v911 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v911, _G.KeysRen)

							if plr.Backpack:FindFirstChild(RenMon[3]) then
								break
							elseif _G.KeysRen == false or not getConnectionEnemiesResult_v911.Parent or getConnectionEnemiesResult_v911.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(5439.716796875, 84.420944213867, -6715.1635742188))
					end
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(0.1) do
			pcall(function()
				if _G.AutoTridentW2 then
					local getConnectionEnemiesResult_v912 = GetConnectionEnemies("Tide Keeper")

					if getConnectionEnemiesResult_v912 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v912, _G.AutoTridentW2)

							if _G.AutoTridentW2 == false then
								break
							elseif not getConnectionEnemiesResult_v912.Parent or getConnectionEnemiesResult_v912.Humanoid.Health <= 0 then
								break
							end
						end
					else
						_tp(CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188))
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(0.1) do
		pcall(function()
			if _G.LongsWord then
				local Diamond = GetConnectionEnemies("Diamond")

				if Diamond then
					while true do
						task.wait()
						Attack.Kill(Diamond, _G.LongsWord)

						if _G.LongsWord == false then
							break
						elseif not Diamond.Parent or Diamond.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
				end
			end
		end)
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.BlackSpikey then
			pcall(function()
				local Jeremy = GetConnectionEnemies("Jeremy")

				if Jeremy then
					while true do
						wait()
						Attack.Kill(Jeremy, _G.BlackSpikey)

						if _G.BlackSpikey == false then
							break
						elseif not Jeremy.Parent or Jeremy.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.DarkBladev3 and World2 then
				if not GetBP("Dark Blade") then
					replicated.Remotes.CommF_:InvokeServer("LoadItem", "Dark Blade")
				end

				if not GetBP("Fist of Darkness") then
					_G.AutoFarmChest = true
				elseif not workspace.Enemies:FindFirstChild("Darkbeard") then
					_tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
				elseif GetConnectionEnemies("Darkbeard") and GetBP("Fist of Darkness") >= 1 then
					while true do
						wait()
						_tp(CFrame.new(-5719.36376953125, 48.505905151367188, -782.9759521484375))

						if _G.DarkBladev3 then
							if Root.Position == CFrame.new(-5719.36376953125, 48.505905151367188, -782.9759521484375).Position then
								break
							end
						else
							break
						end
					end

					fireclickdetector(workspace.Map.GraveIsland.Mountain.Rocks.Button.ClickDetector)
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.AutoEcBoss then
				if GetM("Ectoplasm") >= 99 then
					replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 3)
				elseif GetM("Ectoplasm") <= 99 then
					local getConnectionEnemiesResult_v915 = GetConnectionEnemies("Cursed Captain")

					if getConnectionEnemiesResult_v915 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v915, _G.AutoEcBoss)

							if _G.AutoEcBoss then
								if not getConnectionEnemiesResult_v915.Parent or getConnectionEnemiesResult_v915.Humanoid.Health <= 0 then
									break
								end
							else
								break
							end
						end
					else
						replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
						wait(0.5)
						_tp(CFrame.new(916.928589, 181.092773, 33422))
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.Auto_Def_DarkCoat then
			pcall(function()
				local ok = not GetBP("Fist of Darkness")

				if not ok then
					ok = workspace.Enemies:FindFirstChild("Darkbeard")
				end

				if not ok then
					_tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
				elseif GetConnectionEnemies("Darkbeard") then
					local Darkbeard = GetConnectionEnemies("Darkbeard")

					if Darkbeard then
						while true do
							wait()
							Attack.Kill(Darkbeard, _G.Auto_Def_DarkCoat)

							if _G.Auto_Def_DarkCoat == false then
								break
							elseif not Darkbeard.Parent or Darkbeard.Humanoid.Health <= 0 then
								break
							end
						end
					end
				elseif not GetBP("Fist of Darkness") and not GetConnectionEnemies("Darkbeard") then
					while true do
						wait(0.1)
						_G.AutoFarmChest = true

						if _G.Auto_Def_DarkCoat then
							if GetBP("Fist of Darkness") or GetConnectionEnemies("Darkbeard") then
								break
							end
						else
							break
						end
					end

					_G.AutoFarmChest = false
				end
			end)
		end
	end
end)

do
	spawn(function()
		while wait(0.1) do
			if _G.Auto_DonAcces then
				pcall(function()
					if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil and plr.Data.Level.Value >= 1500 then
						FruitPrice = {}
						FruitStore = {}

						local next_ = next
						local response, foundRemotes_v920 = replicated:WaitForChild("Remotes").CommF_:InvokeServer("GetFruits")

						for _, v in next_, response, foundRemotes_v920 do
							if v.Price >= 1000000 then
								table.insert(FruitPrice, v.Name)
							end
						end

						for _, v in pairs(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
							for k, loopIndex2_v2 in pairs(v) do
								if k == "Name" then
									table.insert(FruitStore, loopIndex2_v2)
								end
							end

							replicated.Remotes.CommF_:InvokeServer("Cousin", "Buy")

							for _, loopIndex2_v2 in pairs(FruitPrice) do
								for _, loopIndex3_v3 in pairs(FruitStore) do
									if loopIndex2_v2 == loopIndex3_v3 then
										if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess == nil then
											_G.StoreF = false

											if plr.Backpack:FindFirstChild(FruitStore) then
												replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "1")
												replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "2")
												replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "3")
											else
												replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(loopIndex2_v2))
											end
										end
									end
								end
							end

							if replicated.Remotes.CommF_:InvokeServer("GetUnlockables").FlamingoAccess ~= nil then
								_G.StoreF = true
								_G.Auto_DonAcces = false
							end
						end
					end
				end)
			end
		end
	end)
end

spawn(function()
	while wait(0.2) do
		if _G.Auto_SwanGG then
			pcall(function()
				local getConnectionEnemiesResult_v931 = GetConnectionEnemies("Don Swan")

				if getConnectionEnemiesResult_v931 then
					while true do
						wait()
						Attack.Kill(getConnectionEnemiesResult_v931, _G.Auto_SwanGG)

						if _G.Auto_SwanGG == false then
							break
						elseif not getConnectionEnemiesResult_v931.Parent or getConnectionEnemiesResult_v931.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.AutoBigmom then
			pcall(function()
				local getConnectionEnemiesResult_v932 = GetConnectionEnemies("Cake Queen")

				if getConnectionEnemiesResult_v932 then
					while true do
						task.wait()
						Attack.Kill(getConnectionEnemiesResult_v932, _G.AutoBigmom)

						if _G.AutoBigmom then
							if not getConnectionEnemiesResult_v932.Parent or getConnectionEnemiesResult_v932.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					_tp(CFrame.new(-709.31329345703125, 381.6005859375, -11011.396484375))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Cavender then
				local getConnectionEnemiesResult_v933 = GetConnectionEnemies("Beautiful Pirate")

				if getConnectionEnemiesResult_v933 then
					while true do
						wait()
						Attack.Kill(getConnectionEnemiesResult_v933, _G.Auto_Cavender)

						if _G.Auto_Cavender then
							if getConnectionEnemiesResult_v933.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					_tp(CFrame.new(5283.609375, 22.56223487854, -110.78285217285))
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.TwinHook then
				local getConnectionEnemiesResult_v934 = GetConnectionEnemies("Captain Elephant")

				if getConnectionEnemiesResult_v934 then
					while true do
						wait()
						Attack.Kill(getConnectionEnemiesResult_v934, _G.TwinHook)

						if _G.TwinHook then
							if getConnectionEnemiesResult_v934.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				else
					replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
					wait(0.2)
					_tp(CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125))
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.AutoSerpentBow then
			local getConnectionEnemiesResult_v935 = GetConnectionEnemies("Hydra Leader")

			if getConnectionEnemiesResult_v935 then
				while true do
					wait()
					Attack.Kill(getConnectionEnemiesResult_v935, _G.AutoSerpentBow)

					if _G.AutoSerpentBow then
						if not getConnectionEnemiesResult_v935.Parent or getConnectionEnemiesResult_v935.Humanoid.Health <= 0 then
							break
						end
					else
						break
					end
				end
			else
				local exitTo

				repeat
					_tp(CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469))
					exitTo = nil

					while wait(Sec) do
						if _G.AutoSerpentBow then
							local getConnectionEnemiesResult_v937 = GetConnectionEnemies("Hydra Leader")

							if not getConnectionEnemiesResult_v937 then
								exitTo = 1

								break
							end

							while true do
								wait()
								Attack.Kill(getConnectionEnemiesResult_v937, _G.AutoSerpentBow)

								if _G.AutoSerpentBow then
									if not getConnectionEnemiesResult_v937.Parent or getConnectionEnemiesResult_v937.Humanoid.Health <= 0 then
										break
									end
								else
									break
								end
							end
						end
					end
				until exitTo ~= 1

				return
			end
		end
	end
end)
spawn(function()
	while wait(0.2) do
		if _G.AutoKilo then
			local exitTo

			repeat
				pcall(function()
					local getConnectionEnemiesResult_v939 = GetConnectionEnemies("Kilo Admiral")

					if getConnectionEnemiesResult_v939 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v939, _G.AutoKilo)

							if _G.AutoKilo then
								if not getConnectionEnemiesResult_v939.Parent or getConnectionEnemiesResult_v939.Humanoid.Health <= 0 then
									break
								end
							else
								break
							end
						end
					else
						_tp(CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125))
					end
				end)
				exitTo = nil

				while wait(0.2) do
					if _G.AutoKilo then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
spawn(function()
	while wait() do
		if _G.Tp_MasterA then
			local exitTo

			repeat
				pcall(function()
					for _, child in pairs(replicated.NPCs:GetChildren()) do
						if child.Name == "Barista Cousin" then
							_tp(child.HumanoidRootPart.CFrame)
						end
					end
				end)
				exitTo = nil

				while wait() do
					if _G.Tp_MasterA then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
spawn(function()
	pcall(function()
		while wait(Sec) do
			if _G.Auto_Rainbow_Haki then
				if not GuiShown("Quest") then
					if _G.GetQFast then
						if not GuiShown("Quest") then
							replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
						end
					else
						Rainbow1 = CFrame.new(-11892.0703125, 930.57672119141, -8760.1591796875)

						if plr.Character.HumanoidRootPart.CFrame == Rainbow1 then
							if plr.Character.HumanoidRootPart.CFrame == Rainbow1 then
								wait(1)
								replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
							end
						else
							_tp(Rainbow1)
						end
					end
				elseif GuiShown("Quest") and QuestHas("Stone") then
					local Stone = GetConnectionEnemies("Stone")

					if Stone then
						while true do
							wait()
							Attack.Kill(Stone, _G.Auto_Rainbow_Haki)

							if _G.Auto_Rainbow_Haki == false then
								break
							elseif Stone.Humanoid.Health <= 0 or not Stone.Parent or not GuiShown("Quest") then
								break
							end
						end
					else
						_tp(CFrame.new(-1086.11621, 38.8425903, 6768.71436, 0.0231462717, -0.592676699, 0.805107772, 2.03251839e-05, 0.805323839, 0.592835128, -0.999732077, -0.0137055516, 0.0186523199))
					end
				elseif GuiShown("Quest") and QuestHas("Hydra Leader") then
					local getConnectionEnemiesResult_v944 = GetConnectionEnemies("Hydra Leader")

					if getConnectionEnemiesResult_v944 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v944, _G.Auto_Rainbow_Haki)

							if _G.Auto_Rainbow_Haki == false then
								break
							elseif getConnectionEnemiesResult_v944.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v944.Parent or not GuiShown("Quest") then
								break
							end
						end
					else
						replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))

						local vector3 = Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625)
						local cFrame3 = CFrame.new(5821.89794921875, 1019.0950927734375, -73.719230651855469)

						if plr.Character.HumanoidRootPart.CFrame.Position == vector3 then
							_tp(cFrame3)
						end
					end
				elseif GuiShown("Quest") and QuestHas("Kilo Admiral") then
					local getConnectionEnemiesResult_v947 = GetConnectionEnemies("Kilo Admiral")

					if getConnectionEnemiesResult_v947 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v947, _G.Auto_Rainbow_Haki)

							if _G.Auto_Rainbow_Haki == false then
								break
							elseif getConnectionEnemiesResult_v947.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v947.Parent or not GuiShown("Quest") then
								break
							end
						end
					else
						_tp(CFrame.new(2877.61743, 423.558685, -7207.31006, -0.989591599, -0, -0.143904909, -0, 1.00000012, -0, 0.143904924, 0, -0.989591479))
					end
				elseif GuiShown("Quest") and QuestHas("Captain Elephant") then
					local getConnectionEnemiesResult_v948 = GetConnectionEnemies("Captain Elephant")

					if getConnectionEnemiesResult_v948 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v948, _G.Auto_Rainbow_Haki)

							if _G.Auto_Rainbow_Haki == false then
								break
							elseif getConnectionEnemiesResult_v948.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v948.Parent or not GuiShown("Quest") then
								break
							end
						end
					else
						local vector3 = Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375)
						local cFrame3 = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)

						if plr.Character.HumanoidRootPart.CFrame.Position == vector3 then
							if plr.Character.HumanoidRootPart.CFrame.Position == vector3 then
								_tp(cFrame3)
							end
						else
							replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
						end
					end
				elseif GuiShown("Quest") and QuestHas("Beautiful Pirate") then
					local getConnectionEnemiesResult_v951 = GetConnectionEnemies("Captain Elephant")

					if getConnectionEnemiesResult_v951 then
						while true do
							task.wait()
							Attack.Kill(getConnectionEnemiesResult_v951, _G.Auto_Rainbow_Haki)

							if _G.Auto_Rainbow_Haki == false then
								break
							elseif getConnectionEnemiesResult_v951.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v951.Parent or not GuiShown("Quest") then
								break
							end
						end
					else
						replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
					end
				end
			end
		end
	end)
end)

do
	spawn(function()
		while wait(0.2) do
			pcall(function()
				if _G.obsFarm then
					replicated.Remotes.CommE:FireServer("Ken", true)

					if plr:GetAttribute("KenDodgesLeft") == 0 then
						KenTest = false
					elseif plr:GetAttribute("KenDodgesLeft") > 0 then
						replicated.Remotes.CommE:FireServer("Ken", true)
						KenTest = true
					end
				end
			end)
		end
	end)
end

spawn(function()
	if wait(0.2) then
		repeat
			pcall(function()
				if _G.obsFarm then
					if World1 then
						if workspace.Enemies:FindFirstChild("Galley Captain") then
							if KenTest then
								while true do
									wait()
									plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Galley Captain").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0)

									if _G.obsFarm == false then
										break
									elseif KenTest == false then
										break
									end
								end
							else
								while true do
									wait()
									plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Galley Captain").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)

									if _G.obsFarm == false then
										break
									elseif KenTest then
										break
									end
								end
							end
						else
							_tp(CFrame.new(5533.29785, 88.1079102, 4852.3916))
						end
					elseif World2 then
						if workspace.Enemies:FindFirstChild("Lava Pirate") then
							if KenTest then
								while true do
									wait()
									plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Lava Pirate").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0)

									if _G.obsFarm == false then
										break
									elseif KenTest == false then
										break
									end
								end
							else
								while true do
									wait()
									plr.Character.HumanoidRootPart.CFrame = workspace.Enemies:FindFirstChild("Lava Pirate").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0)

									if _G.obsFarm == false then
										break
									elseif KenTest then
										break
									end
								end
							end
						else
							_tp(CFrame.new(-5478.39209, 15.9775667, -5246.9126))
						end
					elseif World3 then
						if workspace.Enemies:FindFirstChild("Venomous Assailant") then
							if KenTest then
								while true do
									wait()
									_tp(workspace.Enemies:FindFirstChild("Venomous Assailant").HumanoidRootPart.CFrame * CFrame.new(3, 0, 0))

									if _G.obsFarm == false then
										break
									elseif KenTest == false then
										break
									end
								end
							else
								while true do
									wait()
									_tp(workspace.Enemies:FindFirstChild("Venomous Assailant").HumanoidRootPart.CFrame * CFrame.new(0, 50, 0))

									if _G.obsFarm == false then
										break
									elseif KenTest then
										break
									end
								end
							end
						else
							_tp(CFrame.new(4530.3540039063, 656.75695800781, -131.60952758789))
						end
					end
				end
			end)
		until not wait(0.2)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.AutoKenVTWO then
			pcall(function()
				local _
				local state = 1
				local cFrame3, cFrame4, cFrame5, cFrame6, localValue969_v969, localValue970_v970, forIter, forState, forControl, localValue974_v974, forIter2, forState2, forControl2, localValue978_v978, forIter3, forState3, forControl3, localValue982_v982

				while true do
					if state == 1 then
						cFrame3 = CFrame.new(-12444.78515625, 332.40396118164, -7673.1806640625)
						cFrame4 = CFrame.new(-10920.125, 624.20275878906, -10266.995117188)
						cFrame5 = CFrame.new(-13277.568359375, 370.34185791016, -7821.1572265625)
						cFrame6 = CFrame.new(-13493.12890625, 318.89553833008, -8373.7919921875)

						if GuiShown("Quest") and QuestHas("Forest Pirate") and QuestHas("50") then
							state = 9
						else
							state = 2
						end
					elseif state == 2 then
						if GuiShown("Quest") then
							state = 5
						else
							state = 3
						end
					elseif state == 3 then
						if GuiShown("Quest") then
							state = 13
						else
							state = 4
						end
					elseif state == 4 then
						replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
						wait(0.1)
						replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
						state = 13
					elseif state == 5 then
						localValue969_v969 = GetConnectionEnemies("Captain Elephant")

						if localValue969_v969 then
							state = 7
						else
							state = 6
						end
					elseif state == 6 then
						_tp(cFrame6)
						state = 13
					elseif state == 7 then
						wait()
						Attack.Kill(localValue969_v969, _G.AutoKenVTWO)

						if _G.AutoKenVTWO then
							state = 8
						else
							state = 13
						end
					elseif state == 8 then
						if not (localValue969_v969.Humanoid.Health <= 0) and GuiShown("Quest") then
							state = 7
						else
							state = 13
						end
					elseif state == 9 then
						localValue970_v970 = GetConnectionEnemies("Forest Pirate")

						if localValue970_v970 then
							state = 11
						else
							state = 10
						end
					elseif state == 10 then
						_tp(cFrame5)
						state = 13
					elseif state == 11 then
						wait()
						Attack.Kill(localValue970_v970, _G.AutoKenVTWO)

						if _G.AutoKenVTWO then
							state = 12
						else
							state = 13
						end
					elseif state == 12 then
						if not (localValue970_v970.Humanoid.Health <= 0) and GuiShown("Quest") then
							state = 11
						else
							state = 13
						end
					elseif state == 13 then
						if replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
							state = 14
						else
							state = 15
						end
					elseif state == 14 then
						_tp(CFrame.new(-12513.51953125, 340.11373901367188, -9873.048828125))
						state = 15
					elseif state == 15 then
						if plr.Backpack:FindFirstChild("Fruit Bowl") then
							state = 16
						else
							state = 18
						end
					elseif state == 16 then
						if plr.Character:FindFirstChild("Fruit Bowl") then
							state = 17
						else
							state = 18
						end
					else
						if state == 17 then
							return
						end

						if state == 18 then
							if GetBP("Fruit Bowl") then
								state = 35
							else
								state = 19
							end
						elseif state == 19 then
							if GetBP("Apple") then
								state = 20
							else
								state = 32
							end
						elseif state == 20 then
							if GetBP("Banana") then
								state = 21
							else
								state = 27
							end
						elseif state == 21 then
							if GetBP("Pineapple") then
								state = 35
							else
								state = 22
							end
						elseif state == 22 then
							_tp(CFrame.new(-712.8272705078125, 98.577049255371094, 5711.9541015625))
							state = 23
						elseif state == 23 then
							forIter, forState, forControl = pairs(workspace:GetDescendants())

							if type(forIter) == 'table' then
								local forMeta = getmetatable(forIter)

								if type(forMeta) == 'table' and forMeta['__iter'] then
									forIter, forState, forControl = (forMeta['__iter'](forIter))
								else
									forIter, forState, forControl = next, forIter, nil
								end
							end

							state = 24
						elseif state == 24 then
							local localValue984_v984

							localValue984_v984, localValue974_v974 = (forIter(forState, forControl))

							if localValue984_v984 == nil then
								state = 35
							else
								forControl = localValue984_v984
								state = 25
							end
						elseif state == 25 then
							if localValue974_v974.Name == "Pineapple" then
								state = 26
							else
								state = 24
							end
						elseif state == 26 then
							localValue974_v974.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
							wait()
							firetouchinterest(plr.Character.HumanoidRootPart, localValue974_v974.Handle, 0)
							wait()
							state = 24
						elseif state == 27 then
							_tp(CFrame.new(2286.0078125, 73.133918762207031, -7159.80908203125))
							state = 28
						elseif state == 28 then
							forIter2, forState2, forControl2 = pairs(workspace:GetDescendants())

							if type(forIter2) == 'table' then
								local forMeta2 = getmetatable(forIter2)

								if type(forMeta2) == 'table' and forMeta2['__iter'] then
									forIter2, forState2, forControl2 = (forMeta2['__iter'](forIter2))
								else
									forIter2, forState2, forControl2 = next, forIter2, nil
								end
							end

							state = 29
						elseif state == 29 then
							local localValue986_v986

							localValue986_v986, localValue978_v978 = (forIter2(forState2, forControl2))

							if localValue986_v986 == nil then
								state = 35
							else
								forControl2 = localValue986_v986
								state = 30
							end
						elseif state == 30 then
							if localValue978_v978.Name == "Banana" then
								state = 31
							else
								state = 29
							end
						elseif state == 31 then
							localValue978_v978.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
							wait()
							firetouchinterest(plr.Character.HumanoidRootPart, localValue978_v978.Handle, 0)
							wait()
							state = 29
						elseif state == 32 then
							replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
							state = 33
						elseif state == 33 then
							forIter3, forState3, forControl3 = pairs(workspace:GetDescendants())

							if type(forIter3) == 'table' then
								local forMeta3 = getmetatable(forIter3)

								if type(forMeta3) == 'table' and forMeta3['__iter'] then
									forIter3, forState3, forControl3 = (forMeta3['__iter'](forIter3))
								else
									forIter3, forState3, forControl3 = next, forIter3, nil
								end
							end

							state = 34
						elseif state == 34 then
							local localValue988_v988

							localValue988_v988, localValue982_v982 = (forIter3(forState3, forControl3))

							if localValue988_v988 == nil then
								state = 35
							else
								forControl3 = localValue988_v988
								state = 54
							end
						elseif state == 35 then
							if plr.Backpack:FindFirstChild("Banana") then
								state = 36
							else
								state = 38
							end
						elseif state == 36 then
							if plr.Backpack:FindFirstChild("Apple") then
								state = 37
							else
								state = 38
							end
						elseif state == 37 then
							if plr.Backpack:FindFirstChild("Pineapple") then
								state = 41
							else
								state = 38
							end
						elseif state == 38 then
							if plr:FindFirstChild("Banana") then
								state = 39
							else
								state = 44
							end
						elseif state == 39 then
							if plr:FindFirstChild("Apple") then
								state = 40
							else
								state = 44
							end
						elseif state == 40 then
							if plr:FindFirstChild("Pineapple") then
								state = 41
							else
								state = 44
							end
						elseif state == 41 then
							wait()
							_tp(cFrame3)

							if _G.AutoKenVTWO then
								state = 43
							else
								state = 42
							end
						elseif state == 42 then
							if plr.Character.HumanoidRootPart.CFrame == cFrame3 then
								state = 43
							else
								state = 41
							end
						elseif state == 43 then
							replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
							state = 44
						elseif state == 44 then
							if plr.Backpack:FindFirstChild("Fruit Bowl") then
								state = 47
							else
								state = 45
							end
						elseif state == 45 then
							if plr.Character:FindFirstChild("Fruit Bowl") then
								state = 47
							else
								state = 46
							end
						else
							if state == 46 then
								return
							end

							if state == 47 then
								if plr.Character.HumanoidRootPart.CFrame == cFrame4 then
									state = 50
								else
									state = 48
								end
							elseif state == 48 then
								_tp(cFrame4)
								state = 49
							else
								if state == 49 then
									return
								end

								if state == 50 then
									if plr.Character.HumanoidRootPart.CFrame == cFrame4 then
										state = 51
									else
										state = 53
									end
								elseif state == 51 then
									replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
									wait(0.1)
									replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
									state = 52
								else
									if state == 52 then
										return
									end

									if state == 53 then
										return
									end

									if state == 54 then
										if localValue982_v982.Name == "Apple" then
											state = 55
										else
											state = 34
										end
									elseif state == 55 then
										localValue982_v982.Handle.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 1, 10)
										wait()
										firetouchinterest(plr.Character.HumanoidRootPart, localValue982_v982.Handle, 0)
										wait()
										state = 34
									end
								end
							end
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.1) do
		pcall(function()
			if _G.Bartilo_Quest and Lv >= 850 then
				if replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 0 then
					_G.Level = false

					if GuiShown("Quest") then
						if GetConnectionEnemies("Swan Pirate") then
							local getConnectionEnemiesResult_v989 = GetConnectionEnemies(BartMon)

							if getConnectionEnemiesResult_v989 then
								repeat
									task.wait()

									if QuestHas("Swan Pirate") then
										Attack.Kill(getConnectionEnemiesResult_v989, _G.Bartilo_Quest)
									else
										replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
									end
								until _G.Bartilo_Quest == false or not getConnectionEnemiesResult_v989.Parent or getConnectionEnemiesResult_v989.Humanoid.Health <= 0 or not GuiShown("Quest") or not getConnectionEnemiesResult_v989:FindFirstChild("HumanoidRootPart")
							end
						else
							_tp(CFrame.new(970.369446, 142.653198, 1217.3667, 0.162079468, -4.85452638e-08, -0.986777723, 1.03357589e-08, 1, -4.74980872e-08, 0.986777723, -2.50063148e-09, 0.162079468))
						end
					else
						while true do
							wait()
							_tp(CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, -0, -0.998706102, 0, 1, -0, 0.998706102, 0, 0.050853312))

							if (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, -0, -0.998706102, 0, 1, -0, 0.998706102, 0, 0.050853312).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 20 then
								break
							elseif _G.Bartilo_Quest == false then
								break
							end
						end

						if (CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, -0, -0.998706102, 0, 1, -0, 0.998706102, 0, 0.050853312).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 1 then
							replicated.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
						end
					end
				elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 1 then
					_G.Level = false

					local Jeremy = GetConnectionEnemies("Jeremy")

					if Jeremy then
						while true do
							task.wait()
							Attack.Kill(Jeremy, _G.Bartilo_Quest)

							if _G.Bartilo_Quest == false then
								break
							elseif not Jeremy.Parent or Jeremy.Humanoid.Health <= 0 or not GuiShown("Quest") or not Jeremy:FindFirstChild("HumanoidRootPart") then
								break
							end
						end
					else
						_tp(CFrame.new(2158.97412, 449.056244, 705.411682, -0.754199564, -4.17389057e-09, -0.656645238, -4.47752875e-08, 1, 4.50709301e-08, 0.656645238, 6.3393955e-08, -0.754199564))
					end
				elseif replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo") == 2 then
					while true do
						wait()
						_tp(CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456))

						if (CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 1 then
							break
						elseif _G.Bartilo_Quest == false then
							break
						end
					end

					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate1.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate2.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate3.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate4.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate5.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate6.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate7.CFrame
					wait(0.5)
					plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate8.CFrame
					wait(2.5)
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.CitizenQuest then
					local ok2 = not (Lv >= 1800)

					if not ok2 then
						ok2 = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress").KilledBandits ~= false
					end

					if ok2 then
						local ok = not (Lv >= 1800)

						if not ok then
							ok = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress").KilledBoss ~= false
						end

						if not ok then
							local getConnectionEnemiesResult_v993 = GetConnectionEnemies("Captain Elephant")

							if GuiShown("Quest") and QuestHas("Captain Elephant") and GuiShown("Quest") then
								if getConnectionEnemiesResult_v993 then
									while true do
										task.wait()
										Attack.Kill(getConnectionEnemiesResult_v993, _G.CitizenQuest)

										if _G.CitizenQuest == false then
											break
										elseif getConnectionEnemiesResult_v993.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v993.Parent or not GuiShown("Quest") then
											break
										end
									end
								else
									_tp(CFrame.new(-13374.889648438, 421.27752685547, -8225.208984375))
								end
							else
								_tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))

								if (CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 4 then
									wait(1.5)
									replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
								end
							end
						elseif Lv >= 1800 then
							if replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen") == 2 then
								_tp(CFrame.new(-12512.138671875, 340.39279174805, -9872.8203125))
							end
						end
					elseif QuestHas("Forest Pirate") and QuestHas("50") and GuiShown("Quest") then
						local getConnectionEnemiesResult_v994 = GetConnectionEnemies("Forest Pirate")

						if getConnectionEnemiesResult_v994 then
							while true do
								task.wait()
								Attack.Kill(getConnectionEnemiesResult_v994, _G.CitizenQuest)

								if _G.CitizenQuest == false then
									break
								elseif not getConnectionEnemiesResult_v994.Parent or getConnectionEnemiesResult_v994.Humanoid.Health <= 0 or not GuiShown("Quest") then
									break
								end
							end
						else
							_tp(CFrame.new(-13206.452148438, 425.89199829102, -7964.5537109375))
						end
					else
						_tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))

						if (Vector3.new(-12443.8671875, 332.40396118164, -7675.4892578125) - plr.Character.HumanoidRootPart.Position).Magnitude <= 30 then
							wait(1.5)
							replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.DummyMan then
			pcall(function()
				if GuiShown("Quest") then
					local getConnectionEnemiesResult_v995 = GetConnectionEnemies("Training Dummy")

					if getConnectionEnemiesResult_v995 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v995, _G.DummyMan)

							if _G.DummyMan then
								if not getConnectionEnemiesResult_v995.Parent or getConnectionEnemiesResult_v995.Humanoid.Health <= 0 then
									break
								end
							else
								break
							end
						end
					else
						_tp(CFrame.new(3688.005126953125, 12.746943473815918, 170.20953369140625))
					end
				else
					replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer(unpack({ "ArenaTrainer" }))
				end
			end)
		end
	end
end)
spawn(function()
	if wait(Sec) then
		repeat
			pcall(function()
				if _G.Auto_SuperHuman then
					local Value = plr.Data.Beli.Value
					local Value2 = plr.Data.Fragments.Value

					if plr:FindFirstChild("WeaponAssetCache") and not GetBP("Superhuman") then
						if not GetBP("Black Leg") then
							if Value >= 150000 then
								replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
							end
						elseif GetBP("Black Leg") and GetBP("Black Leg").Level.Value < 299 then
							_G.Level = true
						elseif GetBP("Black Leg") and GetBP("Black Leg").Level.Value >= 300 then
							_G.Level = false
						end

						if not GetBP("Electro") then
							if Value >= 500000 then
								replicated.Remotes.CommF_:InvokeServer("BuyElectro")
							end
						elseif GetBP("Electro") and GetBP("Electro").Level.Value < 299 then
							_G.Level = true
						elseif GetBP("Electro") and GetBP("Electro").Level.Value >= 300 then
							_G.Level = false
						end

						if not GetBP("Fishman Karate") then
							if Value >= 750000 then
								replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
							end
						elseif GetBP("Fishman Karate") and GetBP("Fishman Karate").Level.Value < 299 then
							_G.Level = true
						elseif GetBP("Fishman Karate") and GetBP("Fishman Karate").Level.Value >= 300 then
							_G.Level = false
						end

						if not GetBP("Dragon Claw") then
							if Value2 >= 1500 then
								replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
							end
						elseif GetBP("Dragon Claw") and GetBP("Dragon Claw").Level.Value < 299 then
							_G.Level = true
						elseif GetBP("Dragon Claw") and GetBP("Dragon Claw").Level.Value >= 300 then
							_G.Level = false
						end

						replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
					end
				end
			end)
		until not wait(Sec)
	end
end)

do
	spawn(function()
		while wait(Sec) do
			if _G.AutoDeathStep then
				pcall(function()
					if plr:FindFirstChild("WeaponAssetCache") and not GetBP("Death Step") then
						if not GetBP("Black Leg") then
							replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
						end

						if GetBP("Black Leg") and GetBP("Black Leg").Level.Value >= 400 then
							replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
							_G.Level = false
						elseif GetBP("Black Leg") and GetBP("Black Leg").Level.Value < 399 then
							_G.Level = true
						end

						if (GetBP("Black Leg") or GetBP("Black Leg").Level.Value >= 400) and workspace.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency == 0 then
							if GetBP("Library Key") then
								while true do
									wait()
									_tp(CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375))

									if _G.AutoDeathStep then
										if Root.Position == CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375).Position then
											break
										end
									else
										break
									end
								end

								if Root.CFrame == CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375) then
									replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
								end
							elseif not GetBP("Library Key") then
								local getConnectionEnemiesResult_v998 = GetConnectionEnemies("Awakened Ice Admiral")

								if getConnectionEnemiesResult_v998 then
									while true do
										wait()
										Attack.Kill(getConnectionEnemiesResult_v998, _G.AutoDeathStep)

										if getConnectionEnemiesResult_v998.Parent then
											if getConnectionEnemiesResult_v998.Humanoid.Health <= 0 or _G.AutoDeathStep == false or GetBP("Library Key") or GetBP("Death Step") then
												break
											end
										else
											break
										end
									end
								else
									_tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
								end
							end
						end
					end
				end)
			end
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.Auto_SharkMan_Karate then
			pcall(function()
				if plr:FindFirstChild("WeaponAssetCache") and not GetBP("Sharkman Karate") then
					if not GetBP("Fishman Karate") then
						replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
					end

					if GetBP("Fishman Karate") and GetBP("Fishman Karate").Level.Value >= 400 then
						replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
						_G.Level = false
					elseif GetBP("Fishman Karate") and GetBP("Fishman Karate").Level.Value < 399 then
						_G.Level = true
					end

					if GetBP("Fishman Karate") or GetBP("Fishman Karate").Level.Value >= 400 then
						if GetBP("Water Key") then
							if string.find(replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate"), "keys") and GetBP("Water Key") then
								while true do
									wait()
									_tp(CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365))

									if _G.Auto_SharkMan_Karate then
										if Root.Position == CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365).Position then
											break
										end
									else
										break
									end
								end

								replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
							end
						elseif not GetBP("Water Key") then
							local getConnectionEnemiesResult_v999 = GetConnectionEnemies("Tide Keeper")

							if getConnectionEnemiesResult_v999 then
								while true do
									wait()
									Attack.Kill(getConnectionEnemiesResult_v999, _G.Auto_SharkMan_Karate)

									if getConnectionEnemiesResult_v999.Parent then
										if getConnectionEnemiesResult_v999.Humanoid.Health <= 0 or _G.Auto_SharkMan_Karate == false or GetBP("Water Key") or GetBP("Sharkman Karate") then
											break
										end
									else
										break
									end
								end
							else
								_tp(CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625))
							end
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Auto_Electric_Claw then
			pcall(function()
				if plr:FindFirstChild("WeaponAssetCache") then
					if not GetBP("Electro") then
						replicated.Remotes.CommF_:InvokeServer("BuyElectro")
					end

					if GetBP("Electro") and GetBP("Electro").Level.Value >= 400 then
						if replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw", "Start") == nil then
							notween(CFrame.new(-12548, 337, -7481))
						end

						replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
					elseif GetBP("Electro") and GetBP("Electro").Level.Value < 400 then
						while true do
							_G.AutoFarm_Bone = true
							wait()

							if _G.Auto_Electric_Claw then
								if GetBP("Electric Claw") then
									break
								end
							else
								break
							end
						end

						_G.AutoFarm_Bone = false
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.AutoDragonTalon then
			pcall(function()
				if plr:FindFirstChild("WeaponAssetCache") then
					if not GetBP("Dragon Claw") then
						replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
					end

					if GetBP("Dragon Claw") and GetBP("Dragon Claw").Level.Value >= 400 then
						replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
						replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
					elseif GetBP("Dragon Claw") and GetBP("Dragon Claw").Level.Value < 400 then
						while true do
							_G.AutoFarm_Bone = true
							wait()

							if _G.AutoDragonTalon then
								if GetBP("Dragon Talon") then
									break
								end
							else
								break
							end
						end

						_G.AutoFarm_Bone = false
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.Auto_God_Human then
				if replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true) ~= "Bring me 20 Fish Tails, 20 Magma Ore, 10 Dragon Scales and 10 Mystic Droplets." then
					if replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true) == 3 then
						return nil
					end

					replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
				elseif GetM("Dragon Scale") ~= false and not (GetM("Dragon Scale") < 10) then
					if GetM("Fish Tail") ~= false and not (GetM("Fish Tail") < 20) then
						if GetM("Mystic Droplet") ~= false and not (GetM("Mystic Droplet") < 10) then
							if GetM("Magma Ore") == false or GetM("Magma Ore") < 20 then
								if World2 then
									Lv = 1175
									_G.Level = true
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
								end
							end
						elseif World2 then
							Lv = 1425
							_G.Level = true
						else
							replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
						end
					elseif World3 then
						Lv = 1775
						_G.Level = true
					else
						replicated.Remotes.CommF_:InvokeServer("TravelZou")
					end
				elseif World3 then
					Lv = 1575
					_G.Level = true
				else
					replicated.Remotes.CommF_:InvokeServer("TravelZou")
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Snaguine then
			pcall(function()
				local Darkbeard, localValue1001_v1001, ok3

				if GetBP("Sanguine Art") then
					if GetBP("Sanguine Art") then
						replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")

						return
					end

					if GetM("Leviathan Heart") >= 1 then
						print("Completed!!")
					elseif World3 then
						_G.DangerSc = "Lv Infinite"
						_G.SailBoats = true
					else
						_G.SailBoats = false
					end

					if not (GetM("Vampire Fang") <= 19) then
						if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
							if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
								if World2 then
									Darkbeard = GetConnectionEnemies("Darkbeard")

									if Darkbeard then
										while true do
											task.wait()
											Attack.Kill(Darkbeard, _G.Snaguine)

											if _G.Snaguine then
												if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
								end
							end
						elseif World3 then
							localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

							if localValue1001_v1001 then
								repeat
									task.wait()
									Attack.Kill(localValue1001_v1001, _G.Snaguine)
									ok3 = not _G.Snaguine or not (not (localValue1001_v1001.Humanoid.Health <= 0) and localValue1001_v1001.Parent)
								until ok3

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							else
								_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						else
							replicated.Remotes.CommF_:InvokeServer("TravelZou")

							if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
								if World2 then
									Darkbeard = GetConnectionEnemies("Darkbeard")

									if Darkbeard then
										while true do
											task.wait()
											Attack.Kill(Darkbeard, _G.Snaguine)

											if _G.Snaguine then
												if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
								end
							end
						end
					elseif World2 then
						local Vampire = GetConnectionEnemies("Vampire")

						if Vampire then
							repeat
								task.wait()
								Attack.Kill(Vampire, _G.Snaguine)
							until not _G.Snaguine or Vampire.Humanoid.Health <= 0 or not Vampire.Parent

							if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							elseif World3 then
								localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

								if localValue1001_v1001 then
									repeat
										task.wait()
										Attack.Kill(localValue1001_v1001, _G.Snaguine)
										ok3 = not _G.Snaguine or not (not (localValue1001_v1001.Humanoid.Health <= 0) and localValue1001_v1001.Parent)
									until ok3

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								else
									_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							else
								replicated.Remotes.CommF_:InvokeServer("TravelZou")

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						else
							_tp(CFrame.new(-6041.29248046875, 6.4027109146118164, -1304.63330078125))

							if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							elseif World3 then
								localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

								if localValue1001_v1001 then
									repeat
										task.wait()
										Attack.Kill(localValue1001_v1001, _G.Snaguine)
									until not _G.Snaguine or localValue1001_v1001.Humanoid.Health <= 0 or not localValue1001_v1001.Parent

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								else
									_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							else
								replicated.Remotes.CommF_:InvokeServer("TravelZou")

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						end
					else
						replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")

						if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
							if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
								if World2 then
									Darkbeard = GetConnectionEnemies("Darkbeard")

									if Darkbeard then
										while true do
											task.wait()
											Attack.Kill(Darkbeard, _G.Snaguine)

											if _G.Snaguine then
												if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
								end
							end
						elseif World3 then
							localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

							if localValue1001_v1001 then
								repeat
									task.wait()
									Attack.Kill(localValue1001_v1001, _G.Snaguine)
								until not _G.Snaguine or localValue1001_v1001.Humanoid.Health <= 0 or not localValue1001_v1001.Parent

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							else
								_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						else
							replicated.Remotes.CommF_:InvokeServer("TravelZou")

							if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
								if World2 then
									Darkbeard = GetConnectionEnemies("Darkbeard")

									if Darkbeard then
										while true do
											task.wait()
											Attack.Kill(Darkbeard, _G.Snaguine)

											if _G.Snaguine then
												if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
								end
							end
						end
					end
				else
					replicated.Remotes.CommF_:InvokeServer("Sanguine Art")

					if GetBP("Sanguine Art") then
						replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
					else
						if GetM("Leviathan Heart") >= 1 then
							print("Completed!!")
						elseif World3 then
							_G.DangerSc = "Lv Infinite"
							_G.SailBoats = true
						else
							_G.SailBoats = false
						end

						if not (GetM("Vampire Fang") <= 19) then
							if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							elseif World3 then
								localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

								if localValue1001_v1001 then
									repeat
										task.wait()
										Attack.Kill(localValue1001_v1001, _G.Snaguine)
									until not _G.Snaguine or localValue1001_v1001.Humanoid.Health <= 0 or not localValue1001_v1001.Parent

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								else
									_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							else
								replicated.Remotes.CommF_:InvokeServer("TravelZou")

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						elseif World2 then
							local Vampire = GetConnectionEnemies("Vampire")

							if Vampire then
								repeat
									task.wait()
									Attack.Kill(Vampire, _G.Snaguine)
								until not _G.Snaguine or Vampire.Humanoid.Health <= 0 or not Vampire.Parent

								if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								elseif World3 then
									localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

									if localValue1001_v1001 then
										repeat
											task.wait()
											Attack.Kill(localValue1001_v1001, _G.Snaguine)
										until not _G.Snaguine or localValue1001_v1001.Humanoid.Health <= 0 or not localValue1001_v1001.Parent

										if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
											if World2 then
												Darkbeard = GetConnectionEnemies("Darkbeard")

												if Darkbeard then
													while true do
														task.wait()
														Attack.Kill(Darkbeard, _G.Snaguine)

														if _G.Snaguine then
															if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
																break
															end
														else
															break
														end
													end
												else
													_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
												end
											else
												replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
											end
										end
									else
										_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

										if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
											if World2 then
												Darkbeard = GetConnectionEnemies("Darkbeard")

												if Darkbeard then
													while true do
														task.wait()
														Attack.Kill(Darkbeard, _G.Snaguine)

														if _G.Snaguine then
															if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
																break
															end
														else
															break
														end
													end
												else
													_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
												end
											else
												replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
											end
										end
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelZou")

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							else
								_tp(CFrame.new(-6041.29248046875, 6.4027109146118164, -1304.63330078125))

								if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								elseif World3 then
									localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

									if localValue1001_v1001 then
										repeat
											task.wait()
											Attack.Kill(localValue1001_v1001, _G.Snaguine)
											ok3 = not _G.Snaguine or not (not (localValue1001_v1001.Humanoid.Health <= 0) and localValue1001_v1001.Parent)
										until ok3

										if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
											if World2 then
												Darkbeard = GetConnectionEnemies("Darkbeard")

												if Darkbeard then
													while true do
														task.wait()
														Attack.Kill(Darkbeard, _G.Snaguine)

														if _G.Snaguine then
															if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
																break
															end
														else
															break
														end
													end
												else
													_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
												end
											else
												replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
											end
										end
									else
										_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

										if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
											if World2 then
												Darkbeard = GetConnectionEnemies("Darkbeard")

												if Darkbeard then
													while true do
														task.wait()
														Attack.Kill(Darkbeard, _G.Snaguine)

														if _G.Snaguine then
															if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
																break
															end
														else
															break
														end
													end
												else
													_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
												end
											else
												replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
											end
										end
									end
								else
									replicated.Remotes.CommF_:InvokeServer("TravelZou")

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							end
						else
							replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")

							if not (GetM("Vampire Fang") >= 20) or not (GetM("Demonic Wisp") <= 19) then
								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							elseif World3 then
								localValue1001_v1001 = GetConnectionEnemies("Demonic Soul")

								if localValue1001_v1001 then
									local ok4

									repeat
										task.wait()
										Attack.Kill(localValue1001_v1001, _G.Snaguine)
										ok4 = not _G.Snaguine or not (not (localValue1001_v1001.Humanoid.Health <= 0) and localValue1001_v1001.Parent)
									until ok4

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								else
									_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))

									if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
										if World2 then
											Darkbeard = GetConnectionEnemies("Darkbeard")

											if Darkbeard then
												while true do
													task.wait()
													Attack.Kill(Darkbeard, _G.Snaguine)

													if _G.Snaguine then
														if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
															break
														end
													else
														break
													end
												end
											else
												_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
											end
										else
											replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
										end
									end
								end
							else
								replicated.Remotes.CommF_:InvokeServer("TravelZou")

								if GetM("Vampire Fang") >= 20 and GetM("Demonic Wisp") >= 20 and GetM("Dark Fragment") <= 1 then
									if World2 then
										Darkbeard = GetConnectionEnemies("Darkbeard")

										if Darkbeard then
											while true do
												task.wait()
												Attack.Kill(Darkbeard, _G.Snaguine)

												if _G.Snaguine then
													if Darkbeard.Humanoid.Health <= 0 or not Darkbeard.Parent then
														break
													end
												else
													break
												end
											end
										else
											_tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
										end
									else
										replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
									end
								end
							end
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait() do
		if _G.FindMirage then
			pcall(function()
				if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
					_tp(workspace.Map:FindFirstChild("MysticIsland").Center.CFrame * CFrame.new(0, 300, 0))
				else
					local checkBoatResult_v1006 = CheckBoat()

					if not checkBoatResult_v1006 then
						local cFrame3 = CFrame.new(-16927.451, 9.086, 433.864)

						TeleportToTarget(cFrame3)

						if (cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
							replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
						end
					elseif plr.Character.Humanoid.Sit == false then
						_tp(checkBoatResult_v1006.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
					else
						while true do
							wait()

							local cFrame3 = CFrame.new(-10000000, 31, 37016.25)

							if CheckEnemiesBoat() or CheckTerrorShark() or CheckPirateGrandBrigade() then
								_tp(CFrame.new(-10000000, 150, 37016.25))
							else
								_tp(CFrame.new(-10000000, 31, 37016.25))
							end

							if _G.FindMirage and not ((cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10) then
								if not workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") and plr.Character.Humanoid.Sit ~= false then
									continue
								end
							end

							break
						end

						plr.Character.Humanoid.Sit = false
					end
				end
			end)
		end
	end
end)
spawn(function()
	while task.wait(0.1) do
		pcall(function()
			if _G.AutoMysticIsland then
				for _, child in pairs(game:GetService("Workspace")._WorldOrigin.Locations:GetChildren()) do
					if child.Name == "Mirage Island" then
						topos(child.CFrame * CFrame.new(0, 333, 0))
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.HighestMirage then
			pcall(function()
				if workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island", true) then
					_tp(workspace.Map:FindFirstChild("MysticIsland").Center.CFrame * CFrame.new(0, 400, 0))
				end
			end)
		end
	end
end)
spawn(function()
	pcall(function()
		while wait(0.1) do
			if _G.TPGEAR then
				local pairs_ = pairs
				local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")

				for _, child in pairs_(MysticIsland:GetChildren()) do
					if child.Name == "Part" and child.ClassName == "MeshPart" then
						_tp(child.CFrame)
					end
				end
			end
		end
	end)
end)
spawn(function()
	pcall(function()
		while wait(Sec) do
			if _G.can then
				local pairs_ = pairs
				local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")

				for _, child in pairs_(MysticIsland:GetChildren()) do
					if child.Name == "Part" then
						if child.ClassName == "MeshPart" then
							child.Transparency = 0
						else
							child.Transparency = 1
						end
					end
				end
			end
		end
	end)
end)
spawn(function()
	while wait() do
		if _G.Addealer then
			pcall(function()
				for _, child in pairs(replicated.NPCs:GetChildren()) do
					if child.Name == "Advanced Fruit Dealer" then
						_tp(child.HumanoidRootPart.CFrame)
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.2) do
		if _G.FarmChestM then
			pcall(function()
				local ok = workspace.Map:FindFirstChild("MysticIsland").Chests:FindFirstChild("DiamondChest")

				if not ok then
					ok = not not workspace.Map:FindFirstChild("MysticIsland").Chests:FindFirstChild("FragChest")
				end

				if ok then
					local CollectionService = game:GetService("CollectionService")
					local LocalPlayer2 = game:GetService("Players").LocalPlayer
					local Character = LocalPlayer2.Character or LocalPlayer2.CharacterAdded:Wait()

					if not Character then
						return
					end

					local Position = Character:GetPivot().Position
					local tagged = CollectionService:GetTagged("_ChestTagged")
					local huge = math.huge
					local localValue1028_v1028

					for i = 1, #tagged do
						local localValue1030_v1030 = tagged[i]
						local Magnitude = (localValue1030_v1030:GetPivot().Position - Position).Magnitude

						if (not SelectedIsland or localValue1030_v1030:IsDescendantOf(SelectedIsland)) and not localValue1030_v1030:GetAttribute("IsDisabled") and Magnitude < huge then
							huge = Magnitude
							localValue1028_v1028 = localValue1030_v1030
						end
					end

					if localValue1028_v1028 then
						_tp(localValue1028_v1028:GetPivot())
					end
				end
			end)
		end
	end
end)
MoveCamtoMoon = function()
	workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, Lighting:GetMoonDirection() + workspace.CurrentCamera.CFrame.Position)
	plr.Character.HumanoidRootPart.CFrame = CFrame.new(plr.Character.HumanoidRootPart.Position, Lighting:GetMoonDirection() + plr.Character.HumanoidRootPart.CFrame.Position)
end
task.spawn(function()
	while task.wait() do
		if LookM then
			MoveCamtoMoon()
			wait(0.1)
			replicated.Remotes.CommE:FireServer("ActivateAbility")
		end
	end
end)

do
	MoveCamtoMoon = function()
		local moonDirection = Lighting:GetMoonDirection()

		workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.Position + moonDirection)
		plr.Character.HumanoidRootPart.CFrame = CFrame.new(plr.Character.HumanoidRootPart.Position, plr.Character.HumanoidRootPart.Position + moonDirection)
	end
end

task.spawn(function()
	while task.wait(0.1) do
		if LookMV3 then
			MoveCamtoMoon()
			replicated.Remotes.CommE:FireServer("ActivateAbility")
			UserInputService:SendKeyEvent(true, "T", false, game)
			wait(0.5)
			UserInputService:SendKeyEvent(false, "T", false, game)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Mink then
				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") ~= 2 then
					if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "2")
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
						local ok2 = plr.Backpack:FindFirstChild("Flower 1")

						if not ok2 then
							ok2 = plr.Character:FindFirstChild("Flower 1")
						end

						if ok2 then
							local ok = plr.Backpack:FindFirstChild("Flower 2")

							if not ok then
								ok = plr.Character:FindFirstChild("Flower 2")
							end

							if not ok then
								_tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild("Flower 3") then
								if not plr.Character:FindFirstChild("Flower 3") then
									local getConnectionEnemiesResult_v1035 = GetConnectionEnemies("Swan Pirate")

									if getConnectionEnemiesResult_v1035 then
										while true do
											wait()
											Attack.Kill(getConnectionEnemiesResult_v1035, _G.Auto_Mink)

											if not GetBP("Flower 3") and getConnectionEnemiesResult_v1035.Parent then
												if getConnectionEnemiesResult_v1035.Humanoid.Health <= 0 or _G.Auto_Mink == false then
													break
												end
											else
												break
											end
										end
									else
										_tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
									end
								end
							end
						else
							_tp(workspace.Flower1.CFrame)
						end
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "3")
					end
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
					replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
					_G.AutoFarmChest = true
				else
					_G.AutoFarmChest = false
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Human then
				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") ~= -2 then
					if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "2")
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
						local ok2 = plr.Backpack:FindFirstChild("Flower 1")

						if not ok2 then
							ok2 = plr.Character:FindFirstChild("Flower 1")
						end

						if ok2 then
							local ok = plr.Backpack:FindFirstChild("Flower 2")

							if not ok then
								ok = plr.Character:FindFirstChild("Flower 2")
							end

							if not ok then
								_tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild("Flower 3") then
								if not plr.Character:FindFirstChild("Flower 3") then
									local getConnectionEnemiesResult_v1038 = GetConnectionEnemies("Swan Pirate")

									if getConnectionEnemiesResult_v1038 then
										while true do
											wait()
											Attack.Kill(getConnectionEnemiesResult_v1038, _G.Auto_Human)

											if plr.Backpack:FindFirstChild("Flower 3") then
												break
											elseif not getConnectionEnemiesResult_v1038.Parent or getConnectionEnemiesResult_v1038.Humanoid.Health <= 0 or _G.Auto_Human == false then
												break
											end
										end
									else
										_tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
									end
								end
							end
						else
							_tp(workspace.Flower1.CFrame)
						end
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "3")
					end
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
					replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
					local getConnectionEnemiesResult_v1039 = GetConnectionEnemies(Human_v3_Mob[1])

					if getConnectionEnemiesResult_v1039 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v1039, _G.Auto_Human)

							if getConnectionEnemiesResult_v1039.Humanoid.Health <= 0 then
								break
							elseif not getConnectionEnemiesResult_v1039.Parent or not _G.Auto_Human then
								break
							end
						end
					else
						_tp(CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625))
					end

					local getConnectionEnemiesResult_v1040 = GetConnectionEnemies(Human_v3_Mob[2])

					if getConnectionEnemiesResult_v1040 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v1040, _G.Auto_Human)

							if getConnectionEnemiesResult_v1040.Humanoid.Health <= 0 then
								break
							elseif not getConnectionEnemiesResult_v1040.Parent or not _G.Auto_Human then
								break
							end
						end
					else
						_tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
					end

					local getConnectionEnemiesResult_v1041 = GetConnectionEnemies(Human_v3_Mob[3])

					if getConnectionEnemiesResult_v1041 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v1041, _G.Auto_Human)

							if getConnectionEnemiesResult_v1041.Humanoid.Health <= 0 then
								break
							elseif not getConnectionEnemiesResult_v1041.Parent or not _G.Auto_Human then
								break
							end
						end
					else
						_tp(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Skypiea then
				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") ~= -2 then
					if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "2")
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
						local ok2 = plr.Backpack:FindFirstChild("Flower 1")

						if not ok2 then
							ok2 = plr.Character:FindFirstChild("Flower 1")
						end

						if ok2 then
							local ok = plr.Backpack:FindFirstChild("Flower 2")

							if not ok then
								ok = plr.Character:FindFirstChild("Flower 2")
							end

							if not ok then
								_tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild("Flower 3") then
								if not plr.Character:FindFirstChild("Flower 3") then
									local getConnectionEnemiesResult_v1044 = GetConnectionEnemies("Swan Pirate")

									if getConnectionEnemiesResult_v1044 then
										while true do
											wait()
											Attack.Kill(getConnectionEnemiesResult_v1044, _G.Auto_Skypiea)

											if plr.Backpack:FindFirstChild("Flower 3") then
												break
											elseif not getConnectionEnemiesResult_v1044.Parent or getConnectionEnemiesResult_v1044.Humanoid.Health <= 0 or _G.Auto_Skypiea == false then
												break
											end
										end
									else
										_tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
									end
								end
							end
						else
							_tp(workspace.Flower1.CFrame)
						end
					elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
						replicated.Remotes.CommF_:InvokeServer("Alchemist", "3")
					end
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
					replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
				elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
					for _, child in pairs(game.Players:GetChildren()) do
						if child.Name ~= plr.Name and tostring(child.Data.Race.Value) == "Skypiea" then
							while true do
								task.wait()
								_tp(child.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(math.rad(-45), 0, 0))

								if child.Humanoid.Health <= 0 then
									break
								elseif _G.Auto_Skypiea == false then
									break
								end
							end
						end
					end
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if not _G.Auto_Fish then
					return
				end

				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == -2 then
					if replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 0 then
						replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")
					elseif replicated.Remotes.CommF_:InvokeServer("Wenlocktoad", "1") == 1 then
						warn("Sea Beast Soon")
					end

					return
				end

				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 0 then
					replicated.Remotes.CommF_:InvokeServer("Alchemist", "2")

					return
				end

				if replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 1 then
					local ok2 = plr.Backpack:FindFirstChild("Flower 1")

					if not ok2 then
						ok2 = plr.Character:FindFirstChild("Flower 1")
					end

					if not ok2 then
						_tp(workspace.Flower1.CFrame)

						return
					end

					local ok = plr.Backpack:FindFirstChild("Flower 2")

					if not ok then
						ok = plr.Character:FindFirstChild("Flower 2")
					end

					if not ok then
						_tp(workspace.Flower2.CFrame)

						return
					end

					if plr.Backpack:FindFirstChild("Flower 3") then
						return
					end

					if plr.Character:FindFirstChild("Flower 3") then
						return
					end

					local getConnectionEnemiesResult_v1049 = GetConnectionEnemies("Swan Pirate")

					if getConnectionEnemiesResult_v1049 then
						while true do
							wait()
							Attack.Kill(getConnectionEnemiesResult_v1049, _G.Auto_Fish)

							if plr.Backpack:FindFirstChild("Flower 3") then
								break
							elseif not getConnectionEnemiesResult_v1049.Parent or getConnectionEnemiesResult_v1049.Humanoid.Health <= 0 or _G.Auto_Fish == false then
								break
							end
						end

						return
					end

					_tp(CFrame.new(980.0985107421875, 121.331298828125, 1287.2093505859375))
				elseif replicated.Remotes.CommF_:InvokeServer("Alchemist", "1") == 2 then
					replicated.Remotes.CommF_:InvokeServer("Alchemist", "3")
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.Lver then
			pcall(function()
				for _, descendant in pairs(workspace.Map["Temple of Time"]:GetDescendants()) do
					if descendant.Name == "ProximityPrompt" then
						fireproximityprompt(descendant, math.huge)
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.AcientOne then
				local dataTable_t29 = {
					"Reborn Skeleton",
					"Living Zombie",
					"Demonic Soul",
					"Posessed Mummy"
				}

				for i = 1, #dataTable_t29 do
					if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
						vim1:SendKeyEvent(true, "Y", false, game)
						replicated.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy")
						_tp(CFrame.new(-8987.041015625, 215.862060546875, 5886.71044921875))
					elseif plr.Character:FindFirstChild("RaceTransformed").Value == false then
						local getConnectionEnemiesResult_v1054 = GetConnectionEnemies(dataTable_t29)

						if getConnectionEnemiesResult_v1054 then
							while true do
								wait()
								Attack.Kill(getConnectionEnemiesResult_v1054, _G.AcientOne)

								if _G.AcientOne == false then
									break
								elseif getConnectionEnemiesResult_v1054.Humanoid.Health <= 0 or not getConnectionEnemiesResult_v1054.Parent then
									break
								end
							end
						else
							_tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.TPDoor then
				if tostring(plr.Data.Race.Value) == "Mink" then
					_tp(CFrame.new(29020.66015625, 14889.4267578125, -379.26828002929688))
				elseif tostring(plr.Data.Race.Value) == "Fishman" then
					_tp(CFrame.new(28224.056640625, 14889.4267578125, -210.58720397949219))
				elseif tostring(plr.Data.Race.Value) == "Cyborg" then
					_tp(CFrame.new(28492.4140625, 14894.4267578125, -422.11001586914062))
				elseif tostring(plr.Data.Race.Value) == "Skypiea" then
					_tp(CFrame.new(28967.408203125, 14918.0751953125, 234.31198120117188))
				elseif tostring(plr.Data.Race.Value) == "Ghoul" then
					_tp(CFrame.new(28672.720703125, 14889.1279296875, 454.59616088867188))
				elseif tostring(plr.Data.Race.Value) == "Human" then
					_tp(CFrame.new(29237.294921875, 14889.4267578125, -206.94955444335938))
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Complete_Trials then
				if tostring(plr.Data.Race.Value) == "Mink" then
					notween(workspace.Map.MinkTrial.Ceiling.CFrame * CFrame.new(0, -20, 0))
				end
			end
		end)
	end
end)
GetSeaBeastTrial = function()
	if not workspace.Map:FindFirstChild("FishmanTrial") then
		return nil
	end

	if workspace._WorldOrigin.Locations:FindFirstChild("Trial of Water") then
		FishmanTrial = workspace._WorldOrigin.Locations:FindFirstChild("Trial of Water")
	end

	if FishmanTrial then
		local next_ = next
		local children, children_v1057 = workspace.SeaBeasts:GetChildren()

		for _, v in next_, children, children_v1057 do
			if v:FindFirstChild("HumanoidRootPart") and (v.HumanoidRootPart.Position - FishmanTrial.Position).Magnitude <= 1500 and v.Health.Value > 0 then
				return v
			end
		end
	end
end

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.Complete_Trials and tostring(plr.Data.Race.Value) == "Fishman" and GetSeaBeastTrial() then
					while true do
						task.wait()
						spawn(function()
							_tp(CFrame.new(GetSeaBeastTrial().HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 300, GetSeaBeastTrial().HumanoidRootPart.Position.Z))
						end)
						MousePos = GetSeaBeastTrial().HumanoidRootPart.Position
						Useskills("Melee", "Z")
						Useskills("Melee", "X")
						Useskills("Melee", "C")
						wait(0.1)
						Useskills("Sword", "Z")
						Useskills("Sword", "X")
						wait(0.1)
						Useskills("Blox Fruit", "Z")
						Useskills("Blox Fruit", "X")
						Useskills("Blox Fruit", "C")
						wait(0.1)
						Useskills("Gun", "Z")
						Useskills("Gun", "X")

						if _G.Complete_Trials == false then
							break
						elseif not GetSeaBeastTrial() then
							break
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Complete_Trials then
				if tostring(plr.Data.Race.Value) == "Cyborg" then
					_tp(workspace.Map.CyborgTrial.Floor.CFrame * CFrame.new(0, 500, 0))
				end
			end
		end)
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.Complete_Trials then
					if tostring(plr.Data.Race.Value) == "Skypiea" then
						notween(workspace.Map.SkyTrial.Model.FinishPart.CFrame)
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(0.1) do
		pcall(function()
			if _G.Complete_Trials and (tostring(plr.Data.Race.Value) == "Human" or tostring(plr.Data.Race.Value) == "Ghoul") then
				local getConnectionEnemiesResult_v1060 = GetConnectionEnemies({
					"Ancient Vampire",
					"Ancient Zombie"
				})

				if getConnectionEnemiesResult_v1060 then
					while true do
						wait()
						Attack.Kill(getConnectionEnemiesResult_v1060, _G.Complete_Trials)

						if _G.Complete_Trials == false then
							break
						elseif not getConnectionEnemiesResult_v1060.Parent or getConnectionEnemiesResult_v1060.Humanoid.Health <= 0 then
							break
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.Defeating then
				for _, child in pairs(workspace.Characters:GetChildren()) do
					if child.Name ~= plr.Name and child.Humanoid.Health > 0 and child:FindFirstChild("HumanoidRootPart") and child.Parent and (Root.Position - child.HumanoidRootPart.Position).Magnitude <= 250 then
						while true do
							task.wait()
							EquipWeapon(_G.SelectWeapon)
							_tp(child.HumanoidRootPart.CFrame * CFrame.new(0, 0, 15))
							sethiddenproperty(plr, "SimulationRadius", math.huge)

							if _G.Defeating == false then
								break
							elseif child.Humanoid.Health <= 0 or not child.Parent or not child:FindFirstChild("HumanoidRootPart") or not child:FindFirstChild("Humanoid") then
								break
							end
						end
					end
				end
			end
		end)
	end
end)

do
	printBeltName = function(printBeltNameArgument1_p98)
		if type(printBeltNameArgument1_p98) == "table" and printBeltNameArgument1_p98.Quest.BeltName then
			return printBeltNameArgument1_p98.Quest.BeltName
		end
	end
end

spawn(function()
	while wait(Sec) do
		if _G.Dojoo then
			pcall(function()
				local dataTable_t30 = { {
					NPC = "Dojo Trainer",
					Command = "RequestQuest"
				} }
				local response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))
				local printBeltNameResult_v1065 = printBeltName(response)

				if debug == false and not response and not printBeltNameResult_v1065 then
					_tp(CFrame.new(5865.0234375, 1208.3154296875, 871.15185546875))
					debug = true
				elseif debug == true and (CFrame.new(5865.0234375, 1208.3154296875, 871.15185546875).Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 50 then
					if printBeltNameResult_v1065 == "White" then
						local getConnectionEnemiesResult_v1066 = GetConnectionEnemies("Skull Slayer")

						if getConnectionEnemiesResult_v1066 then
							while true do
								task.wait()
								Attack.Kill(getConnectionEnemiesResult_v1066, _G.Dojoo)
								response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

								if response then
									if not _G.Dojoo or not Attack.Alive(getConnectionEnemiesResult_v1066) then
										break
									end
								else
									break
								end
							end
						else
							_tp(CFrame.new(-16759.58984375, 71.283767700195312, 1595.3399658203125))
						end
					elseif printBeltNameResult_v1065 == "Yellow" then
						while true do
							task.wait(1)
							_G.SeaBeast1 = true
							_G.TerrorShark = true
							_G.Shark = true
							_G.Piranha = true
							_G.MobCrew = true
							_G.FishBoat = true
							_G.SailBoats = true
							response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

							if _G.Dojoo then
								if not response then
									break
								end
							else
								break
							end
						end

						_G.SeaBeast1 = false
						_G.TerrorShark = false
						_G.Shark = false
						_G.Piranha = false
						_G.MobCrew = false
						_G.FishBoat = false
						_G.SailBoats = false
					elseif printBeltNameResult_v1065 == "Green" then
						while true do
							task.wait(1)
							_G.SailBoats = true
							response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

							if _G.Dojoo then
								if not response then
									break
								end
							else
								break
							end
						end

						_G.SailBoats = false
					elseif printBeltNameResult_v1065 == "Purple" then
						while true do
							task.wait(1)
							_G.FarmEliteHunt = true
							response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

							if _G.Dojoo then
								if not response then
									break
								end
							else
								break
							end
						end

						_G.FarmEliteHunt = false
					elseif printBeltNameResult_v1065 == "Red" then
						while true do
							task.wait(1)
							_G.SailBoats = true
							_G.FishBoat = true
							response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

							if _G.Dojoo then
								if not response then
									break
								end
							else
								break
							end
						end

						_G.SailBoats = false
						_G.FishBoat = false
					elseif printBeltNameResult_v1065 == "Black" then
						repeat
							task.wait(1)

							local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland")
							local Core_, ActivationPrompt

							if PrehistoricIsland then
								_G.Prehis_Find = true

								if PrehistoricIsland and PrehistoricIsland:FindFirstChild("Core") then
									Core_ = PrehistoricIsland.Core

									if Core_:FindFirstChild("ActivationPrompt") then
										ActivationPrompt = PrehistoricIsland.Core.ActivationPrompt

										if ActivationPrompt:FindFirstChild("ProximityPrompt", true) then
											_G.Prehis_Skills = false
											_G.Prehis_Find = true
										else
											_G.Prehis_Skills = true
											_G.Prehis_Find = false
										end
									else
										_G.Prehis_Skills = true
										_G.Prehis_Find = false
										response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

										if not _G.Dojoo or not response then
											break
										end
									end
								else
									_G.Prehis_Skills = true
									_G.Prehis_Find = false
									response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

									if not _G.Dojoo or not response then
										break
									end
								end

								response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

								if not _G.Dojoo or not response then
									break
								end
							elseif workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
								_G.Prehis_Find = true

								if PrehistoricIsland and PrehistoricIsland:FindFirstChild("Core") then
									Core_ = PrehistoricIsland.Core

									if Core_:FindFirstChild("ActivationPrompt") then
										ActivationPrompt = PrehistoricIsland.Core.ActivationPrompt

										if ActivationPrompt:FindFirstChild("ProximityPrompt", true) then
											_G.Prehis_Skills = false
											_G.Prehis_Find = true
										else
											_G.Prehis_Skills = true
											_G.Prehis_Find = false
										end
									else
										_G.Prehis_Skills = true
										_G.Prehis_Find = false
										response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

										if not _G.Dojoo or not response then
											break
										end
									end
								else
									_G.Prehis_Skills = true
									_G.Prehis_Find = false
									response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))

									if not _G.Dojoo or not response then
										break
									end
								end
							else
								_G.Prehis_Find = true
								_G.Prehis_Skills = false
							end

							response = replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack(dataTable_t30))
						until not _G.Dojoo or not response

						_G.Prehis_Find = PrehisUser.Find
						_G.Prehis_Skills = PrehisUser.Skills
					elseif printBeltNameResult_v1065 == "Orange" or printBeltNameResult_v1065 == "Blue" then
						return nil
					end
				end

				if not response then
					debug = false
					replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
						NPC = "Dojo Trainer",
						Command = "ClaimQuest"
					} }))
				end
			end)
		end
	end
end)
checkQuesta = function()
	local dataTable_t31 = { {
		Context = "Check"
	} }
	local response

	pcall(function()
		game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack({ {
			Context = "RequestQuest"
		} }))
	end)

	local _ = pcall(function()
		response = game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RF/DragonHunter"):InvokeServer(unpack(dataTable_t31))
	end)
	local isEnabled_v1074 = false
	local localValue1075_v1075
	local localValue1076_v1076
	local localValue11_n11

	if response and response.Text then
		isEnabled_v1074 = true

		local Text = response.Text

		if string.find(tostring(Text), "Defeat") then
			localValue11_n11 = 1
			localValue1075_v1075 = tonumber(string.sub(tostring(Text), 8, 9))

			for _, v in pairs({
				"Hydra Enforcer",
				"Venomous Assailant"
			}) do
				if string.find(Text, v) then
					localValue1076_v1076 = v

					break
				end
			end
		elseif string.find(tostring(Text), "Destroy") then
			localValue1075_v1075 = 10
			localValue11_n11 = 2
			localValue1076_v1076 = nil
		end
	end

	return isEnabled_v1074, localValue1076_v1076, localValue1075_v1075, localValue11_n11
end
BackTODoJo = function()
	for _, child in pairs(game:GetService("Players").LocalPlayer.PlayerGui.Notifications:GetChildren()) do
		if child.Name == "NotificationTemplate" and string.find(child.Text, "Head back to the Dojo to complete more tasks") then
			return true
		end
	end

	return false
end
DragonMobClear = function(dragonMobClearArgument1_p99, dragonMobClearArgument2_p100, dragonMobClearArgument3_p101)
	if workspace.Enemies:FindFirstChild(dragonMobClearArgument2_p100) then
		for _, child in pairs(workspace.Enemies:GetChildren()) do
			if child.Name == dragonMobClearArgument2_p100 and Attack.Alive(child) and dragonMobClearArgument1_p99 then
				Attack.Kill(child, dragonMobClearArgument1_p99)
			end
		end
	else
		_tp(dragonMobClearArgument3_p101)
	end
end
GetQuestDracoLevel = function()
	return replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
		NPC = "Dragon Wizard",
		Command = "Upgrade"
	} }))
end
spawn(function()
	while wait() do
		if _G.FarmBlazeEM then
			local exitTo

			repeat
				pcall(function()
					local checkQuestaResult1_v1086, checkQuestaResult2_v1087, _, checkQuestaResult3_v1089 = checkQuesta()

					if checkQuestaResult1_v1086 ~= true or BackTODoJo() then
						_tp(CFrame.new(5813, 1208, 884))
						DragonMobClear(false, nil, nil)
					elseif checkQuestaResult3_v1089 ~= 1 then
						if checkQuestaResult3_v1089 == 2 then
							if workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true) then
								repeat
									wait()
									spawn(function()
										_tp(workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).CFrame * CFrame.new(4, 0, 0))
									end)

									if (workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position - Root.Position).Magnitude <= 200 then
										MousePos = workspace.Map.Waterfall.IslandModel:FindFirstChild("Meshes/bambootree", true).Position
										Useskills("Melee", "Z")
										Useskills("Melee", "X")
										Useskills("Melee", "C")
										wait(0.5)
										Useskills("Sword", "Z")
										Useskills("Sword", "X")
										wait(0.5)
										Useskills("Blox Fruit", "Z")
										Useskills("Blox Fruit", "X")
										Useskills("Blox Fruit", "C")
										wait(0.5)
										Useskills("Gun", "Z")
										Useskills("Gun", "X")
									end
								until not _G.FarmBlazeEM or BackTODoJo()
							end
						end
					elseif checkQuestaResult2_v1087 == "Hydra Enforcer" or checkQuestaResult2_v1087 == "Venomous Assailant" then
						while true do
							wait()
							DragonMobClear(true, checkQuestaResult2_v1087, CFrame.new(4620.61572265625, 1002.2954711914062, 399.08688354492188))

							if _G.FarmBlazeEM then
								if BackTODoJo() then
									break
								end
							else
								break
							end
						end
					end
				end)
				exitTo = nil

				while wait() do
					if _G.FarmBlazeEM then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.FarmBlazeEM then
			local exitTo

			repeat
				pcall(function()
					if workspace.EmberTemplate:FindFirstChild("Part") then
						game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.EmberTemplate.Part.CFrame
					end
				end)
				exitTo = nil

				while wait(0.1) do
					if _G.FarmBlazeEM then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.UPGDrago then
					if GetQuestDracoLevel() == false then
						return nil
					end

					if GetQuestDracoLevel() == true then
						if (CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375).Position - Root.Position).Magnitude >= 300 then
							_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
						else
							_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
							replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
								NPC = "Dragon Wizard",
								Command = "Upgrade"
							} }))
						end
					end
				end
			end)
		end
	end)
end

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.DragoV1 and GetM("Dragon Egg") <= 0 then
					while true do
						wait()
						_G.Prehis_Find = true
						_G.Prehis_Skills = true
						_G.Prehis_DE = true

						if _G.DragoV1 then
							if GetM("Dragon Egg") >= 1 then
								break
							end
						else
							break
						end
					end

					_G.Prehis_Find = PrehisUser.Find
					_G.Prehis_Skills = PrehisUser.Skills
					_G.Prehis_DE = PrehisUser.DE
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.AutoFireFlowers then
			local FireFlowers = workspace:FindFirstChild("FireFlowers")
			local getConnectionEnemiesResult_v1092 = GetConnectionEnemies("Forest Pirate")

			if getConnectionEnemiesResult_v1092 then
				while true do
					wait()
					Attack.Kill(getConnectionEnemiesResult_v1092, _G.AutoFireFlowers)

					if _G.AutoFireFlowers then
						if not getConnectionEnemiesResult_v1092.Parent or getConnectionEnemiesResult_v1092.Humanoid.Health <= 0 or FireFlowers then
							break
						end
					else
						break
					end
				end
			else
				_tp(CFrame.new(-13206.452148438, 425.89199829102, -7964.5537109375))
			end

			if FireFlowers then
				for _, child in pairs(FireFlowers:GetChildren()) do
					if child:IsA("Model") and child.PrimaryPart then
						local Position = child.PrimaryPart.Position

						if (Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 then
							vim1:SendKeyEvent(true, "E", false, game)
							wait(1.5)
							vim1:SendKeyEvent(false, "E", false, game)
						else
							_tp(CFrame.new(Position))
						end
					end
				end
			end
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.DragoV3 then
				repeat
					wait()
					_G.DangerSc = "Lv Infinite"
					_G.SailBoats = true
					_G.TerrorShark = true
				until not _G.DragoV3

				_G.DangerSc = "Lv 1"
				_G.SailBoats = false
				_G.TerrorShark = false
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Relic123 then
			pcall(function()
				if workspace.Map:FindFirstChild("DracoTrial") then
					replicated.Remotes.DracoTrial:InvokeServer()
					wait(0.5)

					while true do
						wait()
						_tp(CFrame.new(-39934.9765625, 10685.359375, 22999.34375))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-39934.9765625, 10685.359375, 22999.34375).Position then
								break
							end
						else
							break
						end
					end

					while true do
						wait()
						_tp(CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-40511.25390625, 9376.4013671875, 23458.37890625).Position then
								break
							end
						else
							break
						end
					end

					wait(2.5)

					while true do
						wait()
						_tp(CFrame.new(-39914.65625, 10685.384765625, 23000.177734375))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-39914.65625, 10685.384765625, 23000.177734375).Position then
								break
							end
						else
							break
						end
					end

					while true do
						wait()
						_tp(CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-40045.83203125, 9376.3984375, 22791.287109375).Position then
								break
							end
						else
							break
						end
					end

					wait(2.5)

					while true do
						wait()
						_tp(CFrame.new(-39908.5, 10685.4052734375, 22990.04296875))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-39908.5, 10685.4052734375, 22990.04296875).Position then
								break
							end
						else
							break
						end
					end

					while true do
						wait()
						_tp(CFrame.new(-39609.5, 9376.400390625, 23472.94335975))

						if _G.Relic123 then
							if Root.Position == CFrame.new(-39609.5, 9376.400390625, 23472.94335975).Position then
								break
							end
						else
							break
						end
					end
				else
					local TrialTeleport = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

					if TrialTeleport then
						if TrialTeleport:IsA("Part") then
							_tp(CFrame.new(TrialTeleport.Position))
						end
					end
				end
			end)
		end
	end
end)

do
	spawn(function()
		while wait(Sec) do
			pcall(function()
				local _
				local state = 1
				local localValue32_t32, localValue1102_v1102, localValue12_n12, localValue1104_v1104, localValue1105_v1105, forIndex, forLimit, forStep, localValue1109_v1109, localValue1110_v1110

				while true do
					if state == 1 then
						if _G.TrainDrago then
							state = 3
						else
							state = 2
						end
					else
						if state == 2 then
							return
						end

						if state == 3 then
							localValue32_t32 = {
								"Venomous Assailant",
								"Hydra Enforcer"
							}
							localValue1102_v1102 = #localValue32_t32
							localValue12_n12 = 1
							localValue1104_v1104 = localValue1102_v1102 + 0
							localValue1105_v1105 = 1 - localValue12_n12
							state = 4
						else
							local localValue1111_v1111

							if state == 4 then
								forIndex, forLimit, forStep = 1, localValue1102_v1102, 1

								if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
									localValue1111_v1111 = forIndex
									state = 6
								else
									state = 21
								end
							elseif state == 5 then
								forIndex += forStep

								if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
									localValue1111_v1111 = forIndex
									state = 6
								else
									state = 21
								end
							elseif state == 6 then
								if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
									state = 16
								else
									state = 7
								end
							elseif state == 7 then
								if plr.Character:FindFirstChild("RaceTransformed").Value == false then
									state = 8
								else
									state = 5
								end
							elseif state == 8 then
								localValue1109_v1109 = GetConnectionEnemies(localValue32_t32)

								if localValue1109_v1109 then
									state = 23
								else
									state = 9
								end
							elseif state == 9 then
								_tp(CFrame.new(4620.61572265625, 1002.2954711914062, 399.08688354492188))
								state = 10
							elseif state == 10 then
								localValue1105_v1105 += localValue12_n12

								if localValue12_n12 <= 0 then
									state = 11
								else
									state = 13
								end
							elseif state == 11 then
								if localValue1105_v1105 >= localValue1104_v1104 then
									state = 12
								else
									state = 21
								end
							elseif state == 12 then
								state = 15
							elseif state == 13 then
								if localValue1105_v1105 <= localValue1104_v1104 then
									state = 14
								else
									state = 21
								end
							elseif state == 14 then
								state = 15
							elseif state == 15 then
								if plr.Character:FindFirstChild("RaceEnergy").Value == 1 then
									state = 16
								else
									state = 17
								end
							elseif state == 16 then
								vim1:SendKeyEvent(true, "Y", false, game)
								replicated.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2)
								_tp(CFrame.new(4620.61572265625, 1002.2954711914062, 399.08688354492188))
								state = 10
							elseif state == 17 then
								if plr.Character:FindFirstChild("RaceTransformed").Value == false then
									state = 18
								else
									state = 10
								end
							elseif state == 18 then
								localValue1110_v1110 = GetConnectionEnemies(localValue32_t32)

								if localValue1110_v1110 then
									state = 19
								else
									state = 9
								end
							elseif state == 19 then
								wait()
								Attack.Kill(localValue1110_v1110, _G.TrainDrago)

								if _G.TrainDrago == false then
									state = 10
								else
									state = 20
								end
							elseif state == 20 then
								if not (localValue1110_v1110.Humanoid.Health <= 0) and localValue1110_v1110.Parent then
									state = 19
								else
									state = 10
								end
							elseif state == 21 then
								state = 22
							else
								if state == 22 then
									return
								end

								if state == 23 then
									wait()
									Attack.Kill(localValue1109_v1109, _G.TrainDrago)

									if _G.TrainDrago == false then
										state = 5
									else
										state = 24
									end
								elseif state == 24 then
									if not (localValue1109_v1109.Humanoid.Health <= 0) and localValue1109_v1109.Parent then
										state = 23
									else
										state = 5
									end
								end
							end
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.TpDrago_Prehis then
			local TrialTeleport = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

			if TrialTeleport and TrialTeleport:IsA("Part") then
				_tp(CFrame.new(TrialTeleport.Position))
			end
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.BuyDrago then
			pcall(function()
				if (CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375).Position - Root.Position).Magnitude >= 300 then
					_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
				else
					_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
					replicated.Modules.Net:FindFirstChild("RF/InteractDragonQuest"):InvokeServer(unpack({ {
						NPC = "Dragon Wizard",
						Command = "DragonRace"
					} }))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.DT_Uzoth then
			local cFrame3 = CFrame.new(5661.89014, 1211.31909, 864.836731, 0.811413169, -1.36805838e-08, -0.584473014, 4.75227395e-08, 1, 4.25682458e-08, 0.584473014, -6.23161966e-08, 0.811413169)

			_tp(cFrame3)

			if (cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 25 then
				replicated.Modules.Net["RF/InteractDragonQuest"]:InvokeServer({
					NPC = "Uzoth",
					Command = "Upgrade"
				})
			end
		end
	end
end)

do
	task.spawn(function()
		local rfCraft = game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]

		while task.wait(0.3) do
			if getgenv().AutoCraftVolcanic then
				pcall(function()
					rfCraft:InvokeServer("PossibleHardcode", "Volcanic Magnet")
				end)
				getgenv().AutoCraftVolcanic = false
			end
		end
	end)
end

spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Prehis_Find then
				local Character = plr.Character

				if not Character then
					return
				end

				local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
				local Humanoid = Character:FindFirstChild("Humanoid")

				if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
					return
				end

				local PrehistoricIsland = workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island", true)

				if PrehistoricIsland then
					local HeadTeleport = PrehistoricIsland:FindFirstChild("HeadTeleport", true) or PrehistoricIsland:FindFirstChild("Teleport_Head", true) or PrehistoricIsland:FindFirstChild("Head", true)

					if HeadTeleport then
						local CFrame_ = HeadTeleport.CFrame
						local position_v1121 = CFrame_.Position - CFrame_.LookVector * 40 + Vector3.new(0, 20, 0)

						if (position_v1121 - HumanoidRootPart.Position).Magnitude > 30 then
							_tp(CFrame.new(position_v1121))
						end
					else
						local Position = PrehistoricIsland.CFrame.Position

						_tp(CFrame.new(Position - (Position - HumanoidRootPart.Position).Unit * 250 + Vector3.new(0, 60, 0)))
					end
				else
					local checkBoatResult_v1123 = CheckBoat()

					if not checkBoatResult_v1123 then
						local cFrame3 = CFrame.new(-16927.451, 9.086, 433.864)

						TeleportToTarget(cFrame3)

						if (cFrame3.Position - HumanoidRootPart.Position).Magnitude <= 10 then
							replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat or "Guardian")
						end

						return
					end

					if Humanoid.Sit == false then
						_tp(checkBoatResult_v1123.VehicleSeat.CFrame * CFrame.new(0, 1, 0))

						return
					end

					local cFrame3 = CFrame.new(-10000000, 31, 37016.25)

					targetDestination = cFrame3

					if CheckEnemiesBoat() or CheckTerrorShark() or CheckPirateGrandBrigade() then
						_tp(CFrame.new(-10000000, 150, 37016.25))
					else
						_tp(cFrame3)
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		if _G.AutoStartPrehistoric then
			pcall(function()
				if workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island", true) then
					local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland", true)

					if PrehistoricIsland and PrehistoricIsland:FindFirstChild("Core") then
						local ActivationPrompt = PrehistoricIsland.Core:FindFirstChild("ActivationPrompt", true)

						if ActivationPrompt and ActivationPrompt:FindFirstChild("ProximityPrompt") then
							if plr:DistanceFromCharacter(ActivationPrompt.CFrame.Position) <= 150 then
								fireproximityprompt(ActivationPrompt.ProximityPrompt, math.huge)
								vim1:SendKeyEvent(true, "E", false, game)
								wait(1.5)
								vim1:SendKeyEvent(false, "E", false, game)
							end

							_tp(ActivationPrompt.CFrame)
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.3) do
		if _G.Prehis_Skills then
			pcall(function()
				local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland")

				if not PrehistoricIsland then
					return
				end

				for _, descendant in pairs(PrehistoricIsland:GetDescendants()) do
					if descendant:IsA("BasePart") or descendant:IsA("MeshPart") then
						if descendant.Name:lower():find("lava") then
							descendant:Destroy()
						end
					end
				end

				local Core_ = PrehistoricIsland:FindFirstChild("Core")

				if Core_ then
					local InteriorLava = Core_:FindFirstChild("InteriorLava")

					if InteriorLava then
						InteriorLava:Destroy()
					end
				end

				local TrialTeleport = PrehistoricIsland:FindFirstChild("TrialTeleport")

				for _, descendant in pairs(PrehistoricIsland:GetDescendants()) do
					if descendant.Name == "TouchInterest" and (not TrialTeleport or not descendant:IsDescendantOf(TrialTeleport)) then
						descendant.Parent:Destroy()
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Prehis_Skills then
			pcall(function()
				local getConnectionEnemiesResult_v1136 = GetConnectionEnemies("Lava Golem")

				if getConnectionEnemiesResult_v1136 and getConnectionEnemiesResult_v1136:FindFirstChild("Humanoid") then
					while true do
						wait(0.1)
						Attack.Kill(getConnectionEnemiesResult_v1136, true)
						getConnectionEnemiesResult_v1136.Humanoid:ChangeState(15)

						if _G.Prehis_Skills then
							if not getConnectionEnemiesResult_v1136.Parent or getConnectionEnemiesResult_v1136.Humanoid.Health <= 0 then
								break
							end
						else
							break
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.Prehis_Skills then
			pcall(function()
				local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland")

				if not PrehistoricIsland then
					return
				end

				local Core_ = PrehistoricIsland:FindFirstChild("Core")

				if not Core_ then
					return
				end

				local VolcanoRocks = Core_:FindFirstChild("VolcanoRocks")

				if not VolcanoRocks then
					return
				end

				for _, child in pairs(VolcanoRocks:GetChildren()) do
					local VFXLayer = child:FindFirstChild("VFXLayer")
					local At0 = VFXLayer and VFXLayer:FindFirstChild("At0")
					local Glow = At0 and At0:FindFirstChild("Glow")

					if Glow and Glow.Enabled then
						repeat
							wait(0.1)
							_tp(VFXLayer.CFrame)

							if plr:DistanceFromCharacter(VFXLayer.CFrame.Position) <= 150 then
								MousePos = VFXLayer.CFrame.Position
								Useskills("Melee", "Z")
								wait(0.4)
								Useskills("Melee", "X")
								wait(0.4)
								Useskills("Melee", "C")
								wait(0.4)
								Useskills("Blox Fruit", "Z")
								wait(0.4)
								Useskills("Blox Fruit", "X")
								wait(0.4)
								Useskills("Blox Fruit", "C")
							end
						until not _G.Prehis_Skills or not Glow.Enabled
					end
				end
			end)
		end
	end
end)
spawn(function()
	while task.wait(Sec or 0.1) do
		if _G.KillAuraFull then
			pcall(function()
				local LocalPlayer2 = game.Players.LocalPlayer
				local Character = LocalPlayer2.Character
				local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				sethiddenproperty(LocalPlayer2, "SimulationRadius", math.huge)

				for _, child in pairs(workspace.Enemies:GetChildren()) do
					if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") then
						if (child.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude <= (Range or 100) and child.Humanoid.Health > 0 then
							child.Humanoid.Health = 0
							child.HumanoidRootPart.CanCollide = false
							child:BreakJoints()
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Prehis_DB then
				if workspace:FindFirstChild("DinoBone") then
					for _, child in pairs(workspace:GetChildren()) do
						if child.Name == "DinoBone" then
							_tp(child.CFrame)
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Prehis_DE then
				local PrehistoricIsland = workspace.Map:FindFirstChild("PrehistoricIsland")

				if PrehistoricIsland and PrehistoricIsland:FindFirstChild("Core") then
					if PrehistoricIsland.Core:FindFirstChild("SpawnedDragonEggs") then
						local DragonEgg = PrehistoricIsland.Core.SpawnedDragonEggs:FindFirstChild("DragonEgg")

						if DragonEgg and DragonEgg:FindFirstChild("Molten") then
							if DragonEgg.Molten:FindFirstChild("ProximityPrompt") then
								_tp(DragonEgg.Molten.CFrame)
								fireproximityprompt(DragonEgg.Molten.ProximityPrompt, 30)
							end
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.ResetPH then
				local TrialTeleport = workspace.Map.PrehistoricIsland:FindFirstChild("TrialTeleport")

				if TrialTeleport and TrialTeleport:FindFirstChild("TouchInterest") then
					if tick() - (getgenv().LastPHReset or 0) > 10 then
						getgenv().LastPHReset = tick()
						plr.Character.Humanoid.Health = 0
					end
				elseif workspace:FindFirstChild("DinoBone") then
					for _, child in pairs(workspace:GetChildren()) do
						if child.Name == "DinoBone" then
							_tp(child.CFrame)
						end
					end
				end
			end
		end)
	end
end)
ListSeaBoat = {
	"Guardian",
	"PirateGrandBrigade",
	"MarineGrandBrigade",
	"PirateBrigade",
	"MarineBrigade",
	"PirateSloop",
	"MarineSloop",
	"Beast Hunter"
}
ListSeaZone = {
	"Lv 1",
	"Lv 2",
	"Lv 3",
	"Lv 4",
	"Lv 5",
	"Lv 6",
	"Lv Infinite"
}

do
	spawn(function()
		while wait() do
			pcall(function()
				if getgenv().AutoPressW then
					if game.Players.LocalPlayer.Character:WaitForChild("Humanoid").Sit == true then
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "W", false, game)
					end
				end
			end)
		end
	end)
end

do
	spawn(function()
		while wait() do
			pcall(function()
				for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
					for _, descendant in pairs(child:GetDescendants()) do
						if descendant:IsA("BasePart") then
							if getgenv().NoClipShip or getgenv().FindPrehistoric then
								descendant.CanCollide = false
							else
								descendant.CanCollide = true
							end
						end
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait() do
		if _G.SailBoats then
			pcall(function()
				local checkBoatResult_v1161 = CheckBoat()

				if not checkBoatResult_v1161 and (not CheckShark() or not _G.Shark) and (not CheckTerrorShark() or not _G.TerrorShark) and (not CheckFishCrew() or not _G.MobCrew) and (not CheckPiranha() or not _G.Piranha) and (not CheckEnemiesBoat() or not _G.FishBoat) and (not CheckSeaBeast() or not _G.SeaBeast1) and (not _G.PGB or not CheckPirateGrandBrigade()) and (not _G.HCM or not CheckHauntedCrew()) and (not _G.Leviathan1 or not CheckLeviathan()) then
					local cFrame3 = CFrame.new(-16927.451, 9.086, 433.864)

					TeleportToTarget(cFrame3)

					if (cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
						replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
					end
				elseif checkBoatResult_v1161 and (not CheckShark() or not _G.Shark) and (not CheckTerrorShark() or not _G.TerrorShark) and (not CheckFishCrew() or not _G.MobCrew) and (not CheckPiranha() or not _G.Piranha) and (not CheckEnemiesBoat() or not _G.FishBoat) then
					if (not CheckSeaBeast() or not _G.SeaBeast1) and (not _G.PGB or not CheckPirateGrandBrigade()) and (not _G.HCM or not CheckHauntedCrew()) and (not _G.Leviathan1 or not CheckLeviathan()) then
						if plr.Character.Humanoid.Sit == false then
							_tp(checkBoatResult_v1161.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
						else
							if _G.DangerSc == "Lv 1" then
								CFrameSelectedZone = CFrame.new(-21998.375, 30.0006084, -682.309143)
							elseif _G.DangerSc == "Lv 2" then
								CFrameSelectedZone = CFrame.new(-26779.5215, 30.0005474, -822.858032)
							elseif _G.DangerSc == "Lv 3" then
								CFrameSelectedZone = CFrame.new(-31171.957, 30.0001011, -2256.93774)
							elseif _G.DangerSc == "Lv 4" then
								CFrameSelectedZone = CFrame.new(-34054.6875, 30.2187767, -2560.12012)
							elseif _G.DangerSc == "Lv 5" then
								CFrameSelectedZone = CFrame.new(-38887.5547, 30.0004578, -2162.99023)
							elseif _G.DangerSc == "Lv 6" then
								CFrameSelectedZone = CFrame.new(-44541.7617, 30.0003204, -1244.8584)
							elseif _G.DangerSc == "Lv Infinite" then
								CFrameSelectedZone = CFrame.new(-10000000, 31, 37016.25)
							end

							while true do
								wait()

								if not _G.FishBoat and CheckEnemiesBoat() or not _G.PGB and CheckPirateGrandBrigade() or not _G.TerrorShark and CheckTerrorShark() then
									_tp(CFrameSelectedZone * CFrame.new(0, 150, 0))
								else
									_tp(CFrameSelectedZone)
								end

								if _G.SailBoats ~= false and (not CheckShark() or not _G.Shark) and (not CheckTerrorShark() or not _G.TerrorShark) and (not CheckFishCrew() or not _G.MobCrew) and (not CheckPiranha() or not _G.Piranha) and (not CheckSeaBeast() or not _G.SeaBeast1) and (not CheckEnemiesBoat() or not _G.FishBoat) and (not _G.Leviathan1 or not CheckLeviathan()) and (not _G.HCM or not CheckHauntedCrew()) and (not _G.PGB or not CheckPirateGrandBrigade()) then
									if plr.Character:WaitForChild("Humanoid").Sit ~= false then
										continue
									end
								end

								break
							end

							plr.Character.Humanoid.Sit = false
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		pcall(function()
			for _, child in pairs(workspace.Boats:GetChildren()) do
				for _, descendant in pairs(workspace.Boats[child.Name]:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if _G.SailBoats or _G.Prehis_Find or _G.FindMirage or _G.SailBoat_Hydra or _G.AutofindKitIs then
							descendant.CanCollide = false
						else
							descendant.CanCollide = true
						end
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.Shark then
				local dataTable_t33 = { "Shark" }

				if CheckShark() then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if table.find(dataTable_t33, child.Name) and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.Kill(child, _G.Shark)

								if _G.Shark == false then
									break
								elseif not child.Parent or child.Humanoid.Health <= 0 then
									break
								end
							end
						end
					end
				end
			end

			if _G.TerrorShark then
				local dataTable_t34 = { "Terrorshark" }

				if CheckTerrorShark() then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if table.find(dataTable_t34, child.Name) and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.KillSea(child, _G.TerrorShark)

								if _G.TerrorShark == false then
									break
								elseif not child.Parent or child.Humanoid.Health <= 0 then
									break
								end
							end
						end
					end
				end
			end

			if _G.Piranha then
				local dataTable_t35 = { "Piranha" }

				if CheckPiranha() then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if table.find(dataTable_t35, child.Name) and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.Kill(child, _G.Piranha)

								if _G.Piranha == false then
									break
								elseif not child.Parent or child.Humanoid.Health <= 0 then
									break
								end
							end
						end
					end
				end
			end

			if _G.MobCrew then
				local dataTable_t36 = { "Fish Crew Member" }

				if CheckFishCrew() then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if table.find(dataTable_t36, child.Name) and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.Kill(child, _G.MobCrew)

								if _G.MobCrew == false then
									break
								elseif not child.Parent or child.Humanoid.Health <= 0 then
									break
								end
							end
						end
					end
				end
			end

			if _G.HCM then
				local dataTable_t37 = { "Haunted Crew Member" }

				if CheckHauntedCrew() then
					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if table.find(dataTable_t37, child.Name) and Attack.Alive(child) then
							while true do
								task.wait()
								Attack.Kill(child, _G.HCM)

								if _G.HCM == false then
									break
								elseif not child.Parent or child.Humanoid.Health <= 0 then
									break
								end
							end
						end
					end
				end
			end

			if _G.SeaBeast1 then
				if workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
					for _, child in pairs(workspace.SeaBeasts:GetChildren()) do
						if child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Health") and child.Health.Value > 0 then
							repeat
								task.wait()
								spawn(function()
									_tp(CFrame.new(child.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 200, child.HumanoidRootPart.Position.Z))
								end)

								if plr:DistanceFromCharacter(child.HumanoidRootPart.CFrame.Position) <= 500 then
									AitSeaSkill_Custom = child.HumanoidRootPart.CFrame
									MousePos = AitSeaSkill_Custom.Position

									if CheckF() then
										weaponSc("Blox Fruit")
										Useskills("Blox Fruit", "Z")
										Useskills("Blox Fruit", "X")
										Useskills("Blox Fruit", "C")
									else
										Useskills("Melee", "Z")
										Useskills("Melee", "X")
										Useskills("Melee", "C")
										wait(0.1)
										Useskills("Sword", "Z")
										Useskills("Sword", "X")
										wait(0.1)
										Useskills("Blox Fruit", "Z")
										Useskills("Blox Fruit", "X")
										Useskills("Blox Fruit", "C")
										wait(0.1)
										Useskills("Gun", "Z")
										Useskills("Gun", "X")
									end
								end
							until _G.SeaBeast1 == false or not child:FindFirstChild("HumanoidRootPart") or not child.Parent or child.Health.Value <= 0
						end
					end
				end
			end

			if _G.Leviathan1 then
				if workspace.SeaBeasts:FindFirstChild("Leviathan") then
					for _, child in pairs(workspace.SeaBeasts:GetChildren()) do
						if child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Leviathan Segment") and child:FindFirstChild("Health") and child.Health.Value > 0 then
							repeat
								task.wait()
								spawn(function()
									_tp(CFrame.new(child.HumanoidRootPart.Position.X, game:GetService("Workspace").Map["WaterBase-Plane"].Position.Y + 200, child.HumanoidRootPart.Position.Z))
								end)

								if plr:DistanceFromCharacter(child.HumanoidRootPart.CFrame.Position) <= 500 then
									MousePos = child:FindFirstChild("Leviathan Segment").Position

									if CheckF() then
										weaponSc("Blox Fruit")
										Useskills("Blox Fruit", "Z")
										Useskills("Blox Fruit", "X")
										Useskills("Blox Fruit", "C")
									else
										Useskills("Melee", "Z")
										Useskills("Melee", "X")
										Useskills("Melee", "C")
										wait(0.1)
										Useskills("Sword", "Z")
										Useskills("Sword", "X")
										wait(0.1)
										Useskills("Blox Fruit", "Z")
										Useskills("Blox Fruit", "X")
										Useskills("Blox Fruit", "C")
										wait(0.1)
										Useskills("Gun", "Z")
										Useskills("Gun", "X")
									end
								end
							until _G.Leviathan1 == false or not child:FindFirstChild("HumanoidRootPart") or not child.Parent or child.Health.Value <= 0
						end
					end
				end
			end

			if _G.FishBoat and CheckEnemiesBoat() then
				for _, child in pairs(workspace.Enemies:GetChildren()) do
					if child:FindFirstChild("Health") and child.Health.Value > 0 and child:FindFirstChild("VehicleSeat") then
						repeat
							task.wait()
							spawn(function()
								if child.Name == "FishBoat" then
									_tp(child.Engine.CFrame * CFrame.new(0, -50, -25))
								end
							end)

							if plr:DistanceFromCharacter(child.Engine.CFrame.Position) <= 150 then
								AitSeaSkill_Custom = child.Engine.CFrame
								MousePos = AitSeaSkill_Custom.Position

								if CheckF() then
									weaponSc("Blox Fruit")
									Useskills("Blox Fruit", "Z")
									Useskills("Blox Fruit", "X")
									Useskills("Blox Fruit", "C")
								else
									Useskills("Melee", "Z")
									Useskills("Melee", "X")
									Useskills("Melee", "C")
									wait(0.1)
									Useskills("Sword", "Z")
									Useskills("Sword", "X")
									wait(0.1)
									Useskills("Blox Fruit", "Z")
									Useskills("Blox Fruit", "X")
									Useskills("Blox Fruit", "C")
									wait(0.1)
									Useskills("Gun", "Z")
									Useskills("Gun", "X")
								end
							end
						until _G.FishBoat == false or not child:FindFirstChild("VehicleSeat") or child.Health.Value <= 0
					end
				end
			end

			if _G.PGB and CheckPirateGrandBrigade() then
				for _, child in pairs(workspace.Enemies:GetChildren()) do
					if child:FindFirstChild("Health") and child.Health.Value > 0 and child:FindFirstChild("VehicleSeat") then
						repeat
							task.wait()
							spawn(function()
								if child.Name == "PirateBrigade" then
									_tp(child.Engine.CFrame * CFrame.new(0, -30, -10))
								elseif child.Name == "PirateGrandBrigade" then
									_tp(child.Engine.CFrame * CFrame.new(0, -50, -50))
								end
							end)

							if plr:DistanceFromCharacter(child.Engine.CFrame.Position) <= 150 then
								AitSeaSkill_Custom = child.Engine.CFrame
								MousePos = AitSeaSkill_Custom.Position

								if CheckF() then
									weaponSc("Blox Fruit")
									Useskills("Blox Fruit", "Z")
									Useskills("Blox Fruit", "X")
									Useskills("Blox Fruit", "C")
								else
									Useskills("Melee", "Z")
									Useskills("Melee", "X")
									Useskills("Melee", "C")
									wait(0.1)
									Useskills("Sword", "Z")
									Useskills("Sword", "X")
									wait(0.1)
									Useskills("Blox Fruit", "Z")
									Useskills("Blox Fruit", "X")
									Useskills("Blox Fruit", "C")
									wait(0.1)
									Useskills("Gun", "Z")
									Useskills("Gun", "X")
								end
							end
						until _G.PGB == false or not child:FindFirstChild("VehicleSeat") or child.Health.Value <= 0
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		if _G.AutofindKitIs then
			pcall(function()
				if workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island", true) then
					_tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
				else
					local checkBoatResult_v1190 = CheckBoat()

					if not checkBoatResult_v1190 then
						local cFrame3 = CFrame.new(-16927.451, 9.086, 433.864)

						TeleportToTarget(cFrame3)

						if (cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
							replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
						end
					elseif plr.Character.Humanoid.Sit == false then
						_tp(checkBoatResult_v1190.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
					else
						local cFrame3 = CFrame.new(-10000000, 31, 37016.25)

						while true do
							wait()

							if CheckEnemiesBoat() or CheckTerrorShark() or CheckPirateGrandBrigade() then
								_tp(CFrame.new(-10000000, 150, 37016.25))
							else
								_tp(CFrame.new(-10000000, 31, 37016.25))
							end

							if _G.AutofindKitIs and not ((cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10) then
								if not workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") and plr.Character.Humanoid.Sit ~= false then
									continue
								end
							end

							break
						end

						plr.Character.Humanoid.Sit = false
					end
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.tweenShrine then
			pcall(function()
				local KitsuneIsland = workspace.Map:FindFirstChild("KitsuneIsland") or game.Workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island")
				local ShrineActive = KitsuneIsland:FindFirstChild("ShrineActive")

				if ShrineActive then
					local next_ = next
					local descendants, descendants_v1197 = ShrineActive:GetDescendants()

					for _, v in next_, descendants, descendants_v1197 do
						if v:IsA("BasePart") then
							if v.Name:find("NeonShrinePart") then
								replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()

								while true do
									wait()
									_tp(v.CFrame * CFrame.new(0, 2, 0))

									if _G.tweenShrine == false then
										break
									elseif not KitsuneIsland then
										break
									end
								end
							end
						end
					end
				else
					_tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.Collect_Ember then
			pcall(function()
				if workspace:WaitForChild("AttachedAzureEmber") then
					notween(workspace:WaitForChild("EmberTemplate"):FindFirstChild("Part").CFrame)

					return
				elseif workspace:WaitForChild("EmberTemplate") then
					notween(workspace:WaitForChild("EmberTemplate"):FindFirstChild("Part").CFrame)
				else
					_tp(workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island").CFrame * CFrame.new(0, 500, 0))
					replicated.Modules.Net["RF/KitsuneStatuePray"]:InvokeServer()
				end
			end)
		end
	end
end)
spawn(function()
	while wait(0.1) do
		if _G.Trade_Ember then
			pcall(function()
				if workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island", true) then
					replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
				end
			end)
		end
	end
end)

do
	spawn(function()
		while wait(0.1) do
			if _G.FrozenTP then
				pcall(function()
					if workspace.Map:FindFirstChild("LeviathanGate") then
						_tp(workspace.Map.LeviathanGate.CFrame)
						replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("OpenLeviathanGate")
					end
				end)
			end
		end
	end)
end

spawn(function()
	while wait() do
		if _G.SailBoat_Hydra then
			pcall(function()
				local checkBoatResult_v1200 = CheckBoat()

				if not checkBoatResult_v1200 then
					local cFrame3 = CFrame.new(-16927.451, 9.086, 433.864)

					TeleportToTarget(cFrame3)

					if (cFrame3.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10 then
						replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
					end
				elseif plr.Character.Humanoid.Sit == false then
					_tp(checkBoatResult_v1200.VehicleSeat.CFrame * CFrame.new(0, 1, 0))
				else
					while true do
						wait()

						if CheckEnemiesBoat() or CheckPirateGrandBrigade() or CheckTerrorShark() then
							_tp(CFrame.new(5433, 150, 290))
						else
							_tp(CFrame.new(5433, 35, 290))
						end

						if _G.SailBoat_Hydra ~= false then
							if plr.Character:WaitForChild("Humanoid").Sit ~= false then
								continue
							end
						end

						break
					end

					plr.Character.Humanoid.Sit = false
				end
			end)
		end
	end
end)

do
	isnil = function(isnilArgument1_p102)
		return isnilArgument1_p102 == nil
	end
end

do
	round = function(roundArgument1_p103)
		return math.floor(tonumber(roundArgument1_p103) + 0.5)
	end
end

do
	formatNumber = function(formatNumberArgument1_p104)
		local tostringResult_v1202 = tostring(formatNumberArgument1_p104)
		local localValue1203_v1203

		repeat
			tostringResult_v1202, localValue1203_v1203 = tostringResult_v1202:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
		until localValue1203_v1203 == 0

		return tostringResult_v1202
	end
end

getFruitStock = function()
	local advanceFruitStockN_s4 = "Advance Fruit Stock\n"
	local ok, result = pcall(function()
		return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits", true)
	end)

	if ok and result then
		local isEnabled_v1207 = false

		for _, v in pairs(result) do
			if v.OnSale then
				isEnabled_v1207 = true
				advanceFruitStockN_s4 ..= v.Name .. " - $" .. formatNumber(v.Price) .. "\n"
			end
		end

		if not isEnabled_v1207 then
			advanceFruitStockN_s4 ..= "- No fruit.\n"
		end
	else
		advanceFruitStockN_s4 ..= "- Error while retrieving data.\n"
	end

	local localValue1210_v1210 = advanceFruitStockN_s4 .. "\nNormal Fruit Stock\n"
	local ok2, result2 = pcall(function()
		return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
	end)

	if ok2 and result2 then
		local isEnabled_v1213 = false

		for _, v in pairs(result2) do
			if v.OnSale then
				isEnabled_v1213 = true
				localValue1210_v1210 ..= v.Name .. " - $" .. formatNumber(v.Price) .. "\n"
			end
		end

		if not isEnabled_v1213 then
			localValue1210_v1210 ..= "- No fruit.\n"
		end
	else
		localValue1210_v1210 ..= "- Error while retrieving data.\n"
	end

	return localValue1210_v1210
end
spawn(function()
	while wait(5) do
		pcall(function()
			if not _G.Random_Auto then
				return
			end

			local SpinnerWindow = plr.PlayerGui:FindFirstChild("SpinnerWindow")

			if SpinnerWindow then
				local CloseButton = SpinnerWindow:FindFirstChild("AboveSpinner") and SpinnerWindow.AboveSpinner:FindFirstChild("Navigation") and SpinnerWindow.AboveSpinner.Navigation:FindFirstChild("CloseButton")

				if CloseButton and CloseButton.Visible then
					pcall(function()
						for _, v in pairs(getconnections(CloseButton.Activated)) do
							if v.Function then
								v.Function()
							elseif v.Fire then
								v:Fire()
							end
						end
					end)
				end
			end

			if plr.Data.Level.Value < 50 then
				return
			end

			if RandomFruitCooldown and tick() < RandomFruitCooldown then
				return
			end

			local GachaClient = require(replicated.Controllers.GachaClient)
			local ok, result, result2 = pcall(function()
				return GachaClient.PurchaseGachaAsync("ZiolesGacha")
			end)

			if ok and type(result2) == "table" then
				if result2.Cooldown and result2.Cooldown.TimeEnds then
					local currentTime_v1224 = result2.Cooldown.TimeEnds - os.time()

					if currentTime_v1224 > 0 then
						RandomFruitCooldown = tick() + currentTime_v1224

						return
					end
				end

				if result2.RequirementsMet == false then
					RandomFruitCooldown = tick() + 600

					return
				end

				if result == true then
					RandomFruitCooldown = tick() + 7200
				end
			end
		end)
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.DropFruit then
			pcall(function()
				DropFruits()
			end)
		end
	end
end)

do
	spawn(function()
		while wait(Sec) do
			if _G.StoreF then
				pcall(function()
					UpdStFruit()
				end)
			end
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.TwFruits then
			pcall(function()
				local getNearestFruitResult_v1225 = GetNearestFruit()

				if getNearestFruitResult_v1225 then
					_tp(getNearestFruitResult_v1225.CFrame)
				end
			end)
		end
	end
end)
spawn(function()
	while wait(Sec) do
		if _G.InstanceF then
			local exitTo

			repeat
				pcall(function()
					collectFruits(_G.InstanceF)
				end)
				exitTo = nil

				while wait(Sec) do
					if _G.InstanceF then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
spawn(function()
	pcall(function()
		while wait() do
			if getgenv().AutoBuyFruitSniper then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseRawFruit", getgenv().SelectFruit)
			end
		end
	end)
end)
spawn(function()
	while wait() do
		pcall(function()
			if getgenv().AutoGetFruit then
				for _, v in ipairs({
					"Rocket-Rocket",
					"Spin-Spin",
					"Chop-Chop",
					"Spring-Spring",
					"Bomb-Bomb",
					"Smoke-Smoke",
					"Spike-Spike",
					"Flame-Flame",
					"Falcon-Falcon",
					"Ice-Ice",
					"Sand-Sand",
					"Dark-Dark",
					"Ghost-Ghost",
					"Diamond-Diamond",
					"Light-Light",
					"Rubber-Rubber",
					"Barrier-Barrier"
				}) do
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({
						"LoadFruit",
						v
					}))
				end
			end
		end)
	end
end)
task.spawn(function()
	while task.wait(1) do
		if _G.AutoChipBeli then
			pcall(function()
				if not GetBP("Special Microchip") then
					replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
				end
			end)
		end
	end
end)
task.spawn(function()
	while task.wait(1) do
		if _G.AutoChipFruit then
			local exitTo

			repeat
				pcall(function()
					if not GetBP("Special Microchip") then
						local response = replicated.Remotes.CommF_:InvokeServer("GetFruits")
						local Name

						for _, v in pairs(response) do
							if v.Price <= 490000 then
								Name = v.Name

								break
							end
						end

						if Name then
							replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(Name))
							replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
						end
					end
				end)
				exitTo = nil

				while task.wait(1) do
					if _G.AutoChipFruit then
						exitTo = 1

						break
					end
				end
			until exitTo ~= 1

			return
		end
	end
end)
IsRaidActive = function()
	local ok, result = pcall(function()
		if plr.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
			return true
		end

		local attribute = plr:GetAttribute("IslandRaiding")

		return attribute ~= nil and attribute ~= false and attribute ~= ""
	end)
	local localValue1237_v1237 = ok and result == true

	return localValue1237_v1237
end
task.spawn(function()
	local localValue13_n13 = 0

	while task.wait(0.5) do
		if _G.Auto_StartRaid then
			pcall(function()
				if IsRaidActive() or tick() - localValue13_n13 < 25 then
					return
				end

				if not GetBP("Special Microchip") then
					return
				end

				local cFrame3

				if World2 then
					cFrame3 = CFrame.new(-6438.73535, 250.645355, -4501.50684)
				elseif World3 then
					cFrame3 = CFrame.new(-5046, 314, -2960)
				end

				if not cFrame3 then
					return
				end

				local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")

				if not HumanoidRootPart then
					return
				end

				if (HumanoidRootPart.Position - cFrame3.Position).Magnitude > 30 then
					_tp(cFrame3)

					return
				end

				if World2 then
					fireclickdetector(workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
				else
					local Main = workspace.Map["Boat Castle"].RaidSummon2.Button.Main

					if Main and Main:FindFirstChild("ClickDetector") then
						fireclickdetector(Main.ClickDetector)
					end
				end

				localValue13_n13 = tick()
			end)
		end
	end
end)
spawn(function()
	local Locations = workspace._WorldOrigin.Locations
	local localValue14_n14 = 1
	local isEnabled_u1244 = false
	local localValue15_n15 = 0
	local Position

	findIsland = function(findIslandArgument1_p105, findIslandArgument2_p106)
		local localValue1247_v1247
		local localValue1248_v1248

		for _, child in ipairs(Locations:GetChildren()) do
			if child.Name == "Island " .. findIslandArgument1_p105 then
				local Magnitude = (child.Position - findIslandArgument2_p106).Magnitude

				if not localValue1248_v1248 or Magnitude < localValue1248_v1248 then
					localValue1247_v1247 = child
					localValue1248_v1248 = Magnitude
				end
			end
		end

		return localValue1247_v1247
	end

	while task.wait(0.3) do
		if _G.Raiding then
			pcall(function()
				if not IsRaidActive() then
					isEnabled_u1244 = false
					Position = nil
					localValue15_n15 = 0

					return
				end

				local HumanoidRootPart = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
				local Humanoid = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")

				if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
					return
				end

				if Humanoid.Sit or Humanoid.PlatformStand or HumanoidRootPart.Anchored then
					return
				end

				if not isEnabled_u1244 then
					isEnabled_u1244 = true
					Position = nil
					localValue15_n15 = 0
					localValue14_n14 = 1

					local localValue16_n16 = 1500

					for i = 1, 5 do
						local position_v1256 = findIsland(i, HumanoidRootPart.Position)

						if position_v1256 then
							local Magnitude = (HumanoidRootPart.Position - position_v1256.Position).Magnitude

							if Magnitude < localValue16_n16 then
								localValue16_n16 = Magnitude
								localValue14_n14 = i
							end
						end
					end
				end

				local position_v1258 = findIsland(localValue14_n14, Position or HumanoidRootPart.Position)

				if not position_v1258 then
					return
				end

				if not Position and (HumanoidRootPart.Position - position_v1258.Position).Magnitude <= 600 then
					Position = position_v1258.Position
				end

				if _G.KillAuraRaid and (localValue14_n14 == 4 or localValue14_n14 == 5) then
					sethiddenproperty(plr, "SimulationRadius", math.huge)

					for _, child in ipairs(workspace.Enemies:GetChildren()) do
						if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") then
							if (child.HumanoidRootPart.Position - HumanoidRootPart.Position).Magnitude <= 500 and child.Humanoid.Health > 0 then
								child.Humanoid.Health = 0
								child.HumanoidRootPart.CanCollide = false
								child:BreakJoints()
							end
						end
					end
				end

				if (HumanoidRootPart.Position - position_v1258.Position).Magnitude > 600 then
					localValue15_n15 = 0
					_tp(position_v1258.CFrame * CFrame.new(0, 60, 0))

					return
				end

				local isEnabled_v1261 = false

				for _, child in ipairs(workspace.Enemies:GetChildren()) do
					local Humanoid2 = child:FindFirstChild("Humanoid")
					local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

					if Humanoid2 and HumanoidRootPart2 and Humanoid2.Health > 0 and (HumanoidRootPart2.Position - position_v1258.Position).Magnitude < 800 then
						isEnabled_v1261 = true

						local currentTime_v1266 = tick() + 25

						while true do
							task.wait()
							Attack.Kill(child, _G.Raiding)

							if _G.Raiding then
								if not child.Parent or Humanoid2.Health <= 0 or not IsRaidActive() or currentTime_v1266 < tick() then
									break
								end
							else
								break
							end
						end

						if _G.Raiding and IsRaidActive() then
							continue
						end

						return
					end
				end

				if isEnabled_v1261 then
					localValue15_n15 = 0
				else
					localValue15_n15 += 1

					if localValue15_n15 > 15 then
						local position_v1267 = findIsland(localValue14_n14 + 1, Position or position_v1258.Position)

						if position_v1267 then
							localValue14_n14 += 1
							localValue15_n15 = 0
							_tp(position_v1267.CFrame * CFrame.new(0, 60, 0))
						else
							_tp(position_v1258.CFrame * CFrame.new(0, 60, 0))
						end
					end
				end
			end)
		else
			isEnabled_u1244 = false
			Position = nil
		end
	end
end)
spawn(function()
	while task.wait() do
		if _G.TpPly and _G.PlayersList then
			pcall(function()
				local _GPlayersList = game:GetService("Players"):FindFirstChild(_G.PlayersList)

				if _GPlayersList and _GPlayersList.Character then
					if _GPlayersList.Character:FindFirstChild("HumanoidRootPart") then
						_tp(_GPlayersList.Character.HumanoidRootPart.CFrame)
					end
				end
			end)
		end
	end
end)
spawn(function()
	while task.wait(0.1) do
		if SpectatePlys and _G.PlayersList then
			pcall(function()
				local _GPlayersList = game:GetService("Players"):FindFirstChild(_G.PlayersList)

				if _GPlayersList and _GPlayersList.Character then
					if _GPlayersList.Character:FindFirstChild("Humanoid") then
						workspace.Camera.CameraSubject = _GPlayersList.Character.Humanoid
					end
				end
			end)
		end
	end
end)

do
	ListServers = function(listServersArgument1_p107)
		local HttpService = game:GetService("HttpService")
		local placeId_v1271 = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100" .. (listServersArgument1_p107 and "&cursor=" .. listServersArgument1_p107 or "")
		local ok, result = pcall(function()
			return game:HttpGet(placeId_v1271)
		end)

		if ok and result then
			local ok2, result2 = pcall(function()
				return HttpService:JSONDecode(result)
			end)

			if ok2 then
				return result2
			end
		end

		return {
			data = {}
		}
	end
end

fetchServersData = function(fetchServersDataArgument1_p108, fetchServersDataArgument2_p109)
	local formatResult_v1276 = string.format("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d", fetchServersDataArgument1_p108, fetchServersDataArgument2_p109 or 100)
	local ok, result = pcall(function()
		return game:GetService("HttpService"):JSONDecode(game:HttpGet(formatResult_v1276))
	end)

	if ok and result and result.data then
		return result.data
	end

	return nil
end
IsEntityAlive = function(isEntityAliveArgument1_p110)
	if not isEntityAliveArgument1_p110 then
		return false
	end

	local Humanoid = isEntityAliveArgument1_p110:FindFirstChild("Humanoid")

	return Humanoid and Humanoid.Health > 0
end
GetEnemiesInRange = function(getEnemiesInRangeArgument1_p111, getEnemiesInRangeArgument2_p112)
	local emptyTable_t38 = {}
	local Position = getEnemiesInRangeArgument1_p111:GetPivot().Position
	local players = game:GetService("Players"):GetPlayers()
	local children = game:GetService("Workspace").Enemies:GetChildren()

	for _, child in ipairs(children) do
		local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart")

		if HumanoidRootPart and IsEntityAlive(child) and (HumanoidRootPart.Position - Position).Magnitude <= getEnemiesInRangeArgument2_p112 then
			table.insert(emptyTable_t38, child)
		end
	end

	for _, player in ipairs(players) do
		if player ~= plr and player.Character then
			local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart and IsEntityAlive(player.Character) and (HumanoidRootPart.Position - Position).Magnitude <= getEnemiesInRangeArgument2_p112 then
				table.insert(emptyTable_t38, player.Character)
			end
		end
	end

	return emptyTable_t38
end
AttackNoCoolDown = function()
	if not plr.Character then
		return
	end

	local localValue1290_v1290
	local children_v1291, children_v1292, children_v1293 = ipairs(plr.Character:GetChildren())
	local geniterResult_v1294 = geniter(children_v1291, children_v1292, children_v1293)

	while true do
		local packedResults_v1295 = table.pack(geniterResult_v1294())

		if packedResults_v1295[1] then
			local localValue1296_v1296 = packedResults_v1295[3]

			if localValue1296_v1296:IsA("Tool") then
				localValue1290_v1290 = localValue1296_v1296

				break
			end
		else
			break
		end
	end

	if not localValue1290_v1290 then
		return
	end

	local character_v1297 = GetEnemiesInRange(plr.Character, 60)

	if #character_v1297 == 0 then
		return
	end

	local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
	local Modules = ReplicatedStorage2:FindFirstChild("Modules")

	if not Modules then
		return
	end

	local RERegisterAttack = ReplicatedStorage2:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack")
	local RERegisterHit = ReplicatedStorage2:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")

	if not RERegisterAttack or not RERegisterHit then
		return
	end

	local emptyTable_t39 = {}
	local localValue1303_v1303
	local ipairsIterator_v1304, ipairsState_v1305, ipairsInitialIndex_v1306 = ipairs(character_v1297)

	for _, v in ipairsIterator_v1304, ipairsState_v1305, ipairsInitialIndex_v1306 do
		if not v:GetAttribute("IsBoat") then
			local dataTable_t40 = {
				"RightLowerArm",
				"RightUpperArm",
				"LeftLowerArm",
				"LeftUpperArm",
				"RightHand",
				"LeftHand"
			}
			local PrimaryPart = v:FindFirstChild(dataTable_t40[math.random(#dataTable_t40)]) or v.PrimaryPart

			if PrimaryPart then
				table.insert(emptyTable_t39, {
					v,
					PrimaryPart
				})
				localValue1303_v1303 = PrimaryPart
			end
		end
	end

	if not localValue1303_v1303 then
		return
	end

	RERegisterAttack:FireServer(0)

	local PlayerScripts = plr:FindFirstChild("PlayerScripts")

	if not PlayerScripts then
		return
	end

	local LocalScript = PlayerScripts:FindFirstChildOfClass("LocalScript")

	while not LocalScript do
		PlayerScripts.ChildAdded:Wait()
		LocalScript = PlayerScripts:FindFirstChildOfClass("LocalScript")
	end

	local SendHitsToServer

	if getsenv then
		local ok, result = pcall(getsenv, LocalScript)

		if ok and result then
			SendHitsToServer = result._G.SendHitsToServer
		end
	end

	local ok, result = pcall(function()
		return require(Modules.Flags).COMBAT_REMOTE_THREAD or false
	end)

	if ok and result and SendHitsToServer then
		SendHitsToServer(localValue1303_v1303, emptyTable_t39)
	elseif ok and not result then
		RERegisterHit:FireServer(localValue1303_v1303, emptyTable_t39)
	end
end
CameraShakerR = require(game.ReplicatedStorage.Util.CameraShaker)
CameraShakerR:Stop()

do
	get_Monster = function()
		for _, child in pairs(workspace.Enemies:GetChildren()) do
			local UpperTorso = child:FindFirstChild("UpperTorso") or child:FindFirstChild("Head")

			if child:FindFirstChild("HumanoidRootPart", true) and UpperTorso and (child.Head.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 50 then
				return true, UpperTorso.Position
			end
		end

		for _, child in pairs(workspace.SeaBeasts:GetChildren()) do
			if child:FindFirstChild("HumanoidRootPart") then
				if child:FindFirstChild("Health") and child.Health.Value > 0 then
					return true, child.HumanoidRootPart.Position
				end
			end
		end

		for _, child in pairs(workspace.Enemies:GetChildren()) do
			if child:FindFirstChild("Health") then
				if child.Health.Value > 0 and child:FindFirstChild("VehicleSeat") then
					return true, child.Engine.Position
				end
			end
		end
	end
end

Actived = function()
	local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
	local getconnectionsResult1_v1326, getconnectionsResult2_v1327 = getconnections(Tool.Activated)

	for _, v in next, getconnectionsResult1_v1326, getconnectionsResult2_v1327 do
		if typeof(v.Function) == "function" then
			getupvalues(v.Function)
		end
	end
end
task.spawn(function()
	RunSer.Heartbeat:Connect(function()
		pcall(function()
			if not _G.Seriality then
				return
			end

			AttackNoCoolDown()

			local Tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
			local ToolTip = Tool.ToolTip
			local getMonsterResult_v1332 = get_Monster()

			if ToolTip == "Blox Fruit" then
				if getMonsterResult_v1332 then
					local LeftClickRemote = Tool:FindFirstChild("LeftClickRemote")

					if LeftClickRemote then
						Actived()
						LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
						LeftClickRemote:FireServer(false)
					end
				end
			end
		end)
	end)
end)

local Players2 = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local LocalPlayer2 = Players2.LocalPlayer

if not LocalPlayer2.Character then
	LocalPlayer2.CharacterAdded:Wait()
end

SafeWaitForChild = function(safeWaitForChildArgument1_p113, safeWaitForChildArgument2_p114)
	local _, result = pcall(function()
		return safeWaitForChildArgument1_p113:WaitForChild(safeWaitForChildArgument2_p114)
	end)

	return result
end

local workspaceReference_v1344 = SafeWaitForChild(Workspace, "Enemies")
local workspaceReference_v1345 = SafeWaitForChild(Workspace, "Characters")
local safeWaitForChildResult_v1346 = SafeWaitForChild(ReplicatedStorage2, "Modules")
local safeWaitForChildResult_v1347 = SafeWaitForChild(safeWaitForChildResult_v1346, "Net")
local dataTable_t41 = {
	Rate = 2e-09,
	Enabled = true,
	IsAlive = function(isAliveArgument1_p115)
		local Humanoid = isAliveArgument1_p115:FindFirstChild("Humanoid")

		if Humanoid and Humanoid.Health > 0 then
			return true
		end

		return false
	end,
	GetNearbyTargets = function(getNearbyTargetsArgument1_p116, getNearbyTargetsArgument2_p117)
		local emptyTable_t43 = {}
		local Position = getNearbyTargetsArgument1_p116:GetPivot().Position
		local children = getNearbyTargetsArgument2_p117:GetChildren()

		for i = 1, #children do
			local localValue1353_v1353 = children[i]
			local Humanoid = localValue1353_v1353:FindFirstChild("Humanoid")
			local HumanoidRootPart = localValue1353_v1353:FindFirstChild("HumanoidRootPart")

			if Humanoid and HumanoidRootPart and Humanoid.Health > 0 and (HumanoidRootPart.Position - Position).Magnitude <= 60 then
				table.insert(emptyTable_t43, localValue1353_v1353)
			end
		end

		return emptyTable_t43
	end,
	GetTargetParts = function(getTargetPartsArgument1_p118)
		local emptyTable_t44 = {}

		for i = 1, #getTargetPartsArgument1_p118 do
			local localValue1358_v1358 = getTargetPartsArgument1_p118[i]
			local Head = localValue1358_v1358:FindFirstChild("Head") or localValue1358_v1358.PrimaryPart

			if Head then
				table.insert(emptyTable_t44, {
					localValue1358_v1358,
					Head
				})
			end
		end

		return emptyTable_t44
	end
}

dataTable_t41.GetAllTargets = function(getAllTargetsArgument1_p119)
	local emptyTable_t45 = {}
	local getNearbyTargetsResult_v1361 = dataTable_t41.GetNearbyTargets(getAllTargetsArgument1_p119, workspaceReference_v1344)
	local getNearbyTargetsResult_v1362 = dataTable_t41.GetNearbyTargets(getAllTargetsArgument1_p119, workspaceReference_v1345)

	for i = 1, #getNearbyTargetsResult_v1361 do
		table.insert(emptyTable_t45, getNearbyTargetsResult_v1361[i])
	end

	for i = 1, #getNearbyTargetsResult_v1362 do
		table.insert(emptyTable_t45, getNearbyTargetsResult_v1362[i])
	end

	return emptyTable_t45
end
dataTable_t41.ExecuteFastAttack = function()
	local Character = LocalPlayer2.Character

	if not Character then
		return
	end

	if not Character:FindFirstChildOfClass("Tool") then
		return
	end

	local getAllTargetsResult_v1366 = dataTable_t41.GetAllTargets(Character)

	if #getAllTargetsResult_v1366 < 1 then
		return
	end

	local getTargetPartsResult_v1367 = dataTable_t41.GetTargetParts(getAllTargetsResult_v1366)

	if #getTargetPartsResult_v1367 < 1 then
		return
	end

	local reRegisterHit = safeWaitForChildResult_v1347["RE/RegisterHit"]

	safeWaitForChildResult_v1347["RE/RegisterAttack"]:FireServer(dataTable_t41.Rate)
	reRegisterHit:FireServer(getTargetPartsResult_v1367[1][2], getTargetPartsResult_v1367)
end

local localValue1369_u1369
local attribute

InitializeHitRegistration = function()
	for _, v in ipairs({
		ReplicatedStorage2.Util,
		ReplicatedStorage2.Common,
		ReplicatedStorage2.Remotes,
		ReplicatedStorage2.Assets,
		ReplicatedStorage2.FX
	}) do
		local children = v:GetChildren()

		for _, child in ipairs(children) do
			if child:IsA("RemoteEvent") and child:GetAttribute("Id") then
				localValue1369_u1369 = child
				attribute = child:GetAttribute("Id")
			end
		end

		v.ChildAdded:Connect(function(child)
			if child:IsA("RemoteEvent") then
				if child:GetAttribute("Id") then
					localValue1369_u1369 = child
					attribute = child:GetAttribute("Id")
				end
			end
		end)
	end
end
InitializeHitRegistration()

local dataTable_t42 = {
	Execute = function()
		local Character = LocalPlayer2.Character

		if not Character then
			return
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

		if not HumanoidRootPart then
			return
		end

		local emptyTable_t46 = {}

		ScanFolder = function(scanFolderArgument1_p120)
			local children = scanFolderArgument1_p120:GetChildren()

			for i = 1, #children do
				local localValue1381_v1381 = children[i]
				local Humanoid = localValue1381_v1381:FindFirstChild("Humanoid")
				local HumanoidRootPart2 = localValue1381_v1381:FindFirstChild("HumanoidRootPart")

				if Humanoid and HumanoidRootPart2 and Humanoid.Health > 0 and localValue1381_v1381 ~= Character and (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude <= 60 then
					local children2 = localValue1381_v1381:GetChildren()

					for _, v in ipairs(children2) do
						if v:IsA("BasePart") then
							table.insert(emptyTable_t46, {
								localValue1381_v1381,
								v
							})
						end
					end
				end
			end
		end
		ScanFolder(workspaceReference_v1344)
		ScanFolder(workspaceReference_v1345)

		local Tool = Character:FindFirstChildOfClass("Tool")

		if #emptyTable_t46 > 0 and Tool and (Tool:GetAttribute("WeaponType") == "Melee" or Tool:GetAttribute("WeaponType") == "Sword") then
			local response = safeWaitForChildResult_v1346.Net.seed:InvokeServer()
			local reRegisterHit = safeWaitForChildResult_v1347["RE/RegisterHit"]

			safeWaitForChildResult_v1347["RE/RegisterAttack"]:FireServer()

			local Head = emptyTable_t46[1][1]:FindFirstChild("Head")

			if not Head then
				return
			end

			reRegisterHit:FireServer(Head, emptyTable_t46, {})

			if localValue1369_u1369 then
				local flooredNumber_v1391 = math.floor(Workspace:GetServerTimeNow() / 10 % 10) + 1
				local RegisterHit = string.gsub("RE/RegisterHit", ".", function(anonymousFunctionArgument1_p121)
					return string.char(bit32.bxor(string.byte(anonymousFunctionArgument1_p121), flooredNumber_v1391))
				end)
				local bxorResult_v1393 = bit32.bxor(attribute + 909090, response * 2)

				cloneref(localValue1369_u1369):FireServer(RegisterHit, bxorResult_v1393, Head, emptyTable_t46)
			end
		end
	end
}

DisableCameraShake = function()
	require(ReplicatedStorage2.Util.CameraShaker):Stop()
end
StartMainLoops = function()
	task.spawn(function()
		while task.wait(dataTable_t41.Rate) do
			dataTable_t41.ExecuteFastAttack()
		end
	end)
	RunService.Heartbeat:Connect(function()
		pcall(dataTable_t42.Execute)
	end)
end
StartMainLoops()

do
	task.spawn(function()
		while task.wait(Sec) do
			if _G.Level then
				pcall(function()
					local HumanoidRootPart = (plr.Character or plr.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")

					if not HumanoidRootPart then
						return
					end

					local Value = plr.Data.Level.Value
					local isInSubmergedIslandResult_v1396 = IsInSubmergedIsland()

					GuiShown("Quest")
					QuestText()

					if World3 and Value >= 2600 and not isInSubmergedIslandResult_v1396 then
						local cFrame3 = cFrame2 or CFrame.new(-16269.7041, 25.2288494, 1373.65955)

						if (HumanoidRootPart.Position - cFrame3.Position).Magnitude > 15 then
							_tp(cFrame3)

							return
						end

						pcall(function()
							local Net = game:GetService("ReplicatedStorage").Modules.Net

							Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("AskKilledTikiBoss")
							task.wait(0.5)
							Net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
						end)

						local now = tick()

						while true do
							task.wait(0.5)

							if _G.Level then
								if IsInSubmergedIsland() or tick() - now > 10 then
									break
								end
							else
								break
							end
						end

						return
					end

					local questNetaResult_v1400 = QuestNeta()

					if not questNetaResult_v1400 or not questNetaResult_v1400[1] then
						task.wait(1)

						return
					end

					local Quest = GuiShown("Quest")

					if Quest then
						Quest = CheckHasQuest(questNetaResult_v1400[5] or questNetaResult_v1400[1])
					end

					if GuiShown("Quest") and not Quest then
						replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
						task.wait(0.2)

						return
					end

					if not Quest then
						local localValue1402_v1402 = questNetaResult_v1400[6]

						if localValue1402_v1402 then
							_tp(localValue1402_v1402)
							task.wait(2)

							if (HumanoidRootPart.Position - localValue1402_v1402.Position).Magnitude <= 10 then
								BFAcceptQuest(questNetaResult_v1400[3], questNetaResult_v1400[2], questNetaResult_v1400[5] or questNetaResult_v1400[1])
							end
						else
							BFAcceptQuest(questNetaResult_v1400[3], questNetaResult_v1400[2], questNetaResult_v1400[5] or questNetaResult_v1400[1])
						end

						return
					end

					local localValue1403_v1403 = questNetaResult_v1400[1]
					local isEnabled_v1404 = false
					local children_v1405, children_v1406, children_v1407 = pairs(workspace.Enemies:GetChildren())
					local geniterResult_v1408 = geniter(children_v1405, children_v1406, children_v1407)
					local exitTo
					local localValue1410_v1410, HumanoidRootPart2

					while true do
						local packedResults_v1412 = table.pack(geniterResult_v1408())

						if packedResults_v1412[1] then
							localValue1410_v1410 = packedResults_v1412[3]

							if MatchesMobName(localValue1410_v1410.Name, localValue1403_v1403) and IsFarmableMob(localValue1410_v1410) then
								HumanoidRootPart2 = localValue1410_v1410:FindFirstChild("HumanoidRootPart")

								if HumanoidRootPart2 then
									exitTo = 1

									break
								end
							end
						else
							break
						end
					end

					local localValue1413_v1413, localValue1414_v1414, localValue1415_v1415, localValue1416_v1416, localValue1417_v1417, HumanoidRootPart3

					if exitTo == 1 then
						isEnabled_v1404 = true

						local ok

						repeat
							task.wait(Sec)
							ok = not (not not Attack.Alive(localValue1410_v1410) and HumanoidRootPart2.Parent)

							if not ok then
								_tp(HumanoidRootPart2.CFrame * CFrame.new(0, 20, 0))
								Attack.Kill(localValue1410_v1410, _G.Level)
								ok = not GuiShown("Quest") or not (not not _G.Level and not not localValue1410_v1410.Parent and Attack.Alive(localValue1410_v1410))
							end
						until ok

						if not isEnabled_v1404 then
							localValue1413_v1413, localValue1414_v1414, localValue1415_v1415 = pairs(replicated:GetChildren())
							localValue1416_v1416 = geniter(localValue1413_v1413, localValue1414_v1414, localValue1415_v1415)

							while true do
								local packedResults_v1420 = table.pack(localValue1416_v1416())

								if not packedResults_v1420[1] then
									break
								end

								localValue1417_v1417 = packedResults_v1420[3]

								if MatchesMobName(localValue1417_v1417.Name, localValue1403_v1403) and IsFarmableMob(localValue1417_v1417) then
									HumanoidRootPart3 = localValue1417_v1417:FindFirstChild("HumanoidRootPart")

									if HumanoidRootPart3 then
										isEnabled_v1404 = true
										_tp(HumanoidRootPart3.CFrame * CFrame.new(0, 20, 0))

										break
									end
								end
							end
						end
					elseif not isEnabled_v1404 then
						localValue1413_v1413, localValue1414_v1414, localValue1415_v1415 = pairs(replicated:GetChildren())
						localValue1416_v1416 = geniter(localValue1413_v1413, localValue1414_v1414, localValue1415_v1415)

						while true do
							local packedResults_v1421 = table.pack(localValue1416_v1416())

							if not packedResults_v1421[1] then
								break
							end

							localValue1417_v1417 = packedResults_v1421[3]

							if MatchesMobName(localValue1417_v1417.Name, localValue1403_v1403) and IsFarmableMob(localValue1417_v1417) then
								HumanoidRootPart3 = localValue1417_v1417:FindFirstChild("HumanoidRootPart")

								if HumanoidRootPart3 then
									isEnabled_v1404 = true
									_tp(HumanoidRootPart3.CFrame * CFrame.new(0, 20, 0))

									break
								end
							end
						end
					end

					if not isEnabled_v1404 then
						local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
						local EnemySpawns = _WorldOrigin and _WorldOrigin:FindFirstChild("EnemySpawns")

						if EnemySpawns then
							local children_v1424, children_v1425, children_v1426 = pairs(EnemySpawns:GetChildren())

							for _, v in children_v1424, children_v1425, children_v1426 do
								if MatchesMobName(v.Name, localValue1403_v1403) then
									_tp(v.CFrame * CFrame.new(0, 20, 0))
									isEnabled_v1404 = true

									break
								end
							end
						end
					end

					if not isEnabled_v1404 then
						local EnemySpawns = workspace:FindFirstChild("EnemySpawns")
						local gsubResult_v1430 = string.gsub(string.match(localValue1403_v1403, "^(.-) %[Lv%.") or localValue1403_v1403, "%s", "")
						local localValue1431_v1431 = EnemySpawns and EnemySpawns:FindFirstChild(gsubResult_v1430)

						if localValue1431_v1431 and localValue1431_v1431:IsA("BasePart") then
							_tp(localValue1431_v1431.CFrame * CFrame.new(0, 20, 0))
							isEnabled_v1404 = true
						end
					end

					if not isEnabled_v1404 and questNetaResult_v1400[6] then
						_tp(questNetaResult_v1400[6] * CFrame.new(0, 20, 0))
					elseif not isEnabled_v1404 and PosMon then
						_tp(CFrame.new(PosMon) * CFrame.new(0, 20, 0))
					end
				end)
			else
				teleporting = false
				alreadyTeleported = false
			end
		end
	end)
end

local LocalPlayer3 = game:GetService("Players").LocalPlayer
local ReplicatedStorage3 = game:GetService("ReplicatedStorage")

spawn(function()
	while wait(Sec) do
		pcall(function()
			if _G.Auto_Awakener then
				ReplicatedStorage3.Remotes.CommF_:InvokeServer("Awakener", "Check")
				ReplicatedStorage3.Remotes.CommF_:InvokeServer("Awakener", "Awaken")
			end
		end)
	end
end)
spawn(function()
	while task.wait(1) do
		if getgenv().AutoBuyMicrochipLaw then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
			end)
		end
	end
end)

do
	spawn(function()
		while task.wait(1) do
			if getgenv().AutoStartLawRaids then
				pcall(function()
					fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
				end)
			end
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.AutoLawKak then
			pcall(function()
				local Order = GetConnectionEnemies("Order")

				if Order then
					while true do
						task.wait()
						Attack.Kill(Order, _G.AutoLawKak)

						if _G.AutoLawKak == false then
							break
						elseif not Order.Parent or Order.Humanoid.Health <= 0 then
							break
						end
					end
				else
					_tp(CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875))
				end
			end)
		end
	end
end)

local LocalPlayer4 = game.Players.LocalPlayer

do
	GetHRP = function()
		local Character = LocalPlayer4.Character

		return Character and Character:FindFirstChild("HumanoidRootPart")
	end
end

do
	spawn(function()
		while task.wait(0.15) do
			if _G.AutoFarmDungeon then
				pcall(function()
					local Character = game.Players.LocalPlayer.Character
					local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
					local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

					if not HumanoidRootPart or not Humanoid or Humanoid.Health <= 0 then
						return
					end

					for _, child in pairs(workspace.Enemies:GetChildren()) do
						if not _G.AutoFarmDungeon then
							break
						end

						local Humanoid2 = child:FindFirstChild("Humanoid")
						local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart")

						if Humanoid2 and HumanoidRootPart2 and Humanoid2.Health > 0 then
							if (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude <= FARM_RANGE then
								while true do
									task.wait()
									Attack.Kill(child, true)

									if _G.AutoFarmDungeon then
										if not child.Parent or Humanoid2.Health <= 0 then
											break
										end
									else
										break
									end
								end
							end
						end
					end
				end)
			end
		end
	end)
end

GetCurrentFloor = function()
	local getHRPResult_v1444 = GetHRP()

	if not getHRPResult_v1444 then
		return
	end

	for _, child in pairs(workspace.Map.Dungeon:GetChildren()) do
		local ExitTeleporter = child:FindFirstChild("ExitTeleporter")

		if ExitTeleporter then
			if ExitTeleporter:FindFirstChild("Root") and (getHRPResult_v1444.Position - ExitTeleporter.Root.Position).Magnitude < 200 then
				return ExitTeleporter.Root
			end
		end
	end
end
task.spawn(function()
	while task.wait(0.3) do
		if not _G.TPFloor1 then
			tp1Done = false
		elseif not tp1Done then
			local getCurrentFloorResult_v1448 = GetCurrentFloor()

			if getCurrentFloorResult_v1448 then
				local cFrame3 = getCurrentFloorResult_v1448.CFrame * CFrame.new(0, 3, 0)

				GetHRP().CFrame = cFrame3
				tp1Done = true
			end
		end
	end
end)

do
	task.spawn(function()
		while task.wait(0.3) do
			if not _G.TPFloor2 then
				tp2Done = false
			elseif not tp2Done then
				local getHRPResult_v1450 = GetHRP()

				if getHRPResult_v1450 then
					for _, child in pairs(workspace.Map.Dungeon:GetChildren()) do
						local EntranceTeleporter = child:FindFirstChild("EntranceTeleporter")
						local ExitTeleporter = child:FindFirstChild("ExitTeleporter")

						if EntranceTeleporter and ExitTeleporter and EntranceTeleporter:FindFirstChild("Root") and ExitTeleporter:FindFirstChild("Root") and (getHRPResult_v1450.Position - EntranceTeleporter.Root.Position).Magnitude < 100 then
							getHRPResult_v1450.CFrame = ExitTeleporter.Root.CFrame * CFrame.new(0, 3, 0)
							tp2Done = true

							break
						end
					end
				end
			end
		end
	end)
end

do
	GetHighestFloor = function()
		local localValue1455_v1455

		for _, child in pairs(workspace.Map.Dungeon:GetChildren()) do
			local objectName_v1458 = tonumber(child.Name)

			if objectName_v1458 and (not localValue1455_v1455 or tonumber(localValue1455_v1455.Name) < objectName_v1458) then
				localValue1455_v1455 = child
			end
		end

		return localValue1455_v1455
	end
end

task.spawn(function()
	while task.wait(0.3) do
		if not _G.TPFloor3 then
			tp3Done = false
		elseif not tp3Done then
			local getHighestFloorResult_v1459 = GetHighestFloor()

			if getHighestFloorResult_v1459 then
				local exitTo

				repeat
					if getHighestFloorResult_v1459:FindFirstChild("ExitTeleporter") then
						if getHighestFloorResult_v1459.ExitTeleporter:FindFirstChild("Root") then
							GetHRP().CFrame = getHighestFloorResult_v1459.ExitTeleporter.Root.CFrame * CFrame.new(0, 3, 0)
							tp3Done = true
						end
					end

					exitTo = nil

					while task.wait(0.3) do
						if not _G.TPFloor3 then
							tp3Done = false
						elseif not tp3Done then
							getHighestFloorResult_v1459 = GetHighestFloor()

							if getHighestFloorResult_v1459 then
								exitTo = 1

								break
							end
						end
					end
				until exitTo ~= 1

				return
			end
		end
	end
end)
GetNearestExit = function()
	local getHRPResult_v1461 = GetHRP()

	if not getHRPResult_v1461 then
		return
	end

	local Root_
	local huge = math.huge

	for _, child in pairs(workspace.Map.Dungeon:GetChildren()) do
		local ExitTeleporter = child:FindFirstChild("ExitTeleporter")

		if ExitTeleporter and ExitTeleporter:FindFirstChild("Root") then
			local Magnitude = (getHRPResult_v1461.Position - ExitTeleporter.Root.Position).Magnitude

			if Magnitude < huge then
				huge = Magnitude
				Root_ = ExitTeleporter.Root
			end
		end
	end

	return Root_
end

do
	task.spawn(function()
		while task.wait(0.3) do
			if not _G.TPFloor4 then
				tp4Done = false
			elseif not tp4Done then
				local getNearestExitResult_v1468 = GetNearestExit()

				if getNearestExitResult_v1468 then
					GetHRP().CFrame = getNearestExitResult_v1468.CFrame * CFrame.new(0, 3, 0)
					tp4Done = true
				end
			end
		end
	end)
end

spawn(function()
	while wait() do
		pcall(function()
			if _G.AimMethod and ABmethod == "Aim Player" then
				local findFirstChildResult_v1469 = Players2:FindFirstChild(getgenv().PlayersList)

				if findFirstChildResult_v1469 and findFirstChildResult_v1469.Character then
					if findFirstChildResult_v1469.Character:FindFirstChild("HumanoidRootPart") and findFirstChildResult_v1469.Team ~= LocalPlayer4.Team then
						MousePos = findFirstChildResult_v1469.Character.HumanoidRootPart.Position
					end
				end
			end
		end)
	end
end)
spawn(function()
	while wait() do
		pcall(function()
			if _G.AimMethod and ABmethod == "Nearest Aim" then
				local huge = math.huge

				for _, player in pairs(Players2:GetPlayers()) do
					if player ~= LocalPlayer4 and player.Team ~= LocalPlayer4.Team and player.Character then
						if player.Character:FindFirstChild("HumanoidRootPart") then
							local Magnitude = (player.Character.HumanoidRootPart.Position - LocalPlayer4.Character.HumanoidRootPart.Position).Magnitude

							if Magnitude < huge then
								huge = Magnitude
								MousePos = player.Character.HumanoidRootPart.Position
							end
						end
					end
				end
			end
		end)
	end
end)
task.spawn(function()
	while task.wait(Sec) do
		pcall(function()
			if _G.AimCam then
				local CurrentCamera = workspace.CurrentCamera

				closestplayer = function()
					local huge = math.huge
					local localValue1476_v1476
					local players, players_v1478 = ply:GetPlayers()

					for _, v in next, players, players_v1478 do
						if v ~= LocalPlayer4 and v.Character then
							if v.Character:FindFirstChild("Head") and _G.AimCam and v.Character.Humanoid.Health > 0 then
								local Magnitude = (v.Character.Head.Position - LocalPlayer4.Character.Head.Position).Magnitude

								if Magnitude < huge then
									huge = Magnitude
									localValue1476_v1476 = v
								end
							end
						end
					end

					return localValue1476_v1476
				end

				while true do
					task.wait()
					CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, closestplayer().Character.HumanoidRootPart.Position)

					if _G.AimCam == false then
						break
					elseif dist < Mag then
						break
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait(1) do
		if _G.AutoReceivePlayerQuest then
			pcall(function()
				if not GuiShown("Quest") then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
				end
			end)
		end
	end
end)

do
	spawn(function()
		local localValue17_n17 = 0

		while task.wait() do
			if _G.AutoPlayerHunter then
				pcall(function()
					if GuiShown("Quest") then
						for _, child in pairs(game:GetService("Workspace").Characters:GetChildren()) do
							if not _G.AutoPlayerHunter then
								break
							end

							if child ~= game.Players.LocalPlayer.Character and QuestHas(child.Name) then
								local isEnabled_v1485 = false
								local isEnabled_v1486 = false

								while true do
									task.wait()

									local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart")
									local Humanoid = child:FindFirstChild("Humanoid")

									if not child.Parent or not HumanoidRootPart or not Humanoid then
										isEnabled_v1486 = true

										break
									end

									if Humanoid.Health <= 0 then
										isEnabled_v1485 = true

										break
									else
										if AutoHaki then
											AutoHaki()
										end

										if EquipWeapon then
											EquipWeapon(_G.SelectWeapon)
										end

										Useskill = true
										_tp(HumanoidRootPart.CFrame * CFrame.new(1, 7, 3))
										HumanoidRootPart.Size = Vector3.new(60, 60, 60)
										game:GetService("VirtualUser"):CaptureController()
										game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))

										if _G.AutoPlayerHunter ~= false then
											continue
										end
									end

									break
								end

								Useskill = false

								if (isEnabled_v1485 or isEnabled_v1486) and _G.AutoPlayerHunter and tick() - localValue17_n17 > 5 then
									localValue17_n17 = tick()
									game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("AbandonQuest")
								end
							end
						end
					else
						task.wait(0.5)

						if _G.AutoPlayerHunter then
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
						end
					end
				end)
			end
		end
	end)
end

do
	spawn(function()
		while task.wait(0.5) do
			if _G.AutoPvP then
				local PlayerGui = game.Players.LocalPlayer.PlayerGui

				if PlayerGui and PlayerGui.Main then
					if PlayerGui.Main:FindFirstChild("PvpDisabled") and PlayerGui.Main.PvpDisabled.Visible then
						pcall(function()
							game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
						end)
					end
				end
			end
		end
	end)
end

spawn(function()
	while task.wait(0.1) do
		if _G.SafeMode then
			local Character = game.Players.LocalPlayer.Character

			if Character then
				local exitTo2

				repeat
					local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

					exitTo2 = nil

					while true do
						if HumanoidRootPart then
							_tp(HumanoidRootPart.CFrame * CFrame.new(0, 1000, 0))
						end

						local exitTo

						while task.wait(0.1) do
							if _G.SafeMode then
								exitTo = 1

								break
							end
						end

						if exitTo ~= 1 then
							break
						end

						Character = game.Players.LocalPlayer.Character
						HumanoidRootPart = Character

						if HumanoidRootPart then
							exitTo2 = 1

							break
						end
					end
				until exitTo2 ~= 1

				return
			end
		end
	end
end)

do
	local Players3 = game:GetService("Players")
	local UserInputService2 = game:GetService("UserInputService")
	local RunService2 = game:GetService("RunService")
	local LocalPlayer5 = Players3.LocalPlayer
	local isEnabled_u1498 = false
	local localValue18_n18 = 50
	local connection
	local dataTable_t47 = {
		f = 0,
		b = 0,
		l = 0,
		r = 0
	}
	local BodyGyro
	local BodyVelocity

	updateControlsFromJoystick = function()
		local Character = LocalPlayer5.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if Humanoid then
			local MoveDirection = Humanoid.MoveDirection
			local CFrame_ = workspace.CurrentCamera and workspace.CurrentCamera.CFrame

			if CFrame_ and MoveDirection.Magnitude > 0.05 then
				local vectorToObjectSpaceResult_v1508 = CFrame_:VectorToObjectSpace(MoveDirection)

				dataTable_t47.f = vectorToObjectSpaceResult_v1508.Z < -0.1 and 1 or vectorToObjectSpaceResult_v1508.Z > 0.1 and -1 or 0
				dataTable_t47.b = 0
				dataTable_t47.l = vectorToObjectSpaceResult_v1508.X < -0.1 and -1 or 0
				dataTable_t47.r = vectorToObjectSpaceResult_v1508.X > 0.1 and 1 or 0
			else
				dataTable_t47.f = 0
				dataTable_t47.b = 0
				dataTable_t47.l = 0
				dataTable_t47.r = 0
			end
		end
	end
	UserInputService2.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and isEnabled_u1498 then
			if input.KeyCode == Enum.KeyCode.W then
				dataTable_t47.f = 1
			elseif input.KeyCode == Enum.KeyCode.S then
				dataTable_t47.b = -1
			elseif input.KeyCode == Enum.KeyCode.A then
				dataTable_t47.l = -1
			elseif input.KeyCode == Enum.KeyCode.D then
				dataTable_t47.r = 1
			end
		end
	end)
	UserInputService2.InputEnded:Connect(function(input)
		if isEnabled_u1498 then
			if input.KeyCode == Enum.KeyCode.W and dataTable_t47.f == 1 then
				dataTable_t47.f = 0
			elseif input.KeyCode == Enum.KeyCode.S and dataTable_t47.b == -1 then
				dataTable_t47.b = 0
			elseif input.KeyCode == Enum.KeyCode.A and dataTable_t47.l == -1 then
				dataTable_t47.l = 0
			elseif input.KeyCode == Enum.KeyCode.D and dataTable_t47.r == 1 then
				dataTable_t47.r = 0
			end
		end
	end)
	setupMobileControls = function()
		local connection2

		connection2 = RunService2.Heartbeat:Connect(function()
			if isEnabled_u1498 then
				updateControlsFromJoystick()
			elseif connection2 then
				connection2:Disconnect()
			end
		end)
	end
	toggleFly = function(toggleFlyArgument1_p122)
		isEnabled_u1498 = toggleFlyArgument1_p122

		if isEnabled_u1498 then
			if not LocalPlayer5.Character then
				return
			end

			local Humanoid = LocalPlayer5.Character:FindFirstChildOfClass("Humanoid")
			local Torso

			if LocalPlayer5.Character:FindFirstChild("Torso") then
				Torso = LocalPlayer5.Character.Torso
			else
				Torso = LocalPlayer5.Character.UpperTorso
			end

			if not Humanoid or not Torso then
				return
			end

			for _, descendant in ipairs(LocalPlayer5.Character:GetDescendants()) do
				if descendant:IsA("BasePart") then
					descendant.CanCollide = false
					descendant.Massless = true
				end
			end

			LocalPlayer5.Character.DescendantAdded:Connect(function(descendant)
				if isEnabled_u1498 and descendant:IsA("BasePart") then
					descendant.CanCollide = false
					descendant.Massless = true
				end
			end)
			BodyGyro = Instance.new("BodyGyro", Torso)
			BodyGyro.P = 90000
			BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
			BodyGyro.cframe = Torso.CFrame
			BodyVelocity = Instance.new("BodyVelocity", Torso)
			BodyVelocity.velocity = Vector3.new(0, 0, 0)
			BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
			Humanoid.PlatformStand = true
			setupMobileControls()
			connection = RunService2.Heartbeat:Connect(function()
				if not isEnabled_u1498 or not LocalPlayer5.Character then
					return
				end

				for _, descendant in ipairs(LocalPlayer5.Character:GetDescendants()) do
					if descendant:IsA("BasePart") and descendant.CanCollide then
						descendant.CanCollide = false
					end
				end

				if dataTable_t47.l + dataTable_t47.r == 0 and dataTable_t47.f + dataTable_t47.b == 0 then
					BodyVelocity.velocity = Vector3.new(0, 0, 0)
				else
					BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (dataTable_t47.f + dataTable_t47.b) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(dataTable_t47.l + dataTable_t47.r, (dataTable_t47.f + dataTable_t47.b) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * localValue18_n18
				end

				BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame
			end)
		else
			if connection then
				connection:Disconnect()
				connection = nil
			end

			if LocalPlayer5.Character then
				local Humanoid = LocalPlayer5.Character:FindFirstChildOfClass("Humanoid")

				if Humanoid then
					Humanoid.PlatformStand = false
				end

				for _, descendant in ipairs(LocalPlayer5.Character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						descendant.CanCollide = true
						descendant.Massless = false
					end
				end

				if BodyGyro then
					BodyGyro:Destroy()
				end

				if BodyVelocity then
					BodyVelocity:Destroy()
				end
			end

			dataTable_t47 = {
				f = 0,
				b = 0,
				l = 0,
				r = 0
			}
		end
	end
	_G.toggleFly = toggleFly
	updateFlySpeed = function(updateFlySpeedArgument1_p123)
		localValue18_n18 = updateFlySpeedArgument1_p123
	end
end

_G.updateFlySpeed = updateFlySpeed
NoCooldown = function()
	local Dodge = game.Players.LocalPlayer.Character:WaitForChild("Dodge")
	local getgcResult1_v1520, getgcResult2_v1521 = getgc()

	for _, v in next, getgcResult1_v1520, getgcResult2_v1521 do
		if typeof(v) == "function" and getfenv(v).script == Dodge then
			local next_ = next
			local getupvaluesResult1_v1525, getupvaluesResult2_v1526 = getupvalues(v)

			for k, loopIndex2_v2 in next_, getupvaluesResult1_v1525, getupvaluesResult2_v1526 do
				if tostring(loopIndex2_v2) == "0.4" then
					setupvalue(v, k, 0)
				end
			end
		end
	end
end

do
	spawn(function()
		while wait(0.2) do
			pcall(function()
				if InfAblities then
					if not LocalPlayer4.Character.HumanoidRootPart:FindFirstChild("Agility") then
						local clone = ReplicatedStorage3.FX.Agility:Clone()

						clone.Name = "Agility"
						clone.Parent = LocalPlayer4.Character.HumanoidRootPart
					end
				else
					local Agility = LocalPlayer4.Character.HumanoidRootPart:FindFirstChild("Agility")

					if Agility then
						Agility:Destroy()
					end
				end
			end)
		end
	end)
end

spawn(function()
	while wait(Sec) do
		if _G.AcceptAlly then
			pcall(function()
				for _, child in pairs(ply:GetChildren()) do
					if child.Name ~= LocalPlayer4.Name and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") then
						ReplicatedStorage3:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("AcceptAlly", child.Name)
					end
				end
			end)
		end
	end
end)

do
	spawn(function()
		while wait(Sec) do
			if _G.TPNpc then
				pcall(function()
					for _, child in pairs(ReplicatedStorage3.NPCs:GetChildren()) do
						if child.Name == NPClist then
							_tp(child.HumanoidRootPart.CFrame)
						end
					end
				end)
			end
		end
	end)
end

do
	local ReplicatedStorage4 = game:GetService("ReplicatedStorage")

	spawn(function()
		while wait(Sec) do
			pcall(function()
				if _G.PortalUnLock then
					if Attack.Pos(CstlePos_Miti, 8) then
						ReplicatedStorage4.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
					elseif Attack.Pos(Man3Pos_Miti, 8) then
						ReplicatedStorage4.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
					elseif Attack.Pos(HydraPos_Miti, 8) then
						ReplicatedStorage4.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5748.7587890625, 610.44982910156, -267.81704711914))
					elseif Attack.Pos(HydratoCastle, 8) then
						ReplicatedStorage4.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
					end
				end
			end)
		end
	end)
	task.spawn(function()
		while task.wait() do
			if _G.daylightN then
				if _G.SelectDN == "Day" then
					Lighting.ClockTime = 12
				elseif _G.SelectDN == "Night" then
					Lighting.ClockTime = 0
				end
			end
		end
	end)
	spawn(function()
		while task.wait() do
			if _G.WalkWater then
				pcall(function()
					if LocalPlayer4.Character then
						if LocalPlayer4.Character:FindFirstChild("LeftFoot") then
							local clone = ReplicatedStorage4.Assets.Models.IceSpikes4:Clone()

							clone.Parent = workspace
							clone.Size = Vector3.new(3 + math.random(10, 12), 1.7, 3 + math.random(10, 12))
							clone.Color = Color3.fromRGB(128, 187, 219)
							clone.CFrame = CFrame.new(LocalPlayer4.Character.Head.Position.X, -3.8, LocalPlayer4.Character.Head.Position.Z) * CFrame.Angles((math.random() - 0.5) * 0.06, math.random() * 7, (math.random() - 0.5) * 0.07)

							local dataTable_t48 = {
								Size = Vector3.new(0, 0.3, 0)
							}
							local tween = TW:Create(clone, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), dataTable_t48)

							tween.Completed:Connect(function()
								clone:Destroy()
							end)
							tween:Play()
						end
					end
				end)
			end
		end
	end)
	Number = Number or math.random(1, 1000000)

	local Team = LocalPlayer4.Team

	EspPly = function()
		local children, children_v1541 = game.Players:GetChildren()

		for _, v in next, children, children_v1541 do
			pcall(function()
				if not isnil(v.Character) then
					if PlayerEsp then
						local ok = isnil(v.Character.Head)

						if not ok then
							ok = v.Character.Head:FindFirstChild("NameEsp" .. Number)
						end

						if ok then
							if v.Character.Head:FindFirstChild("NameEsp" .. Number) then
								v.Character.Head["NameEsp" .. Number].TextLabel.Text = v.Name .. " | " .. round((LocalPlayer4.Character.Head.Position - v.Character.Head.Position).Magnitude / 3) .. " M\nHealth : " .. round(v.Character.Humanoid.Health * 100 / v.Character.Humanoid.MaxHealth) .. "%"
							end
						else
							local BillboardGui = Instance.new("BillboardGui", v.Character.Head)

							BillboardGui.Name = "NameEsp" .. Number
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = v.Character.Head
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = Enum.Font.Code
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Text = v.Name .. " \n" .. round((LocalPlayer4.Character.Head.Position - v.Character.Head.Position).Magnitude / 3) .. " M"
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5

							if v.Team == Team then
								TextLabel.TextColor3 = Color3.new(0, 0, 254)
							else
								TextLabel.TextColor3 = Color3.new(255, 0, 0)
							end
						end
					elseif v.Character.Head:FindFirstChild("NameEsp" .. Number) then
						v.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end
			end)
		end
	end
	LocationEsp = function()
		local children, children_v1548 = workspace._WorldOrigin.Locations:GetChildren()

		for _, v in next, children, children_v1548 do
			pcall(function()
				if IslandESP then
					if v.Name ~= "Sea" then
						if v:FindFirstChild("NameEsp") then
							v.NameEsp.TextLabel.Text = v.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - v.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", v)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = v
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = Enum.Font.Code
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(98, 252, 252)
							TextLabel.Text = v.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - v.Position).Magnitude / 3) .. " M"
						end
					end
				elseif v:FindFirstChild("NameEsp") then
					v:FindFirstChild("NameEsp"):Destroy()
				end
			end)
		end
	end
	DevEsp = function()
		local children, children_v1554 = workspace:GetChildren()

		for _, v in next, children, children_v1554 do
			pcall(function()
				if DevilFruitESP then
					if string.find(v.Name, "Fruit") then
						if v.Handle:FindFirstChild("NameEsp" .. Number) then
							v.Handle["NameEsp" .. Number].TextLabel.Text = "[" .. v.Name .. "]" .. "   \n" .. round((LocalPlayer4.Character.Head.Position - v.Handle.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", v.Handle)

							BillboardGui.Name = "NameEsp" .. Number
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = v.Handle
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = Enum.Font.Code
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
							TextLabel.Text = v.Name .. " \n" .. round((LocalPlayer4.Character.Head.Position - v.Handle.Position).Magnitude / 3) .. " M"
						end
					end
				elseif v:FindFirstChild("Handle") then
					if v.Handle:FindFirstChild("NameEsp" .. Number) then
						v.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end
			end)
		end
	end
	flowerEsp = function()
		for _, child in pairs(workspace:GetChildren()) do
			pcall(function()
				if child.Name == "Flower2" or child.Name == "Flower1" then
					if FlowerESP then
						if child:FindFirstChild("NameEsp" .. Number) then
							child["NameEsp" .. Number].TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", child)

							BillboardGui.Name = "NameEsp" .. Number
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = child
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = Enum.Font.Code
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(88, 214, 252)

							if child.Name == "Flower1" then
								TextLabel.Text = "Blue Flower" .. " \n" .. round((LocalPlayer4.Character.Head.Position - child.Position).Magnitude / 3) .. " M"
							elseif child.Name == "Flower2" then
								TextLabel.Text = "Red Flower" .. " \n" .. round((LocalPlayer4.Character.Head.Position - child.Position).Magnitude / 3) .. " M"
							end
						end
					elseif child:FindFirstChild("NameEsp" .. Number) then
						child:FindFirstChild("NameEsp" .. Number):Destroy()
					end
				end
			end)
		end
	end
	EventIslandEsp = function()
		for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
			pcall(function()
				if EspEventIsland then
					if child.Name == "Mirage Island" or child.Name == "Prehistoric Island" or child.Name == "Kitsune Island" then
						if child:FindFirstChild("NameEsp") then
							child.NameEsp.TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", child)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = child
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = "Code"
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
							TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.Position).Magnitude / 3) .. " M"
						end
					end
				elseif child:FindFirstChild("NameEsp") then
					child:FindFirstChild("NameEsp"):Destroy()
				end
			end)
		end
	end
	gearEsp = function()
		local MysticIsland = workspace.Map:FindFirstChild("MysticIsland")

		if not MysticIsland then
			return
		end

		for _, descendant in pairs(MysticIsland:GetDescendants()) do
			pcall(function()
				if ESPGear then
					if descendant.Name == "Part" and descendant.Material == Enum.Material.Neon then
						if descendant:FindFirstChild("NameEsp") then
							descendant.NameEsp.TextLabel.Text = "Gear" .. "   \n" .. round((LocalPlayer4.Character.Head.Position - descendant.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", descendant)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = descendant
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = "Code"
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
							TextLabel.Text = "Gear" .. "   \n" .. round((LocalPlayer4.Character.Head.Position - descendant.Position).Magnitude / 3) .. " M"
						end
					end
				elseif descendant:FindFirstChild("NameEsp") then
					descendant:FindFirstChild("NameEsp"):Destroy()
				end
			end)
		end
	end
	AdvanFruitEsp = function()
		if advanEsp then
			for _, child in pairs(ReplicatedStorage4.NPCs:GetChildren()) do
				if child.Name == "Advanced Fruit Dealer" then
					if not workspace:FindFirstChild("Adv") then
						Adv = Instance.new("Part")
						Adv.Name = "Adv"
						Adv.Transparency = 1
						Adv.Size = Vector3.new(1, 1, 1)
						Adv.Anchored = true
						Adv.CanCollide = false
						Adv.Parent = workspace
						Adv.CFrame = child.HumanoidRootPart.CFrame
					elseif workspace:FindFirstChild("Adv") then
						if Adv:FindFirstChild("NameEsp") then
							Adv.NameEsp.TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", Adv)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = Adv
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = "Code"
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
							TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						end
					end
				end
			end
		elseif workspace:FindFirstChild("Adv") then
			workspace:FindFirstChild("Adv"):Destroy()
		end
	end
	HakiClorEsp = function()
		if ColorEsp then
			for _, child in pairs(ReplicatedStorage4.NPCs:GetChildren()) do
				if child.Name == "Barista Cousin" then
					if not workspace:FindFirstChild("Gay") then
						Gay = Instance.new("Part")
						Gay.Name = "Gay"
						Gay.Transparency = 1
						Gay.Size = Vector3.new(1, 1, 1)
						Gay.Anchored = true
						Gay.CanCollide = false
						Gay.Parent = workspace
						Gay.CFrame = child.HumanoidRootPart.CFrame
					elseif workspace:FindFirstChild("Gay") then
						if Gay:FindFirstChild("NameEsp") then
							Gay.NameEsp.TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", Gay)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = Gay
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = "Code"
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
							TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						end
					end
				end
			end
		elseif workspace:FindFirstChild("Gay") then
			workspace:FindFirstChild("Gay"):Destroy()
		end
	end
	LegenSword = function()
		if LegenS then
			for _, child in pairs(ReplicatedStorage4.NPCs:GetChildren()) do
				if child.Name == "Legendary Sword Dealer" then
					if not workspace:FindFirstChild("Lgd") then
						Lgd = Instance.new("Part")
						Lgd.Name = "Lgd"
						Lgd.Transparency = 1
						Lgd.Size = Vector3.new(1, 1, 1)
						Lgd.Anchored = true
						Lgd.CanCollide = false
						Lgd.Parent = workspace
						Lgd.CFrame = child.HumanoidRootPart.CFrame
					elseif workspace:FindFirstChild("Lgd") then
						if Lgd:FindFirstChild("NameEsp") then
							Lgd.NameEsp.TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						else
							local BillboardGui = Instance.new("BillboardGui", Lgd)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(1, 200, 1, 30)
							BillboardGui.Adornee = Lgd
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = "Code"
							TextLabel.FontSize = "Size14"
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = "Top"
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
							TextLabel.Text = child.Name .. "   \n" .. round((LocalPlayer4.Character.Head.Position - child.HumanoidRootPart.Position).Magnitude / 3) .. " M"
						end
					end
				end
			end
		elseif workspace:FindFirstChild("Lgd") then
			workspace:FindFirstChild("Lgd"):Destroy()
		end
	end
end

ChestEsp = function()
	if ChestESP then
		local tagged = game:GetService("CollectionService"):GetTagged("_ChestTagged")

		for _, v in ipairs(tagged) do
			pcall(function()
				local Magnitude = (v:GetPivot().Position - LocalPlayer4.Character.Head.Position).Magnitude

				v:GetFullName():gsub("[^%w_]", "_")

				local ChestEspAttachment = v:FindFirstChild("ChestEspAttachment")

				if not ChestEspAttachment then
					local Attachment = Instance.new("Attachment")

					Attachment.Name = "ChestEspAttachment"
					Attachment.Parent = v
					Attachment.Position = Vector3.new(0, 3, 0)

					local BillboardGui = Instance.new("BillboardGui")

					BillboardGui.Name = "NameEsp"
					BillboardGui.Size = UDim2.new(0, 200, 0, 30)
					BillboardGui.Adornee = Attachment
					BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
					BillboardGui.AlwaysOnTop = true
					BillboardGui.Parent = Attachment

					local TextLabel = Instance.new("TextLabel")

					TextLabel.Font = Enum.Font.Code
					TextLabel.TextSize = 14
					TextLabel.TextWrapped = true
					TextLabel.Size = UDim2.new(1, 0, 1, 0)
					TextLabel.TextYAlignment = Enum.TextYAlignment.Top
					TextLabel.BackgroundTransparency = 1
					TextLabel.TextStrokeTransparency = 0.5
					TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
					TextLabel.Parent = BillboardGui
				end

				local NameEsp = ChestEspAttachment and ChestEspAttachment:FindFirstChild("NameEsp")

				if NameEsp then
					local flooredNumber_v1593 = math.floor(Magnitude / 3)

					NameEsp.TextLabel.Text = string.format("[%s] %d M", v.Name:gsub("Label", ""), flooredNumber_v1593)
				end
			end)
		end
	else
		for _, v in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
			local ChestEspAttachment = v:FindFirstChild("ChestEspAttachment")

			if ChestEspAttachment then
				ChestEspAttachment:Destroy()
			end
		end
	end
end
berriesEsp = function()
	if BerryEsp then
		local tagged = game:GetService("CollectionService"):GetTagged("BerryBush")

		for _, v in ipairs(tagged) do
			pcall(function()
				local Position = v.Parent:GetPivot().Position

				for _, loopIndex2_v2 in pairs(v:GetAttributes()) do
					if loopIndex2_v2 then
						local name = "BerryEspPart_" .. loopIndex2_v2 .. "_" .. tostring(Position)
						local Part2 = workspace:FindFirstChild(name)

						if not Part2 then
							Part2 = Instance.new("Part")
							Part2.Name = name
							Part2.Transparency = 1
							Part2.Size = Vector3.new(1, 1, 1)
							Part2.Anchored = true
							Part2.CanCollide = false
							Part2.Parent = workspace
							Part2.CFrame = CFrame.new(Position)
						end

						if not Part2:FindFirstChild("NameEsp") then
							local BillboardGui = Instance.new("BillboardGui", Part2)

							BillboardGui.Name = "NameEsp"
							BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
							BillboardGui.Size = UDim2.new(0, 200, 0, 30)
							BillboardGui.Adornee = Part2
							BillboardGui.AlwaysOnTop = true

							local TextLabel = Instance.new("TextLabel", BillboardGui)

							TextLabel.Font = Enum.Font.Code
							TextLabel.TextSize = 14
							TextLabel.TextWrapped = true
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.TextYAlignment = Enum.TextYAlignment.Top
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextStrokeTransparency = 0.5
							TextLabel.TextColor3 = Color3.fromRGB(80, 245, 245)
						end

						local NameEsp = Part2:FindFirstChild("NameEsp")
						local position_v1608 = (LocalPlayer4.Character.Head.Position - Position).Magnitude / 3

						if NameEsp then
							NameEsp.TextLabel.Text = "[" .. loopIndex2_v2 .. "]" .. " " .. math.round(position_v1608) .. " M"
						end
					end
				end
			end)
		end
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
Core.EspPly = EspPly
Core.LocationEsp = LocationEsp
Core.DevEsp = DevEsp
Core.flowerEsp = flowerEsp
Core.EventIslandEsp = EventIslandEsp
Core.gearEsp = gearEsp
Core.AdvanFruitEsp = AdvanFruitEsp
Core.HakiClorEsp = HakiClorEsp
Core.LegenSword = LegenSword
Core.ChestEsp = ChestEsp
Core.berriesEsp = berriesEsp

do
	if Core.Halloween then
		Core.Halloween:Destroy()
	end

	local halloween = {
		Enabled = {},
		Status = "Idle",
		Connections = {},
		Live = true,
		Errors = 0,
		NextAction = 0,
		NextSummon = 0,
		NextGacha = 0
	}

	Core.Halloween = halloween

	local LocalPlayer5 = game:GetService("Players").LocalPlayer
	local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
	local CollectionService = game:GetService("CollectionService")
	local Remotes_ = ReplicatedStorage4:WaitForChild("Remotes")
	local HalloweenEvent = Remotes_:FindFirstChild("HalloweenEvent")
	local HalloweenFunction = Remotes_:FindFirstChild("HalloweenFunction")
	local Global = require(ReplicatedStorage4.Global)
	local obj = setmetatable({}, {
		__mode = "k"
	})

	halloween.StopMovement = function(stopMovementArgument1_p124)
		if stopMovementArgument1_p124.Moving then
			if Core.HalloweenStopTween then
				Core.HalloweenStopTween()
			else
				local rootResult_v1620 = stopMovementArgument1_p124:Root()

				if rootResult_v1620 then
					_tp(rootResult_v1620.CFrame)
				end
			end

			stopMovementArgument1_p124.Moving = false
		end
	end
	halloween.Destroy = function(destroyArgument1_p125)
		destroyArgument1_p125.Live = false
		destroyArgument1_p125:StopMovement()

		for _, connection in ipairs(destroyArgument1_p125.Connections) do
			connection:Disconnect()
		end
	end
	halloween.SetEnabled = function(setEnabledArgument1_p126, setEnabledArgument2_p127, setEnabledArgument3_p128)
		setEnabledArgument1_p126.Enabled[setEnabledArgument2_p127] = setEnabledArgument3_p128 == true
		setEnabledArgument1_p126:StopMovement()
		setEnabledArgument1_p126.Status = setEnabledArgument3_p128 and "Starting " .. setEnabledArgument2_p127 or "Idle"
	end
	halloween.Root = function()
		local Character = LocalPlayer5.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		return Humanoid and Humanoid.Health > 0 and Character:FindFirstChild("HumanoidRootPart") or nil
	end
	halloween.Position = function(positionArgument1_p129, positionArgument2_p130)
		if positionArgument2_p130:IsA("BasePart") then
			return positionArgument2_p130.CFrame
		end

		if positionArgument2_p130:IsA("Model") then
			return positionArgument2_p130:GetPivot()
		end

		local BasePart = positionArgument2_p130:FindFirstChildWhichIsA("BasePart", true)

		return BasePart and BasePart.CFrame
	end
	halloween.Move = function(moveArgument1_p131, moveArgument2_p132, moveArgument3_p133)
		local rootResult_v1626 = moveArgument1_p131:Root()

		if not rootResult_v1626 or not moveArgument2_p132 then
			return false
		end

		if (rootResult_v1626.Position - moveArgument2_p132.Position).Magnitude <= (moveArgument3_p133 or 8) then
			moveArgument1_p131:StopMovement()

			return true
		end

		moveArgument1_p131.Moving = true
		_tp(moveArgument2_p132)

		return false
	end
	halloween.Nearest = function(nearestArgument1_p134, nearestArgument2_p135, nearestArgument3_p136)
		local rootResult_v1627 = nearestArgument1_p134:Root()

		if not rootResult_v1627 then
			return
		end

		local localValue1628_v1628
		local localValue1629_v1629

		for _, v in ipairs(nearestArgument2_p135) do
			if v.Parent and (not nearestArgument3_p136 or nearestArgument3_p136(v)) then
				local positionResult_v1632 = nearestArgument1_p134:Position(v)

				if positionResult_v1632 then
					local Magnitude = (positionResult_v1632.Position - rootResult_v1627.Position).Magnitude

					if not localValue1629_v1629 or Magnitude < localValue1629_v1629 then
						localValue1628_v1628 = v
						localValue1629_v1629 = Magnitude
					end
				end
			end
		end

		return localValue1628_v1628
	end
	halloween.Fight = function(fightArgument1_p137, fightArgument2_p138)
		fightArgument1_p137.Status = "Fighting " .. fightArgument2_p138.Name
		fightArgument1_p137.Moving = true
		Attack.Kill(fightArgument2_p138, true)

		local Character = LocalPlayer5.Character
		local Tool = Character and Character:FindFirstChildOfClass("Tool")

		if Tool then
			fightArgument1_p137:Strike(Tool)
		end
	end
	halloween.Strike = function(strikeArgument1_p139, strikeArgument2_p140)
		local getthreadidentity_ = getthreadidentity and getthreadidentity() or 8

		if setthreadidentity then
			setthreadidentity(2)
		end

		local ok, result = pcall(function()
			require(ReplicatedStorage4.Controllers.CombatController):Attack(strikeArgument2_p140)
		end)

		if setthreadidentity then
			setthreadidentity(getthreadidentity_)
		end

		if not ok then
			error(result)
		end
	end
	halloween.Enemy = function(enemyArgument1_p141, enemyArgument2_p142)
		local Enemies_ = workspace:FindFirstChild("Enemies")
		local children_v1640 = Enemies_ and enemyArgument1_p141:Nearest(Enemies_:GetChildren(), function(anonymousFunctionArgument1_p143)
			local attribute2 = anonymousFunctionArgument1_p143:GetAttribute("LocalEnemy")
			local Humanoid = anonymousFunctionArgument1_p143:FindFirstChildOfClass("Humanoid")

			return (not attribute2 or attribute2 == LocalPlayer5.Name) and Humanoid and Humanoid.Health > 0 and anonymousFunctionArgument1_p143:FindFirstChild("HumanoidRootPart") and enemyArgument2_p142(anonymousFunctionArgument1_p143)
		end)

		return children_v1640
	end
	halloween.Prompt = function(promptArgument1_p144, promptArgument2_p145)
		local ProximityPrompt = promptArgument2_p145:FindFirstChildWhichIsA("ProximityPrompt", true)

		if not ProximityPrompt or not ProximityPrompt.Enabled then
			return false
		end

		local Parent = ProximityPrompt.Parent

		if promptArgument1_p144:Move(Parent:IsA("Attachment") and Parent.WorldCFrame or promptArgument1_p144:Position(Parent), math.min(ProximityPrompt.MaxActivationDistance, 8)) and promptArgument1_p144.NextAction <= os.clock() then
			promptArgument1_p144.NextAction = os.clock() + 2

			if fireproximityprompt then
				fireproximityprompt(ProximityPrompt)
			else
				ProximityPrompt:InputHoldBegin()
				task.wait(ProximityPrompt.HoldDuration)
				ProximityPrompt:InputHoldEnd()
			end
		end

		return true
	end
	halloween.DoorStep = function(doorStepArgument1_p146)
		if not HalloweenEvent or not HalloweenFunction then
			doorStepArgument1_p146.Status = "Halloween doors unavailable"

			return
		end

		if doorStepArgument1_p146.Door and not doorStepArgument1_p146.Door.Parent then
			doorStepArgument1_p146.Door = nil
		end

		if Global.ALREADYINDOOR or doorStepArgument1_p146.Door then
			local handler_v1645 = doorStepArgument1_p146:Enemy(function(anonymousFunctionArgument1_p147)
				return anonymousFunctionArgument1_p147:GetAttribute("LocalEnemy") == LocalPlayer5.Name
			end)

			if handler_v1645 then
				doorStepArgument1_p146:Fight(handler_v1645)

				return
			end

			if doorStepArgument1_p146.Enabled.Bosses and doorStepArgument1_p146.Door then
				if doorStepArgument1_p146.Door:GetAttribute("BOSS_ACTIVE") then
					local Part2 = doorStepArgument1_p146.Door:FindFirstChild("Part")

					if Part2 then
						doorStepArgument1_p146.Status = "Entering Hellfire boss door"
						doorStepArgument1_p146:Move(Part2.CFrame * CFrame.new(0, 0, 4), 2)

						return
					end
				end
			end

			doorStepArgument1_p146:StopMovement()
			doorStepArgument1_p146.Status = "Completing " .. (doorStepArgument1_p146.DoorEventName or "door challenge")
			doorStepArgument1_p146:Cards()
			doorStepArgument1_p146:Dialogue()

			if doorStepArgument1_p146.Door and not Global.ALREADYINDOOR and os.clock() - doorStepArgument1_p146.OpenedAt > 12 then
				doorStepArgument1_p146.Door = nil
			end

			return
		end

		if not workspace:GetAttribute("HalloweenEventActive") then
			doorStepArgument1_p146.Status = "Waiting for Trick Or Treat event"

			return
		end

		local Map = workspace:FindFirstChild("Map")
		local handler_v1648 = Map and doorStepArgument1_p146:Nearest(Map:QueryDescendants("#HalloweenDoor"), function(anonymousFunctionArgument1_p148)
			local attributeValue_v1649 = not anonymousFunctionArgument1_p148:GetAttribute("DoorOpen")

			if attributeValue_v1649 then
				attributeValue_v1649 = (tonumber(anonymousFunctionArgument1_p148:GetAttribute("CooldownUntil")) or 0) <= workspace:GetServerTimeNow()
			end

			if attributeValue_v1649 then
				attributeValue_v1649 = (obj[anonymousFunctionArgument1_p148] or 0) < os.clock()
			end

			return attributeValue_v1649
		end)

		if handler_v1648 then
			doorStepArgument1_p146.Status = "Moving to ready Halloween door"

			local Part2 = handler_v1648:FindFirstChild("Part") or handler_v1648:FindFirstChild("Proximity")
			local cFrame3 = Part2 and CFrame.lookAt(Part2.Position + Part2.CFrame.LookVector * 5, Part2.Position)

			if Part2 and doorStepArgument1_p146:Move(cFrame3, 3) and doorStepArgument1_p146.NextAction <= os.clock() then
				doorStepArgument1_p146.NextAction = os.clock() + 3
				obj[handler_v1648] = os.clock() + 20

				local now = os.clock()

				doorStepArgument1_p146.Door = handler_v1648
				doorStepArgument1_p146.OpenedAt = now

				if not HalloweenFunction:InvokeServer(handler_v1648) then
					doorStepArgument1_p146.Door = nil
				end
			end

			return
		end

		local loadedModule_v1653 = require(ReplicatedStorage4.Modules.Data.SharedEventData).Halloween2025.EventIslands[World3 and "Sea3" or World2 and "Sea2" or "Sea1"]

		if LocalPlayer5:GetAttribute("CurrentLocation") == loadedModule_v1653 or LocalPlayer5:GetAttribute("ExactLocation") == loadedModule_v1653 then
			doorStepArgument1_p146.Status = "Waiting for a ready door"

			return
		elseif (doorStepArgument1_p146.EventTravelAt or 0) <= os.clock() then
			doorStepArgument1_p146:StopMovement()
			doorStepArgument1_p146.EventTravelAt = os.clock() + 15
			doorStepArgument1_p146.TravelUntil = os.clock() + 8
			doorStepArgument1_p146.Status = "Traveling to Trick Or Treat event"
			Remotes_.CommF_:InvokeServer("TeleportToSpawn", true)
		else
			doorStepArgument1_p146.Status = "Waiting for a ready door"
		end
	end
	halloween.PumpkinStep = function(pumpkinStepArgument1_p149)
		local PumpkinHunt = workspace:FindFirstChild("PumpkinHunt")

		if PumpkinHunt then
			local children_v1655 = pumpkinStepArgument1_p149:Nearest(PumpkinHunt:GetChildren(), function(anonymousFunctionArgument1_p150)
				local attribute2 = anonymousFunctionArgument1_p150:GetAttribute("PumpkinState")

				return attribute2 == nil or attribute2 == "Idle" or attribute2 == "Whole"
			end)

			if children_v1655 then
				pumpkinStepArgument1_p149.Status = "Breaking pumpkin"

				if pumpkinStepArgument1_p149:Move(pumpkinStepArgument1_p149:Position(children_v1655) * CFrame.new(0, 0, 4), 7) then
					EquipWeapon(_G.SelectWeapon)

					local Tool = LocalPlayer5.Character:FindFirstChildOfClass("Tool")

					if Tool and (Tool.ToolTip == "Melee" or Tool.ToolTip == "Sword") then
						local rootResult_v1658 = pumpkinStepArgument1_p149:Root()
						local Position = children_v1655:GetPivot().Position

						rootResult_v1658.CFrame = CFrame.lookAt(rootResult_v1658.Position, Vector3.new(Position.X, rootResult_v1658.Position.Y, Position.Z))
						pumpkinStepArgument1_p149:Strike(Tool)
					else
						pumpkinStepArgument1_p149.Status = "Select a melee weapon or sword"
					end
				end

				return
			end
		end

		pumpkinStepArgument1_p149.Status = "Waiting for pumpkins"
		pumpkinStepArgument1_p149:StopMovement()
	end
	halloween.SummonStep = function(summonStepArgument1_p151)
		if summonStepArgument1_p151.RitualPendingUntil and os.clock() < summonStepArgument1_p151.RitualPendingUntil then
			local DapperJackGateway = workspace:FindFirstChild("DapperJackGateway")

			summonStepArgument1_p151.Status = "Waiting for Great Pumpkin gateway"

			if DapperJackGateway then
				summonStepArgument1_p151:Prompt(DapperJackGateway)
			else
				summonStepArgument1_p151:StopMovement()
			end

			return true
		end

		if os.clock() < summonStepArgument1_p151.NextSummon then
			return false
		end

		local DapperJackRitual = Remotes_:FindFirstChild("DapperJackRitual")

		if not DapperJackRitual then
			summonStepArgument1_p151.Status = "Great Pumpkin ritual unavailable in this sea"

			return false
		end

		local handler_v1662 = summonStepArgument1_p151:Nearest(CollectionService:GetTagged("DapperJackCauldron"), function(anonymousFunctionArgument1_p152)
			return anonymousFunctionArgument1_p152:IsDescendantOf(workspace)
		end)

		if summonStepArgument1_p151.RitualStatus then
			if (summonStepArgument1_p151.RitualCheckAt or 0) <= os.clock() then
				summonStepArgument1_p151.RitualStatus = DapperJackRitual:InvokeServer("Status")
				summonStepArgument1_p151.RitualCheckAt = os.clock() + 5
			end
		else
			summonStepArgument1_p151.RitualStatus = DapperJackRitual:InvokeServer("Status")
			summonStepArgument1_p151.RitualCheckAt = os.clock() + 5
		end

		local RitualStatus = summonStepArgument1_p151.RitualStatus

		summonStepArgument1_p151.NextSummon = os.clock() + 5

		if type(RitualStatus) ~= "table" or not RitualStatus.Open then
			summonStepArgument1_p151.Status = "Waiting for Great Pumpkin ritual"

			return false
		end

		if RitualStatus.Active or RitualStatus.Busy then
			summonStepArgument1_p151.NextSummon = 0
			summonStepArgument1_p151.Status = "Great Pumpkin ritual active"

			local DapperJackGateway = workspace:FindFirstChild("DapperJackGateway")

			if DapperJackGateway then
				summonStepArgument1_p151:Prompt(DapperJackGateway)
			else
				summonStepArgument1_p151:StopMovement()
			end

			return true
		end

		local Costs = RitualStatus.Costs or {}

		for _, Cost in ipairs(Costs) do
			if not (Cost.Have < Cost.Amount) then
				continue
			end

			summonStepArgument1_p151.Status = "Need " .. Cost.Amount .. " " .. Cost.Name

			return false
		end

		if handler_v1662 then
			summonStepArgument1_p151.NextSummon = 0
			summonStepArgument1_p151.Status = "Moving to Witch ritual"

			if summonStepArgument1_p151:Move(summonStepArgument1_p151:Position(handler_v1662), 8) then
				local response = DapperJackRitual:InvokeServer("Summon")

				summonStepArgument1_p151.Status = "Ritual: " .. tostring(response)

				if response == "Started" or response == "Active" then
					summonStepArgument1_p151.RitualPendingUntil = os.clock() + 30
				end

				summonStepArgument1_p151.RitualStatus = nil
				summonStepArgument1_p151.NextSummon = os.clock() + 15
			end

			return true
		end

		local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
		local Locations = _WorldOrigin and _WorldOrigin:FindFirstChild("Locations")
		local loadedModule_v1671 = require(ReplicatedStorage4.Modules.Data.SharedEventData).Halloween2025.EventIslands[World3 and "Sea3" or World2 and "Sea2" or "Sea1"]
		local KingdomOfRose = Locations and (Locations:FindFirstChild(loadedModule_v1671) or World2 and Locations:FindFirstChild("Kingdom of Rose"))

		summonStepArgument1_p151.Status = "Traveling to Witch cauldron"
		summonStepArgument1_p151.NextSummon = 0

		if KingdomOfRose then
			summonStepArgument1_p151:Move(summonStepArgument1_p151:Position(KingdomOfRose), 10)
		end

		return true
	end
	halloween.Dialogue = function(dialogueArgument1_p153)
		local DialogueGui = LocalPlayer5.PlayerGui:FindFirstChild("DialogueGui")

		if DialogueGui and DialogueGui.Enabled and require(ReplicatedStorage4.DialogueController).Active then
			if (dialogueArgument1_p153.NextClick or 0) <= os.clock() then
				local localValue1674_v1674
				local localValue1675_v1675

				for _, v in ipairs(DialogueGui:QueryDescendants("GuiButton")) do
					local objectName_v1678 = tonumber(v.Parent.Name:match("option(%d+)$"))

					if v.Name == "advanceButton" or v.Name == "pageButton" then
						objectName_v1678 = 100
					end

					if objectName_v1678 and v.Visible and v.Active and v.Interactable and (not localValue1675_v1675 or objectName_v1678 < localValue1675_v1675) then
						localValue1674_v1674 = v
						localValue1675_v1675 = objectName_v1678
					end
				end

				if localValue1674_v1674 then
					if firesignal then
						if #getconnections(localValue1674_v1674.Activated) > 0 then
							firesignal(localValue1674_v1674.Activated)
						else
							firesignal(localValue1674_v1674.MouseButton1Click)
						end
					end

					dialogueArgument1_p153.NextClick = os.clock() + 1

					return
				end
			end
		end

		local Main = LocalPlayer5.PlayerGui:FindFirstChild("Main")
		local Dialogue = Main and Main:FindFirstChild("Dialogue")

		if Dialogue and Dialogue.Visible then
			if not (os.clock() < (dialogueArgument1_p153.NextClick or 0)) then
				for _, v in ipairs(Dialogue:QueryDescendants("TextButton, ImageButton")) do
					if v.Visible and v.Active then
						local Text = v:IsA("TextButton") and v.Text or ""
						local TextLabel = v:FindFirstChildWhichIsA("TextLabel", true)

						if TextLabel then
							Text = TextLabel.Text
						end

						local lowerResult_v1685 = Text:lower()

						if lowerResult_v1685 ~= "" and not lowerResult_v1685:find("decline") and not lowerResult_v1685:find("cancel") and not lowerResult_v1685:find("leave") and not lowerResult_v1685:find("robux") then
							if firesignal then
								firesignal(v.Activated)
								firesignal(v.MouseButton1Click)
							end

							dialogueArgument1_p153.NextClick = os.clock() + 1

							break
						end
					end
				end

				return
			end
		end
	end
	halloween.Cards = function(cardsArgument1_p154)
		if os.clock() < (cardsArgument1_p154.NextCard or 0) then
			return
		end

		local ConcentrationGame = require(ReplicatedStorage4.Controllers.UI.ConcentrationGame)

		if not ConcentrationGame.IsInitialized or not ConcentrationGame._IsOpen or not ConcentrationGame._GameId then
			return
		end

		local _ServerBoard = ConcentrationGame._ServerBoard

		if not _ServerBoard or not _ServerBoard.Cells then
			return
		end

		if cardsArgument1_p154.CardGame ~= ConcentrationGame._GameId then
			cardsArgument1_p154.CardGame = ConcentrationGame._GameId
			cardsArgument1_p154.CardMemory = {}
		end

		local localValue1688_v1688
		local localValue1689_v1689
		local localValue49_t49
		local emptyTable_t50 = {}

		for i, cell in ipairs(_ServerBoard.Cells) do
			if cell.Id then
				cardsArgument1_p154.CardMemory[i] = cell.Id
			end

			if cell.State ~= "Matched" then
				if not (cell.State ~= "Revealed" or ConcentrationGame._HiddenCells[i]) then
					localValue1688_v1688 = i
				end

				local localValue1694_v1694 = cardsArgument1_p154.CardMemory[i]

				if localValue1694_v1694 and emptyTable_t50[localValue1694_v1694] then
					localValue49_t49 = {
						emptyTable_t50[localValue1694_v1694],
						i
					}
				elseif localValue1694_v1694 then
					emptyTable_t50[localValue1694_v1694] = i
				end

				if not localValue1694_v1694 and not localValue1689_v1689 then
					localValue1689_v1689 = i
				end
			end
		end

		if ConcentrationGame._IsBusy then
			return
		end

		local localValue1695_v1695
		local localValue1696_v1696

		if localValue1688_v1688 then
			for k, v in pairs(cardsArgument1_p154.CardMemory) do
				if k ~= localValue1688_v1688 and v == cardsArgument1_p154.CardMemory[localValue1688_v1688] and _ServerBoard.Cells[k].State ~= "Matched" then
					localValue1695_v1695 = k

					break
				end
			end

			localValue1696_v1696 = localValue1695_v1695 or localValue1689_v1689
		elseif localValue49_t49 then
			localValue1696_v1696 = localValue49_t49[1]
		else
			localValue1696_v1696 = localValue1689_v1689
		end

		if not localValue1696_v1696 then
			return
		end

		if not cardsArgument1_p154.FlipCard and filtergc then
			cardsArgument1_p154.FlipCard = filtergc("function", {
				Constants = {
					"Flip",
					"GameId",
					"CellIndex"
				}
			}, true)
		end

		if not cardsArgument1_p154.FlipCard then
			cardsArgument1_p154.Status = "Card solver unavailable in this executor"

			return
		end

		local getthreadidentity_ = getthreadidentity and getthreadidentity() or 8

		if setthreadidentity then
			setthreadidentity(2)
		end

		local ok, result = pcall(cardsArgument1_p154.FlipCard, ConcentrationGame, localValue1696_v1696)

		if setthreadidentity then
			setthreadidentity(getthreadidentity_)
		end

		if not ok then
			error(result)
		end

		cardsArgument1_p154.NextCard = os.clock() + (localValue1688_v1688 and 2.2 or 0.4)
	end
	halloween.GachaStep = function(gachaStepArgument1_p155)
		if os.clock() < gachaStepArgument1_p155.NextGacha then
			return
		end

		gachaStepArgument1_p155.NextGacha = os.clock() + 10

		local GachaClient = require(ReplicatedStorage4.Controllers.GachaClient)
		local Halloween26Gacha = GachaClient.CheckGachaAsync("Halloween26Gacha", "Blox Fruit Gacha")

		if type(Halloween26Gacha) ~= "table" then
			gachaStepArgument1_p155.GachaStatus = "Gacha unavailable"

			return
		end

		if (not Halloween26Gacha.Level or Halloween26Gacha.Level.RequirementMet ~= false) and not (Halloween26Gacha.PaidRandomItemsRestricted and Halloween26Gacha.PaidRandomItemsRestricted.Value) and (Halloween26Gacha.Keys and Halloween26Gacha.Keys.Silver and Halloween26Gacha.Keys.Silver.RequirementMet or Halloween26Gacha.Cooldown and Halloween26Gacha.Cooldown.RequirementMet and Halloween26Gacha.Price and Halloween26Gacha.Price.RequirementMet) then
			local Halloween26Gacha2 = GachaClient.PurchaseGachaAsync("Halloween26Gacha")
			local typeResult_v1705 = type(Halloween26Gacha2) == "table"

			if typeResult_v1705 then
				local tostring_ = tostring
				local Type = Halloween26Gacha2.Type or Halloween26Gacha2.Success

				typeResult_v1705 = tostring_(Type or Halloween26Gacha2.Message or "response received")
			end

			gachaStepArgument1_p155.GachaStatus = "Spooky Gacha: " .. (typeResult_v1705 or tostring(Halloween26Gacha2))
			gachaStepArgument1_p155.NextGacha = os.clock() + 15
		else
			gachaStepArgument1_p155.GachaStatus = Halloween26Gacha.ErrorMessage or "Waiting for key, 500 Candy Corn or cooldown"
		end

		gachaStepArgument1_p155.Status = gachaStepArgument1_p155.GachaStatus
	end

	if HalloweenEvent then
		table.insert(halloween.Connections, HalloweenEvent.OnClientEvent:Connect(function(anonymousFunctionArgument1_p156, anonymousFunctionArgument2_p157, anonymousFunctionArgument3_p158, anonymousFunctionArgument4_p159)
			if anonymousFunctionArgument1_p156 == "DapperJackCard" and (halloween.Enabled.Bosses or halloween.Enabled.Summon) then
				halloween.BossRewardAt = os.clock() + 2
			end

			if anonymousFunctionArgument1_p156 == "DoorOpened" and anonymousFunctionArgument3_p158 == LocalPlayer5 then
				local now = os.clock()

				halloween.Door = anonymousFunctionArgument2_p157
				halloween.OpenedAt = now
				halloween.DoorEventName = type(anonymousFunctionArgument4_p159) == "table" and anonymousFunctionArgument4_p159.Event or nil
			end

			if anonymousFunctionArgument1_p156 == "EventFinished" and halloween.Door == anonymousFunctionArgument2_p157 then
				halloween.Door = nil
				halloween.DoorEventName = nil
			end

			if halloween.Enabled.TrickOrTreat and anonymousFunctionArgument1_p156 == "PromptEventTeleport" then
				halloween:StopMovement()
				halloween.TravelUntil = os.clock() + 8
				HalloweenEvent:FireServer("AcceptEventTeleport")
			end
		end))
	end

	halloween.Step = function(stepArgument1_p160)
		local Enabled = stepArgument1_p160.Enabled
		local isEnabled_v1710 = false

		for _, v in pairs(Enabled) do
			if v then
				isEnabled_v1710 = true

				break
			end
		end

		if not isEnabled_v1710 then
			stepArgument1_p160:StopMovement()
			stepArgument1_p160.Status = "Idle"

			return
		end

		if not stepArgument1_p160:Root() then
			stepArgument1_p160:StopMovement()
			stepArgument1_p160.Status = "Waiting for respawn"

			return
		end

		if stepArgument1_p160.BossRewardAt and stepArgument1_p160.BossRewardAt <= os.clock() and (Enabled.Bosses or Enabled.Summon) then
			stepArgument1_p160.BossRewardAt = nil

			if HalloweenEvent then
				HalloweenEvent:FireServer("DapperJackCardClaim")
			end
		end

		if stepArgument1_p160.TravelUntil and os.clock() < stepArgument1_p160.TravelUntil then
			stepArgument1_p160:StopMovement()
			stepArgument1_p160.Status = "Waiting for event teleport"

			return
		end

		if Enabled.Gacha then
			stepArgument1_p160:GachaStep()
		end

		local handler_v1713 = stepArgument1_p160:Enemy(function(anonymousFunctionArgument1_p161)
			local objectName_v1714 = anonymousFunctionArgument1_p161.Name:lower()
			local Jack = Enabled.Jack or Enabled.Pumpkins and (anonymousFunctionArgument1_p161:GetPivot().Position - stepArgument1_p160:Root().Position).Magnitude < 120
			local pos = Enabled.Bosses and (objectName_v1714:find("hellfire") or objectName_v1714:find("hellrider") or objectName_v1714:find("dapper jack") or objectName_v1714:find("great pumpkin"))

			if not pos then
				pos = Jack

				if pos then
					pos = not (Enabled.TrickOrTreat and workspace:GetAttribute("HalloweenEventActive"))
				end

				pos = pos and (objectName_v1714:find("jack o") or objectName_v1714:find("pumpkin snowman"))
			end

			return pos or Enabled.TrickOrTreat and anonymousFunctionArgument1_p161:GetAttribute("LocalEnemy") == LocalPlayer5.Name
		end)

		if handler_v1713 then
			stepArgument1_p160:Fight(handler_v1713)

			return
		end

		if Enabled.Bosses then
			local handler_v1717 = stepArgument1_p160:Nearest(CollectionService:GetTagged("HellfireBossDoor"), function(anonymousFunctionArgument1_p162)
				return anonymousFunctionArgument1_p162:IsDescendantOf(workspace) and anonymousFunctionArgument1_p162:GetAttribute("BOSS_ACTIVE") == true
			end)
			local Part2 = handler_v1717 and handler_v1717:FindFirstChild("Part")

			if Part2 then
				stepArgument1_p160.Status = "Entering spawned Hellfire boss"
				stepArgument1_p160:Move(Part2.CFrame * CFrame.new(0, 0, 4), 2)

				return
			end
		end

		if Enabled.TrickOrTreat then
			if stepArgument1_p160.Door or Global.ALREADYINDOOR then
				stepArgument1_p160:DoorStep()

				return
			end
		end

		if Enabled.Summon and stepArgument1_p160:SummonStep() then
			return
		end

		if Enabled.DogHouse then
			if workspace:GetAttribute("DogHouseAdminAbuseActive") then
				local DogHouseAdminAbuseEnvironment = workspace:FindFirstChild("DogHouseAdminAbuseEnvironment")
				local localValue1720_v1720 = DogHouseAdminAbuseEnvironment and stepArgument1_p160:Position(DogHouseAdminAbuseEnvironment)
				local handler_v1721 = localValue1720_v1720 and stepArgument1_p160:Enemy(function(anonymousFunctionArgument1_p163)
					return (anonymousFunctionArgument1_p163:GetPivot().Position - localValue1720_v1720.Position).Magnitude < 1200
				end)

				if handler_v1721 then
					stepArgument1_p160:Fight(handler_v1721)

					return
				end

				if workspace:GetAttribute("DogHouseJoinable") then
					if (stepArgument1_p160.NextDogHouse or 0) <= os.clock() then
						local Doghouse = workspace.NPCs:FindFirstChild("Doghouse") or workspace.NPCs:FindFirstChild("Dog House")

						if Doghouse and not stepArgument1_p160:Move(stepArgument1_p160:Position(Doghouse), 8) then
							stepArgument1_p160.Status = "Moving to Dog House"

							return
						end

						stepArgument1_p160.NextDogHouse = os.clock() + 10
						Remotes_.CommF_:InvokeServer("DogHouse", "indra")
					end
				end

				stepArgument1_p160.Status = "Waiting for Dog House wave"

				return
			end
		end

		if Enabled.TrickOrTreat then
			if workspace:GetAttribute("HalloweenEventActive") then
				stepArgument1_p160:DoorStep()

				return
			end
		end

		if Enabled.Pumpkins then
			stepArgument1_p160:PumpkinStep()

			return
		end

		if Enabled.Candy then
			local objectValue_v1723 = World3 and (LocalPlayer5.Data.Level.Value >= 2600 or IsInSubmergedIsland())
			local localValue1724_v1724 = World3 and (objectValue_v1723 and {
				"Reef Bandit",
				"Coral Pirate",
				"Sea Chanter",
				"Ocean Prophet",
				"High Disciple",
				"Grand Devotee"
			} or {
				"Isle Outlaw",
				"Island Boy",
				"Sun-kissed Warrior",
				"Isle Champion"
			}) or World2 and {
				"Sea Soldier",
				"Water Fighter"
			} or {
				"Galley Pirate",
				"Galley Captain"
			}
			local handler_v1725 = stepArgument1_p160:Enemy(function(anonymousFunctionArgument1_p164)
				return table.find(localValue1724_v1724, anonymousFunctionArgument1_p164.Name) ~= nil
			end)

			if handler_v1725 then
				stepArgument1_p160:Fight(handler_v1725)

				return
			end

			local _WorldOrigin = workspace:FindFirstChild("_WorldOrigin")
			local EnemySpawns = _WorldOrigin and _WorldOrigin:FindFirstChild("EnemySpawns")
			local children_v1728 = EnemySpawns and stepArgument1_p160:Nearest(EnemySpawns:GetChildren(), function(anonymousFunctionArgument1_p165)
				for _, v in ipairs(localValue1724_v1724) do
					if anonymousFunctionArgument1_p165.Name:find(v, 1, true) then
						return true
					end
				end

				return false
			end)

			stepArgument1_p160.Status = "Moving to candy NPCs at the final island"

			if children_v1728 then
				stepArgument1_p160:Move(stepArgument1_p160:Position(children_v1728), 10)

				return
			end

			local Locations = _WorldOrigin and _WorldOrigin:FindFirstChild("Locations")
			local localValue1732_v1732 = Locations and Locations:FindFirstChild(World3 and (objectValue_v1723 and "Submerged Island" or "Tiki Outpost") or World2 and "Forgotten Island" or "Fountain City")

			if localValue1732_v1732 then
				stepArgument1_p160:Move(stepArgument1_p160:Position(localValue1732_v1732), 10)

				return
			end

			stepArgument1_p160.Status = "Waiting for final-island enemy spawns"
		elseif Enabled.TrickOrTreat then
			stepArgument1_p160:DoorStep()
		elseif Enabled.Bosses or Enabled.Jack then
			stepArgument1_p160.Status = "Waiting for Halloween enemies"
		elseif Enabled.DogHouse then
			stepArgument1_p160.Status = "Waiting for Dog House event"
		end

		stepArgument1_p160:StopMovement()
	end
	task.spawn(function()
		while halloween.Live and task.wait(0.25) do
			local ok, result = pcall(halloween.Step, halloween)

			if not ok then
				halloween.Errors += 1
				halloween.LastError = tostring(result)
				halloween:StopMovement()
				halloween.Status = "Halloween error: " .. halloween.LastError
				task.wait(2)
			end
		end
	end)
end

do
	local dataTable_t51 = {
		URL = "https://server.molascripts.cloud/api/v1/bloxfruits",
		ID = "one_for_all",
		SECRET = "sec_8719092dcf13e9860bb643dbe6dd5703"
	}

	local function localFunction1736_v1736(localFunction1736Argument1_p166)
		local dataTable_t52 = {
			1116352408,
			1899447441,
			3049323471,
			3921009573,
			961987163,
			1508970993,
			2453635748,
			2870763221,
			3624381080,
			310598401,
			607225278,
			1426881987,
			1925078388,
			2162078206,
			2614888103,
			3248222580,
			3835390401,
			4022224774,
			264347078,
			604807628,
			770255983,
			1249150122,
			1555081692,
			1996064986,
			2554220882,
			2821834349,
			2952996808,
			3210313671,
			3336571891,
			3584528711,
			113926993,
			338241895,
			666307205,
			773529912,
			1294757372,
			1396182291,
			1695183700,
			1986661051,
			2177026350,
			2456956037,
			2730485921,
			2820302411,
			3259730800,
			3345764771,
			3516065817,
			3600352804,
			4094571909,
			275423344,
			430227734,
			506948616,
			659060556,
			883997877,
			958139571,
			1322822218,
			1537002063,
			1747873779,
			1955562222,
			2024104815,
			2227730452,
			2361852424,
			2428436474,
			2756734187,
			3204031479,
			3329325298
		}
		local dataTable_t53 = {
			1779033703,
			3144134277,
			1013904242,
			2773480762,
			1359893119,
			2600822924,
			528734635,
			1541459225
		}
		local localValue1739_v1739 = #localFunction1736Argument1_p166
		local localValue1740_v1740 = localFunction1736Argument1_p166 .. "\128" .. string.rep("\0", (55 - localValue1739_v1739) % 64) .. string.pack(">I8", localValue1739_v1739 * 8)
		local createdTable_v1741 = table.create(64, 0)

		for i = 1, #localValue1740_v1740, 64 do
			for loopIndex2_i2 = 0, 15 do
				createdTable_v1741[loopIndex2_i2 + 1] = string.unpack(">I4", localValue1740_v1740, i + loopIndex2_i2 * 4)
			end

			for loopIndex2_i2 = 17, 64 do
				local localValue1745_v1745 = createdTable_v1741[loopIndex2_i2 - 15]
				local localValue1746_v1746 = createdTable_v1741[loopIndex2_i2 - 2]

				createdTable_v1741[loopIndex2_i2] = (createdTable_v1741[loopIndex2_i2 - 16] + bit32.bxor(bit32.rrotate(localValue1745_v1745, 7), bit32.rrotate(localValue1745_v1745, 18), bit32.rshift(localValue1745_v1745, 3)) + createdTable_v1741[loopIndex2_i2 - 7] + bit32.bxor(bit32.rrotate(localValue1746_v1746, 17), bit32.rrotate(localValue1746_v1746, 19), bit32.rshift(localValue1746_v1746, 10))) % 4294967296
			end

			local localValue1747_v1747 = dataTable_t53[1]
			local localValue1748_v1748 = dataTable_t53[2]
			local localValue1749_v1749 = dataTable_t53[3]
			local localValue1750_v1750 = dataTable_t53[4]
			local localValue1751_v1751 = dataTable_t53[5]
			local localValue1752_v1752 = dataTable_t53[6]
			local localValue1753_v1753 = dataTable_t53[7]
			local localValue1754_v1754 = dataTable_t53[8]

			for loopIndex2_i2 = 1, 64 do
				local localValue1756_v1756 = localValue1754_v1754 + bit32.bxor(bit32.rrotate(localValue1751_v1751, 6), bit32.rrotate(localValue1751_v1751, 11), bit32.rrotate(localValue1751_v1751, 25)) + bit32.bxor(bit32.band(localValue1751_v1751, localValue1752_v1752), bit32.band(bit32.bnot(localValue1751_v1751), localValue1753_v1753)) + dataTable_t52[loopIndex2_i2] + createdTable_v1741[loopIndex2_i2]
				local bxorResult_v1757 = bit32.bxor(bit32.rrotate(localValue1747_v1747, 2), bit32.rrotate(localValue1747_v1747, 13), bit32.rrotate(localValue1747_v1747, 22))
				local bxorResult_v1758 = bit32.bxor(bit32.band(localValue1747_v1747, localValue1748_v1748), bit32.band(localValue1747_v1747, localValue1749_v1749), bit32.band(localValue1748_v1748, localValue1749_v1749))

				localValue1754_v1754 = localValue1753_v1753
				localValue1753_v1753 = localValue1752_v1752
				localValue1752_v1752 = localValue1751_v1751
				localValue1751_v1751 = (localValue1750_v1750 + localValue1756_v1756) % 4294967296
				localValue1750_v1750 = localValue1749_v1749
				localValue1749_v1749 = localValue1748_v1748
				localValue1748_v1748 = localValue1747_v1747
				localValue1747_v1747 = (localValue1756_v1756 + bxorResult_v1757 + bxorResult_v1758) % 4294967296
			end

			local localValue1759_v1759 = (dataTable_t53[2] + localValue1748_v1748) % 4294967296
			local localValue1760_v1760 = (dataTable_t53[3] + localValue1749_v1749) % 4294967296
			local localValue1761_v1761 = (dataTable_t53[4] + localValue1750_v1750) % 4294967296

			dataTable_t53[1] = (dataTable_t53[1] + localValue1747_v1747) % 4294967296
			dataTable_t53[2] = localValue1759_v1759
			dataTable_t53[3] = localValue1760_v1760
			dataTable_t53[4] = localValue1761_v1761

			local localValue1762_v1762 = (dataTable_t53[6] + localValue1752_v1752) % 4294967296
			local localValue1763_v1763 = (dataTable_t53[7] + localValue1753_v1753) % 4294967296
			local localValue1764_v1764 = (dataTable_t53[8] + localValue1754_v1754) % 4294967296

			dataTable_t53[5] = (dataTable_t53[5] + localValue1751_v1751) % 4294967296
			dataTable_t53[6] = localValue1762_v1762
			dataTable_t53[7] = localValue1763_v1763
			dataTable_t53[8] = localValue1764_v1764
		end

		return string.format(string.rep("%08x", 8), table.unpack(dataTable_t53))
	end

	local ok, result = pcall(function()
		return loadstring(game:HttpGet("https://raw.githubusercontent.com/Code4Zaaa/arvyn/refs/heads/main/Utility/ServerReporter.luau"))()
	end)

	if ok and type(result) == "table" then
		if Core.ServerReporter then
			pcall(Core.ServerReporter.Stop, Core.ServerReporter)
		end

		local ReplicatedStorage4 = game:GetService("ReplicatedStorage")
		local Locations = workspace:WaitForChild("_WorldOrigin"):WaitForChild("Locations")

		local function localFunction1769_v1769(localFunction1769Argument1_p167)
			for _, v in ipairs({
				workspace.Enemies,
				ReplicatedStorage4
			}) do
				for _, child in ipairs(v:GetChildren()) do
					if child:IsA("Model") and string.find(child.Name, localFunction1769Argument1_p167, 1, true) then
						local Humanoid = child:FindFirstChildOfClass("Humanoid")

						if Humanoid and Humanoid.Health > 0 then
							return true
						end
					end
				end
			end

			return false
		end

		local emptyTable_t54 = {}

		local function localFunction1776_v1776(localFunction1776Argument1_p168)
			for _, descendant in ipairs(localFunction1776Argument1_p168:GetDescendants()) do
				if descendant:IsA("MeshPart") or descendant:IsA("SpecialMesh") then
					local TextureID = descendant:IsA("MeshPart") and descendant.TextureID or descendant.TextureId
					local meshId_v1780 = TextureID ~= "" and emptyTable_t54[TextureID] or descendant.MeshId ~= "" and emptyTable_t54[descendant.MeshId]

					if meshId_v1780 then
						return meshId_v1780
					end

					meshId_v1780 = emptyTable_t54[descendant.MeshId:match("%d+") or ""]

					if meshId_v1780 then
						return meshId_v1780
					end
				end
			end

			return "Unknown Fruit"
		end

		local dataTable_t55 = {
			{
				"The Gorilla King",
				"Bobby",
				"The Saw",
				"Yeti",
				"Mob Leader",
				"Vice Admiral",
				"Saber Expert",
				"Warden",
				"Chief Warden",
				"Swan",
				"Magma Admiral",
				"Fishman Lord",
				"Wysper",
				"Thunder God",
				"Cyborg",
				"Ice Admiral",
				"Greybeard"
			},
			{
				"Diamond",
				"Jeremy",
				"Orbitus",
				"Don Swan",
				"Smoke Admiral",
				"Awakened Ice Admiral",
				"Tide Keeper",
				"Darkbeard",
				"Cursed Captain",
				"Order"
			},
			{
				"Stone",
				"Hydra Leader",
				"Kilo Admiral",
				"Captain Elephant",
				"Beautiful Pirate",
				"Cake Queen",
				"Dough King",
				"Longma",
				"Soul Reaper",
				"rip_indra True Form",
				"Tyrant of the Skies",
				"Cake Prince"
			}
		}
		local World1_ = World1 and dataTable_t55[1] or World2 and dataTable_t55[2] or World3 and dataTable_t55[3] or {}
		local dataTable_t56 = {
			["rip_indra True Form"] = "Rip Indra"
		}

		local function localFunction1784_v1784()
			local attribute2 = game:GetService("Lighting"):GetAttribute("MoonPhase")

			return type(attribute2) == "number" and attribute2 or 0
		end
		local function localFunction1786_v1786(localFunction1786Argument1_p169)
			return #localFunction1786Argument1_p169 > 0 and localFunction1786Argument1_p169 or false
		end

		local localValue1787_u1787

		local function localFunction1788_v1788()
			if not World2 then
				return false
			end

			if workspace.Enemies:FindFirstChild("Core") then
				return "Active"
			end

			local CORERespawnMarker = workspace._WorldOrigin:FindFirstChild("CORE Respawn Marker")
			local RespawnTimer = CORERespawnMarker and CORERespawnMarker:FindFirstChild("RespawnTimer")
			local Timer = RespawnTimer and RespawnTimer:FindFirstChild("Frame") and RespawnTimer.Frame:FindFirstChild("Timer")
			local match = Timer and Timer:IsA("TextLabel") and Timer.Text:gsub("<[^>]+>", ""):match("%[([%d:]+)%]")

			if match then
				local localValue19_n19 = 0

				for _, part in ipairs(string.split(match, ":")) do
					localValue19_n19 = localValue19_n19 * 60 + (tonumber(part) or 0)
				end

				localValue1787_u1787 = workspace.DistributedGameTime + localValue19_n19
			end

			if not localValue1787_u1787 then
				return false
			end

			while localValue1787_u1787 - workspace.DistributedGameTime < -300 do
				localValue1787_u1787 += 5400
			end

			local workspaceReference_v1796 = localValue1787_u1787 - workspace.DistributedGameTime

			return workspaceReference_v1796 > 0 and workspaceReference_v1796 <= 180 and "Starts in " .. math.ceil(workspaceReference_v1796 / 60) .. "m"
		end

		local vector3 = Vector3.new(-5542, 314, -2971)
		local now

		local function localFunction1799_v1799()
			for _, child in ipairs(workspace.Enemies:GetChildren()) do
				local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart")
				local Humanoid = child:FindFirstChildOfClass("Humanoid")
				local objectName_v1804 = child.Name:lower()

				if HumanoidRootPart and Humanoid and Humanoid.Health > 0 and (HumanoidRootPart.Position - vector3).Magnitude <= 1200 and not objectName_v1804:find("indra") and not objectName_v1804:find("boss") and child.Name ~= "Blank Buddy" then
					return true
				end
			end

			return false
		end
		local function localFunction1805_v1805()
			if not World3 then
				return false
			end

			if localFunction1799_v1799() then
				now = nil

				return "Active"
			end

			return now ~= nil and os.clock() - now < 90 and "Incoming"
		end

		local CollectionService = game:GetService("CollectionService")
		local emptyTable_t57 = {}

		pcall(function()
			for _, child in ipairs(ReplicatedStorage4.Assets.Models.Berries:GetChildren()) do
				table.insert(emptyTable_t57, child.Name)
			end

			table.sort(emptyTable_t57)
		end)

		local function localFunction1810_v1810()
			local emptyTable_t58 = {}

			for _, v in ipairs(CollectionService:GetTagged("BerryBush")) do
				local Parent = v.Parent

				if Parent then
					for k in pairs(Parent:GetAttributes()) do
						local attribute2 = k:sub(1, 12) == "_BerryCFrame" and v:GetAttribute(k)

						if type(attribute2) == "string" and attribute2 ~= "" and not table.find(emptyTable_t58, attribute2) then
							table.insert(emptyTable_t58, attribute2)
						end
					end
				end
			end

			return localFunction1786_v1786(emptyTable_t58)
		end

		local newResult_v1817 = result.new({
			Url = dataTable_t51.URL,
			Id = dataTable_t51.ID,
			Sign = function(signArgument1_p170, signArgument2_p171)
				return localFunction1736_v1736(signArgument1_p170 .. signArgument2_p171 .. dataTable_t51.SECRET)
			end,
			Region = function()
				return Core.ServerRegion
			end,
			Teleport = function(teleportArgument1_p172)
				ReplicatedStorage4.__ServerBrowser:InvokeServer("teleport", teleportArgument1_p172.job_id)
			end,
			OnNotify = function(onNotifyArgument1_p173, onNotifyArgument2_p174)
				pcall(function()
					game:GetService("StarterGui"):SetCore("SendNotification", {
						Title = onNotifyArgument1_p173,
						Text = onNotifyArgument2_p174,
						Duration = 5
					})
				end)
			end
		})

		newResult_v1817:AddEvents({
			{
				Key = "fullmoon",
				Name = "Full Moon",
				MaxAge = 5,
				Check = function()
					return localFunction1784_v1784() == 5
				end
			},
			{
				Key = "nearfullmoon",
				Name = "Near Full Moon",
				MaxAge = 5,
				Check = function()
					return localFunction1784_v1784() == 4
				end
			},
			{
				Key = "mirage",
				Name = "Mirage Island",
				MaxAge = 10,
				Check = function()
					return Locations:FindFirstChild("Mirage Island") ~= nil
				end
			},
			{
				Key = "kitsune",
				Name = "Kitsune Island",
				MaxAge = 10,
				Check = function()
					return workspace.Map:FindFirstChild("KitsuneIsland") ~= nil or Locations:FindFirstChild("Kitsune Island") ~= nil
				end
			},
			{
				Key = "prehistoric",
				Name = "Prehistoric Island",
				MaxAge = 10,
				Check = function()
					return Locations:FindFirstChild("Prehistoric Island") ~= nil
				end
			},
			{
				Key = "frozen",
				Name = "Frozen Dimension",
				MaxAge = 10,
				Check = function()
					return Locations:FindFirstChild("Frozen Dimension") ~= nil
				end
			},
			{
				Key = "elites",
				Name = "Elite Hunter",
				MaxAge = 10,
				Check = function()
					if not World3 then
						return false
					end

					for _, v in ipairs({
						"Urban",
						"Deandre",
						"Diablo"
					}) do
						if localFunction1769_v1769(v) then
							return v
						end
					end

					return false
				end
			},
			{
				Key = "factory",
				Name = "Factory Raid",
				MaxAge = 5,
				Check = localFunction1788_v1788
			},
			{
				Key = "castleraid",
				Name = "Castle Raid",
				MaxAge = 5,
				Check = localFunction1805_v1805
			},
			{
				Key = "legendarysword",
				Name = "Legendary Sword",
				MaxAge = 10,
				Items = {
					"Shizu",
					"Oroshi",
					"Saishi"
				},
				Check = function()
					if not World2 then
						return false
					end

					local response = ReplicatedStorage4.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")

					return type(response) == "string" and response ~= "" and response or false
				end
			},
			{
				Key = "hakicolor",
				Name = "Haki Color",
				MaxAge = 10,
				Check = function()
					local response = ReplicatedStorage4.Remotes.CommF_:InvokeServer("ColorsDealer", "1")

					if type(response) == "string" and #response >= 3 and #response <= 30 and response:match("^[%w' %-]+$") then
						return response
					end

					return false
				end
			},
			{
				Key = "berry",
				Name = "Berry",
				MaxAge = 10,
				Items = emptyTable_t57,
				Check = localFunction1810_v1810
			},
			{
				Key = "fourhours",
				Name = "4 Hours Server",
				MaxAge = 10,
				Check = function()
					return workspace.DistributedGameTime >= 14400
				end
			},
			{
				Key = "fruits",
				Name = "Spawned Fruit",
				MaxAge = 10,
				Check = function()
					local emptyTable_t59 = {}

					for _, child in ipairs(workspace:GetChildren()) do
						if child:IsA("Model") then
							if child.Name:match("^Fruit%s*$") then
								local v1776Result_v1825 = localFunction1776_v1776(child)

								if not table.find(emptyTable_t59, v1776Result_v1825) then
									table.insert(emptyTable_t59, v1776Result_v1825)
								end
							end
						end
					end

					return localFunction1786_v1786(emptyTable_t59)
				end
			},
			{
				Key = "boss",
				Name = "Boss",
				MaxAge = 10,
				Check = function()
					local emptyTable_t60 = {}

					for _, v in ipairs(World1_) do
						if localFunction1769_v1769(v) then
							table.insert(emptyTable_t60, dataTable_t56[v] or v)
						end
					end

					return localFunction1786_v1786(emptyTable_t60)
				end
			}
		})

		local emptyTable_t61 = {}
		local dataTable_t62 = {
			{
				"trouble has broken out at the tavern",
				"Tavern Brawl"
			},
			{
				"curious smell is brewing from the chef",
				"Chef's Kiss"
			},
			{
				"jungle is suddenly overflowing with bananas",
				"Banana Tree"
			},
			{
				"begins to snow heavily over frozen village",
				"Snowman"
			},
			{
				"a dark energy awakens",
				"Frozen Defense"
			},
			{
				"pirate sails on the horizon",
				"Battle Plans"
			},
			{
				"military weaponry has been unlocked",
				"Fortress Under Fire"
			},
			{
				"roar of excitement echoes from the colosseum",
				"Crowd Favorite"
			},
			{
				"secret cloud has appeared over the skylands",
				"The Clown's Jewels"
			},
			{
				"enemies have invaded the skylands castle",
				"Unexpected Guest"
			},
			{
				"storm brews in the upper skylands",
				"The Tyrant Awakens"
			},
			{
				"bell shimmers in upper skylands",
				"Echoes Through the Clouds"
			},
			{
				"a cell creaks open",
				"Lever Jailbreak"
			},
			{
				"loud drilling is shaking the magma village",
				"Magma Ore Extraction"
			},
			{
				"a rumbling echoes out to the sea",
				"One Last Eruption"
			},
			{
				"the water is stirring",
				"Pearl of the Deep"
			},
			{
				"junkyard has been magnetized",
				"Fountain Wire Repair"
			}
		}

		local function localFunction1831_v1831(localFunction1831Argument1_p175)
			local tostringResult_v1832 = tostring(localFunction1831Argument1_p175 or ""):gsub("<[^>]->", ""):lower()

			if World3 then
				if tostringResult_v1832:find("pirates have been spotted", 1, true) then
					if os.clock() - (now or -60) > 60 then
						now = os.clock()
						task.spawn(pcall, newResult_v1817.Step, newResult_v1817)
					end
				end

				return
			end

			for _, v in ipairs(dataTable_t62) do
				if tostringResult_v1832:find(v[1], 1, true) then
					emptyTable_t61[v[2]] = os.clock()

					return
				end
			end
		end

		if World1 or World3 then
			task.spawn(function()
				local TextChannels = game:GetService("TextChatService"):WaitForChild("TextChannels", 30)
				local RBXGeneral = TextChannels and TextChannels:WaitForChild("RBXGeneral", 30)

				if RBXGeneral then
					RBXGeneral.MessageReceived:Connect(function(anonymousFunctionArgument1_p176)
						if anonymousFunctionArgument1_p176.TextSource == nil then
							localFunction1831_v1831(anonymousFunctionArgument1_p176.Text)
						end
					end)
				end
			end)
			task.spawn(function()
				local PlayerGui = LocalPlayer4:WaitForChild("PlayerGui", 30)
				local Notifications = PlayerGui and PlayerGui:WaitForChild("Notifications", 30)
				local NotificationStack = Notifications and Notifications:WaitForChild("NotificationStack", 30)

				if NotificationStack then
					NotificationStack.DescendantAdded:Connect(function(descendant)
						if descendant:IsA("TextLabel") then
							task.defer(function()
								localFunction1831_v1831(descendant.Text)
							end)
						end
					end)
				end
			end)
		end

		local emptyTable_t63 = {}

		for _, v in ipairs(dataTable_t62) do
			table.insert(emptyTable_t63, v[2])
		end

		newResult_v1817:AddEvent({
			Key = "secret",
			Name = "Secret Quest",
			MaxAge = 10,
			Items = emptyTable_t63,
			Witness = true,
			Check = function()
				if not World1 then
					return false
				end

				local emptyTable_t64 = {}

				for k, v in pairs(emptyTable_t61) do
					if os.clock() - v < 600 then
						table.insert(emptyTable_t64, k)
					end
				end

				return localFunction1786_v1786(emptyTable_t64)
			end
		})

		local dataTable_t65 = {
			{
				"underwater",
				"Pearl of the Deep"
			},
			{
				"jungle",
				"Banana Tree"
			},
			{
				"marine fortress",
				"Fortress Under Fire"
			},
			{
				"prison",
				"Lever Jailbreak"
			},
			{
				"magma",
				"One Last Eruption"
			},
			{
				"fountain",
				"Fountain Wire Repair"
			},
			{
				"frozen",
				"Frozen Defense"
			},
			{
				"pirate",
				"Chef's Kiss"
			},
			{
				"upper",
				"The Tyrant Awakens",
				"wysper"
			},
			{
				"upper",
				"Echoes Through the Clouds",
				"thunder god"
			}
		}
		local dataTable_t66 = {
			Island = nil,
			Boss = nil,
			AskedAt = -60,
			Busy = nil,
			ArmedIsland = nil,
			ArmedBoss = nil,
			ArmsAt = -1e9
		}

		local function localFunction1848_v1848()
			if os.clock() - dataTable_t66.AskedAt < 15 then
				return
			end

			if dataTable_t66.Busy then
				if os.clock() - dataTable_t66.Busy < 10 then
					return
				end
			end

			local now2 = os.clock()

			dataTable_t66.Busy = now2
			task.spawn(function()
				local ok2, result2 = pcall(function()
					return require(ReplicatedStorage4.Modules.Net):RemoteFunction("RequestNextRaidHint"):InvokeServer()
				end)

				if dataTable_t66.Busy ~= now2 then
					return
				end

				local now3 = os.clock()

				dataTable_t66.Busy = nil
				dataTable_t66.AskedAt = now3
				dataTable_t66.Island = ok2 and type(result2) == "table" and result2.Island ~= nil and tostring(result2.Island) or nil
				dataTable_t66.Boss = dataTable_t66.Island and result2.Boss ~= nil and tostring(result2.Boss) or nil

				if dataTable_t66.Island and result2.State == "Dormant" then
					local Island = dataTable_t66.Island
					local Boss = dataTable_t66.Boss
					local now4 = os.clock()
					local tonumberResult_v1856 = tonumber(result2.Seconds) or 0

					dataTable_t66.ArmedIsland = Island
					dataTable_t66.ArmedBoss = Boss
					dataTable_t66.ArmsAt = now4 + tonumberResult_v1856
				end
			end)
		end

		local emptyTable_t67 = {}

		for _, v in ipairs(dataTable_t65) do
			table.insert(emptyTable_t67, v[2])
		end

		table.sort(emptyTable_t67)
		newResult_v1817:AddEvent({
			Key = "awakening",
			Name = "Next Awakening",
			MaxAge = 10,
			Items = emptyTable_t67,
			Check = function()
				if not World1 then
					return false
				end

				localFunction1848_v1848()

				local Island = dataTable_t66.Island
				local Boss = dataTable_t66.Boss

				if not Island and dataTable_t66.ArmedIsland and os.clock() - dataTable_t66.ArmsAt < 600 then
					Island = dataTable_t66.ArmedIsland
					Boss = dataTable_t66.ArmedBoss
				end

				if not Island then
					return false
				end

				local lowerResult_v1862 = Island:lower()
				local localValue1863_v1863 = (Boss or ""):lower()
				local emptyTable_t68 = {}

				for _, v in ipairs(dataTable_t65) do
					if lowerResult_v1862:find(v[1], 1, true) and (not v[3] or localValue1863_v1863 == "" or localValue1863_v1863:find(v[3], 1, true)) then
						table.insert(emptyTable_t68, v[2])
					end
				end

				return localFunction1786_v1786(emptyTable_t68)
			end
		})
		task.spawn(function()
			local get, requestResult_v1868 = newResult_v1817:Request("GET", "/dictionary/fruits")

			if get and type(requestResult_v1868) == "table" then
				for _, v in ipairs(requestResult_v1868) do
					if type(v) == "table" and type(v.mesh_id) == "string" and type(v.name) == "string" then
						emptyTable_t54[v.mesh_id] = v.name

						local match = v.mesh_id:match("%d+")

						if match then
							emptyTable_t54[match] = v.name
						end
					end
				end
			end
		end)
		task.delay(8, function()
			local __ServerBrowser = ReplicatedStorage4:FindFirstChild("__ServerBrowser")

			if not __ServerBrowser or Core.ServerRegion then
				return
			end

			for i = 1, 100 do
				if Core.ServerReporter ~= newResult_v1817 or Core.ServerRegion then
					break
				end

				local ok2, result2 = pcall(__ServerBrowser.InvokeServer, __ServerBrowser, i)
				local jobId_v1876 = ok2 and type(result2) == "table" and result2[game.JobId]

				if type(jobId_v1876) ~= "table" or type(jobId_v1876.Region) ~= "string" or jobId_v1876.Region == "" then
					if i % 5 == 0 then
						task.wait(0.2)
					end

					continue
				end

				Core.ServerRegion = jobId_v1876.Region

				if getgenv().ShareServerEvents ~= false then
					task.spawn(pcall, newResult_v1817.Step, newResult_v1817)
				end

				break
			end
		end)
		newResult_v1817.Thread = task.spawn(function()
			task.wait(math.random() * 5)

			while Core.ServerReporter == newResult_v1817 do
				newResult_v1817:SetEnabled(getgenv().ShareServerEvents ~= false)
				pcall(newResult_v1817.Step, newResult_v1817)
				task.wait(15)
			end
		end)
		Core.ServerReporter = newResult_v1817
		Core.ServerEvents = newResult_v1817.Events
		Core.ListEventServers = function(listEventServersArgument1_p177)
			return newResult_v1817:ListServers(listEventServersArgument1_p177 or 10)
		end
		Core.JoinEventServer = function(joinEventServerArgument1_p178, joinEventServerArgument2_p179, joinEventServerArgument3_p180)
			newResult_v1817:JoinEvent(joinEventServerArgument1_p178, joinEventServerArgument2_p179, joinEventServerArgument3_p180)
		end
		Core.JoinServerList = function(joinServerListArgument1_p181, joinServerListArgument2_p182)
			newResult_v1817:JoinServerList(joinServerListArgument1_p181, joinServerListArgument2_p182)
		end
	else
		warn("[Core] Server Finder unavailable: " .. tostring(result))
	end
end
