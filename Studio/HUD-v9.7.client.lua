-- LocalScript: StarterPlayerScripts, for your own Roblox Studio experience.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "StudioHUD97"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local panel = Instance.new("Frame", gui)
panel.Size = UDim2.fromOffset(320, 300)
panel.Position = UDim2.fromOffset(24, 80)
panel.BackgroundColor3 = Color3.fromRGB(24, 29, 42)
Instance.new("UICorner", panel)
local layout = Instance.new("UIListLayout", panel)
layout.Padding = UDim.new(0, 6)
local function row(label, button)
 local item = Instance.new(button and "TextButton" or "TextLabel", panel)
 item.Size = UDim2.new(1, 0, 0, 38)
 item.BackgroundColor3 = Color3.fromRGB(42, 52, 72)
 item.TextColor3 = Color3.new(1,1,1)
 item.Text = label
 item.TextSize = 16
 Instance.new("UICorner", item)
 return item
end
row("STUDIO | v9.7", false)
local status = row("Pronto", false)
local equip = row("Selecionar equipamento", true)
local selected
equip.Activated:Connect(function()
 local tools = {}
 for _, parent in ipairs({player:WaitForChild("Backpack"), player.Character or player.Backpack}) do
  for _, obj in ipairs(parent:GetChildren()) do
   if obj:IsA("Tool") then table.insert(tools,obj) end
  end
 end
 table.sort(tools,function(a,b) return a.Name < b.Name end)
 if #tools == 0 then status.Text = "Sem equipamentos"; return end
 local index = table.find(tools,selected) or 0
 selected = tools[index % #tools + 1]
 equip.Text = selected.Name
end)
row("Equipar",true).Activated:Connect(function()
 local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
 if humanoid and selected and selected.Parent == player.Backpack then humanoid:EquipTool(selected) end
end)
row("Testar caminhada",true).Activated:Connect(function()
 local target = workspace:FindFirstChild("TestDestination")
 local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
 if not target or not target:IsA("BasePart") or not humanoid then status.Text = "Crie a peça TestDestination"; return end
 status.Text = "Caminhando..."
 humanoid:MoveTo(target.Position)
 local reached = humanoid.MoveToFinished:Wait()
 status.Text = reached and "Destino alcançado" or "Destino não alcançado"
end)
row("Fechar HUD",true).Activated:Connect(function() gui:Destroy() end)
