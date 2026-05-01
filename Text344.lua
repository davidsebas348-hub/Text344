--// SERVICIOS
local Players = game:GetService("Players")
local player = Players.LocalPlayer

--// TOOL
local tool = Instance.new("Tool")
tool.Name = " Trap"
tool.RequiresHandle = true

local IMAGE = "rbxassetid://127536155687164"
tool.TextureId = IMAGE


--// HANDLE
local handle = Instance.new("Part")
handle.Name = "Handle"
handle.Size = Vector3.new(4,1,2)
handle.Transparency = 1
handle.CanCollide = false
handle.Parent = tool

--// OPEN
local open = Instance.new("MeshPart")
open.Name = "Open"

open.MeshId = "rbxassetid://4680440864"

-- 🔥 TAMAÑO PEQUEÑO (YA NO GIGANTE)
open.Size = Vector3.new(0.06, 0.06, 0.06)

open.Material = Enum.Material.Metal
open.CanCollide = false
open.Parent = handle

-- POSICIÓN
open.CFrame = handle.CFrame * CFrame.new(0,0,-0.6)

-- WELD
local weld = Instance.new("WeldConstraint")
weld.Part0 = handle
weld.Part1 = open
weld.Parent = open

-- DAR TOOL
tool.Parent = player:WaitForChild("Backpack")


