--[[ BANANA STYLE HUB v9.6 | BLOX FRUITS | F1 abre/fecha ]]
if not game:IsLoaded() then game.Loaded:Wait() end
local P, RS, WS, HS = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("Workspace"), game:GetService("HttpService")
local plr = P.LocalPlayer
local VIM = game:GetService("VirtualUser")
local VIManager = game:GetService("VirtualInputManager")
local GUI_NAME = "BananaStyleHub"
local CFG = "BananaStyle.json"

if plr.PlayerGui:FindFirstChild(GUI_NAME) then plr.PlayerGui[GUI_NAME]:Destroy() end

local AMARELO = Color3.fromRGB(255,225,53)
local AMARELO_ESC = Color3.fromRGB(229,198,83)
local FUNDO = Color3.fromRGB(17,19,25)
local FUNDO2 = Color3.fromRGB(26,29,38)
local BTN = Color3.fromRGB(39,43,54)
local ON = Color3.fromRGB(78,66,23)
local TEXTO = Color3.fromRGB(241,243,250)

local S = {chest=false, fruit=false, fast=false, esp=false, quest=false, boss=false, raid=false, mastery=false, aura=false, haki=false, bounty=false, drop=false, beast=false, espPlayer=false, notifier=false, fish=false, race=false}
local chip, filtro, emRaid = "Flame", "", false
local travarTp, pausarColeta = true, true
local botoes = {}

local CommF = RS:FindFirstChild("Remotes") and RS.Remotes:FindFirstChild("CommF_")

local function hrp() local c = plr.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function vivo() local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid"); return h and h.Health > 0 end
local function tp(pos) local r = hrp(); if not r or not vivo() then return end; r.CFrame = CFrame.new(pos + Vector3.new(0,3,0)) end
local function maisPerto(lista)
    local r = hrp(); if not r then return end
    table.sort(lista, function(a,b) return ((type(a) == "table" and a.root or a).Position - r.Position).Magnitude < ((type(b) == "table" and b.root or b).Position - r.Position).Magnitude end)
end
local function tecla(k)
    pcall(function()
        VIManager:SendKeyEvent(true, k, false, game); task.wait(0.04)
        VIManager:SendKeyEvent(false, k, false, game)
    end)
end
local function golpear()
    local t = plr.Character and plr.Character:FindFirstChildOfClass("Tool")
    if t and not t.Name:lower():find("fruit",1,true) and not t.Name:lower():find("fruta",1,true) then pcall(function() t:Activate() end) end
end

local function naRaid() return emRaid or S.raid end
local function tpBloqueado() return travarTp and naRaid() end
local function coletaPausada() return pausarColeta and emRaid end

plr.Idled:Connect(function() VIM:CaptureController(); VIM:ClickButton2(Vector2.new()) end)
plr.CharacterAdded:Connect(function() emRaid = false; task.wait(2) end)

local function baus()
    local t = {}
    for _, v in ipairs(WS:GetDescendants()) do
        if v.Name:lower():sub(1,5) == "chest" and not v.Name:lower():find("farm") then
            local r = v:IsA("Model") and (v.PrimaryPart or v:FindFirstChildWhichIsA("BasePart")) or (v:IsA("BasePart") and v)
            if r and r.Position.Magnitude > 0 then t[#t+1] = r end
        end
    end
    return t
end

local function drops()
    local t = {}
    for _, v in ipairs(WS:GetDescendants()) do
        if v:IsA("Tool") and v:FindFirstChildWhichIsA("BasePart") then t[#t+1] = v:FindFirstChildWhichIsA("BasePart") end
    end
    return t
end

local FRUTAS = {"Rocket","Spin","Chop","Spring","Bomb","Smoke","Spike","Flame","Falcon","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Ghost","Magma","Quake","Buddha","Love","Spider","Sound","Phoenix","Portal","Rumble","Pain","Blizzard","Gravity","Mammoth","T-Rex","Dough","Shadow","Venom","Control","Spirit","Dragon","Leopard","Kitsune","Yeti","Gas"}
local setF = {}; for _, n in ipairs(FRUTAS) do setF[n] = true end
local function frutas()
    local t = {}
    for _, v in ipairs(WS:GetDescendants()) do
        if setF[v.Name] and (v:IsA("BasePart") or v:IsA("Model")) then
            local r = v:IsA("Model") and v.PrimaryPart or v
            if r and r.Position.Magnitude > 0 then t[#t+1] = r end
        end
    end
    return t
end

local function inimigos(filtroNome)
    local t = {}
    local pasta = WS:FindFirstChild("Enemies")
    if not pasta then return t end
    for _, v in ipairs(pasta:GetChildren()) do
        local hum = v:FindFirstChildOfClass("Humanoid")
        local root = v:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.Health > 0 and not P:GetPlayerFromCharacter(v) then
            if not filtroNome or v.Name:lower():find(filtroNome) then t[#t+1] = {root = root, hum = hum, nome = v.Name} end
        end
    end
    return t
end

local function bosses()
    local t = {}
    for _, v in ipairs(inimigos()) do
        if (v.hum.MaxHealth >= 1000 or v.nome:lower():find("boss")) then
            if filtro == "" or v.nome:lower():find(filtro:lower(),1,true) then t[#t+1] = v end
        end
    end
    return t
end

local function lobbyRaid()
    for _, v in ipairs(WS:GetDescendants()) do
        if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
            local n = v.Name:lower()
            if n == "raider" or n == "raids" or n:find("raidsnpc") then return v.HumanoidRootPart.Position end
        end
    end
end

local function npcQuest()
    local r = hrp(); if not r then return end
    local melhor, d = nil, 1e9
    for _, npc in ipairs(WS:GetChildren()) do
        if npc:IsA("Model") and npc:FindFirstChild("HumanoidRootPart") and npc:FindFirstChild("Level") then
            local dd = (npc.HumanoidRootPart.Position - r.Position).Magnitude
            if dd < d then melhor, d = npc.HumanoidRootPart.Position, dd end
        end
    end
    return melhor
end

local function tpIlha(modelo)
    if tpBloqueado() then avisar("TP TRAVADO: RAID ATIVA"); return end
    local ok, cf, tam = pcall(function() return modelo:GetBoundingBox() end)
    if ok and cf then tp(cf.Position + Vector3.new(0, tam.Y / 2 + 10, 0)) end
end

local function tpNome(txt)
    if tpBloqueado() then avisar("TP TRAVADO: RAID ATIVA"); return false end
    local mapa = WS:FindFirstChild("Map")
    if mapa then
        for _, m in ipairs(mapa:GetChildren()) do
            if m:IsA("Model") and m.Name:lower():find(txt:lower()) then tpIlha(m); return true end
        end
    end
    for _, v in ipairs(WS:GetChildren()) do
        if v:IsA("Model") and v.Name:lower():find(txt:lower()) and v:FindFirstChildWhichIsA("BasePart") then
            tpIlha(v); return true
        end
    end
    return false
end

local function irSpawn()
    if tpBloqueado() then avisar("TP TRAVADO: RAID ATIVA"); return end
    local sp = plr.RespawnLocation or WS:FindFirstChild("SpawnLocation")
    if sp and sp:IsA("BasePart") then tp(sp.Position) end
end

-- coleta
task.spawn(function() while task.wait(0.4) do
    if S.chest and vivo() and not coletaPausada() then
        local l = baus(); maisPerto(l)
        for _, c in ipairs(l) do if not S.chest then break end tp(c.Position); task.wait(0.3) end
    end
end end)

task.spawn(function() while task.wait(0.4) do
    if S.drop and vivo() and not coletaPausada() then
        local l = drops(); maisPerto(l)
        for _, d in ipairs(l) do if not S.drop then break end tp(d.Position); task.wait(0.3) end
    end
end end)

task.spawn(function() while task.wait(0.3) do
    if S.fruit and vivo() and not coletaPausada() then
        local l = frutas(); maisPerto(l)
        for _, f in ipairs(l) do if not S.fruit then break end tp(f.Position); task.wait(0.3) end
    end
end end)

task.spawn(function() while task.wait(0.05) do
    if S.fast and not (S.aura or S.quest) and vivo() then golpear() end
end end)

task.spawn(function() while task.wait(1) do
    if S.esp then
        for _, obj in ipairs(baus()) do
            local p = obj.Parent
            if p and not p:FindFirstChild("EspBan") then
                local h = Instance.new("Highlight", p)
                h.Name = "EspBan"; h.FillColor = AMARELO; h.OutlineColor = Color3.new(1,1,1)
            end
        end
        for _, obj in ipairs(frutas()) do
            local p = obj.Parent
            if p and not p:FindFirstChild("EspBan") then
                local h = Instance.new("Highlight", p)
                h.Name = "EspBan"; h.FillColor = Color3.fromRGB(0,255,120); h.OutlineColor = Color3.new(1,1,1)
            end
        end
    end
end end)

task.spawn(function() while task.wait(0.5) do
    if S.espPlayer then
        for _, v in ipairs(P:GetPlayers()) do
            if v ~= plr and v.Character and not v.Character:FindFirstChild("EspBanP") then
                local h = Instance.new("Highlight", v.Character)
                h.Name = "EspBanP"; h.FillColor = Color3.fromRGB(255,80,80); h.OutlineColor = Color3.new(1,1,1)
            end
        end
    end
end end)

local vistos = {}
task.spawn(function() while task.wait(2) do
    if S.notifier then
        for _, f in ipairs(frutas()) do
            local nome = f.Parent and f.Parent.Name or f.Name
            local chave = nome .. tostring(math.floor(f.Position.X))
            if not vistos[chave] then
                vistos[chave] = true
                pcall(function()
                    game:GetService("StarterGui"):SetCore("SendNotification", {Title = "FRUTA NO MAPA", Text = nome, Duration = 5})
                end)
            end
        end
    end
end end)

-- Assistência local para NPCs. O jogo controla alcance, dano e experiência.
local alvoNome, estadoFarm = "", "Equipe uma arma e ative Auto Farm Level."
local function nivelNPC(model)
    local n = model:FindFirstChild("Level")
    if n and (n:IsA("IntValue") or n:IsA("NumberValue") or n:IsA("StringValue")) then
        return tonumber(n.Value)
    end
    return tonumber(model.Name:lower():match("%[lv%.?%s*(%d+)")) 
end
local function escolher(lista, origem, nivel, filtroNPC, farm)
    local melhor, distancia, diferenca
    for _,v in ipairs(lista) do
        local d = (v.root.Position-origem).Magnitude
        local nome = v.nome:lower()
        local nv = v.nivel
        local ok = d <= (farm and 150 or 8)
        if farm then
            if filtroNPC ~= "" then
                ok = ok and nome:gsub("%s*%[.*",""):gsub("[^%w]","") == filtroNPC:gsub("[^%w]","")
            else
                ok = ok and not nome:find("boss",1,true) and (not nv or not nivel or nv <= nivel)
            end
        end
        local diff = (farm and filtroNPC == "" and nv and nivel) and math.abs(nivel-nv) or 1e9
        if ok and (not melhor or diff < diferenca or (diff == diferenca and d < distancia)) then
            melhor, distancia, diferenca = v,d,diff
        end
    end
    return melhor,distancia
end
local andando
local function pararPassos()
    if andando and andando.Parent then andando:Move(Vector3.zero) end
    andando = nil
end
-- Nível mínimo, ilha, alvo, NPC e chefe. Referência: https://bffr.fr/wiki/en/quetes/quests/
local rotas = {
    {0,"Marine Starter","Trainee","Marine Leader",false},
    {0,"Pirate Starter","Bandit","Bandit Quest Giver",false},
    {10,"Jungle","Monkey","Adventurer",false},
    {15,"Jungle","Gorilla","Adventurer",false},
    {20,"Jungle","Gorilla King","Adventurer",true},
    {30,"Pirate Village","Pirate","Pirate Adventurer",false},
    {40,"Pirate Village","Brute","Pirate Adventurer",false},
    {55,"Pirate Village","Chef","Pirate Adventurer",true},
    {60,"Desert","Desert Bandit","Desert Adventurer",false},
    {75,"Desert","Desert Officer","Desert Adventurer",false},
    {90,"Frozen Village","Snow Bandit","Villager",false},
    {100,"Frozen Village","Snowman","Villager",false},
    {105,"Frozen Village","Yeti","Villager",true},
    {120,"Marine Fortress","Chief Petty Officer","Marine",false},
    {130,"Marine Fortress","Vice Admiral","Marine",true},
    {150,"Skylands","Sky Bandit","Sky Adventurer",false},
    {175,"Skylands","Dark Master","Sky Adventurer",false},
    {190,"Prison","Prisoner","Jail Keeper",false},
    {210,"Prison","Dangerous Prisoner","Jail Keeper",false},
    {225,"Prison","Ruthless Prisoner","Head Jailer",false},
    {230,"Prison","Warden","Head Jailer",true},
    {250,"Colosseum","Toga Warrior","Colosseum Quest Giver",false},
    {275,"Colosseum","Gladiator","Colosseum Quest Giver",false},
    {300,"Magma Village","Military Soldier","The Mayor",false},
    {325,"Magma Village","Military Spy","The Mayor",false},
    {350,"Magma Village","Magma Admiral","The Mayor",true},
    {375,"Underwater City","Fishman Warrior","King Neptune",false},
    {400,"Underwater City","Fishman Commando","King Neptune",false},
    {425,"Underwater City","Fishman Lord","King Neptune",true},
    {450,"Upper Skylands","God's Guard","Mole",false},
    {475,"Upper Skylands","Shanda","Mole",false},
    {500,"Upper Skylands","Sky Warlord","Mole",true},
    {525,"Upper Skylands","Royal Squad","Sky Quest Giver 2",false},
    {550,"Upper Skylands","Royal Soldier","Sky Quest Giver 2",false},
    {575,"Upper Skylands","Thunder God","Sky Quest Giver 2",true},
    {625,"Fountain City","Galley Pirate","Freezeburg Quest Giver",false},
    {650,"Fountain City","Galley Captain","Freezeburg Quest Giver",false},
    {675,"Fountain City","Cyborg","Freezeburg Quest Giver",true},
    {700,"Kingdom of Rose","Raider","Area 1 Quest Giver",false},
    {725,"Kingdom of Rose","Mercenary","Area 1 Quest Giver",false},
    {750,"Kingdom of Rose","Diamond","Area 1 Quest Giver",true},
    {775,"Kingdom of Rose","Swan Pirate","Area 2 Quest Giver",false},
    {800,"Kingdom of Rose","Factory Staff","Area 2 Quest Giver",false},
    {850,"Kingdom of Rose","Jeremy","Area 2 Quest Giver",true},
    {875,"Green Zone","Marine Lieutenant","Marine Quest Giver",false},
    {900,"Green Zone","Marine Captain","Marine Quest Giver",false},
    {925,"Green Zone","Orbitus","Marine Quest Giver",true},
    {950,"Graveyard Island","Zombie","Graveyard Quest Giver",false},
    {975,"Graveyard Island","Vampire","Graveyard Quest Giver",false},
    {1000,"Snow Mountain","Snow Trooper","Snow Quest Giver",false},
    {1050,"Snow Mountain","Winter Warrior","Snow Quest Giver",false},
    {1100,"Hot and Cold","Lab Subordinate","Ice Quest Giver",false},
    {1125,"Hot and Cold","Horned Warrior","Ice Quest Giver",false},
    {1150,"Hot and Cold","Smoke Admiral","Ice Quest Giver",true},
    {1175,"Hot and Cold","Magma Ninja","Fire Quest Giver",false},
    {1200,"Hot and Cold","Lava Pirate","Fire Quest Giver",false},
    {1250,"Cursed Ship","Ship Deckhand","Rear Crew Quest Giver",false},
    {1275,"Cursed Ship","Ship Engineer","Rear Crew Quest Giver",false},
    {1300,"Cursed Ship","Ship Steward","Front Crew Quest Giver",false},
    {1325,"Cursed Ship","Ship Officer","Front Crew Quest Giver",false},
    {1350,"Ice Castle","Arctic Warrior","Frost Quest Giver",false},
    {1375,"Ice Castle","Snow Lurker","Frost Quest Giver",false},
    {1400,"Ice Castle","Awakened Ice Admiral","Frost Quest Giver",true},
    {1425,"Forgotten Island","Sea Soldier","Forgotten Quest Giver",false},
    {1450,"Forgotten Island","Water Fighter","Forgotten Quest Giver",false},
    {1475,"Forgotten Island","Tide Keeper","Forgotten Quest Giver",true},
    {1500,"Port Town","Pirate Millionaire","Pirate Port Quest Giver",false},
    {1525,"Port Town","Pistol Billionaire","Pirate Port Quest Giver",false},
    {1550,"Port Town","Stone","Pirate Port Quest Giver",true},
    {1575,"Hydra Island","Dragon Crew Warrior","Dragon Crew Quest Giver",false},
    {1600,"Hydra Island","Dragon Crew Archer","Dragon Crew Quest Giver",false},
    {1625,"Hydra Island","Hydra Enforcer","Hydra Town Quest Giver",false},
    {1650,"Hydra Island","Venomous Assailant","Hydra Town Quest Giver",false},
    {1675,"Hydra Island","Hydra Leader","Hydra Town Quest Giver",true},
    {1700,"Great Tree","Marine Commodore","Marine Tree Quest Giver",false},
    {1725,"Great Tree","Marine Rear Admiral","Marine Tree Quest Giver",false},
    {1750,"Great Tree","Kilo Admiral","Marine Tree Quest Giver",true},
    {1775,"Floating Turtle","Fishman Raider","Turtle Adventure Quest Giver",false},
    {1800,"Floating Turtle","Fishman Captain","Turtle Adventure Quest Giver",false},
    {1825,"Floating Turtle","Forest Pirate","Deep Forest Quest Giver",false},
    {1850,"Floating Turtle","Mythological Pirate","Deep Forest Quest Giver",false},
    {1875,"Floating Turtle","Captain Elephant","Deep Forest Quest Giver",true},
    {1900,"Floating Turtle","Jungle Pirate","Deep Forest Area 2 Quest Giver",false},
    {1925,"Floating Turtle","Musketeer Pirate","Deep Forest Area 2 Quest Giver",false},
    {1950,"Floating Turtle","Beautiful Pirate","Deep Forest Area 2 Quest Giver",true},
    {1975,"Haunted Castle","Reborn Skeleton","Haunted Castle Quest Giver 1",false},
    {2000,"Haunted Castle","Living Zombie","Haunted Castle Quest Giver 1",false},
    {2025,"Haunted Castle","Demonic Soul","Haunted Castle Quest Giver 2",false},
    {2050,"Haunted Castle","Possessed Mummy","Haunted Castle Quest Giver 2",false},
    {2075,"Sea of Treats","Peanut Scout","Peanut Quest Giver",false},
    {2100,"Sea of Treats","Peanut President","Peanut Quest Giver",false},
    {2125,"Sea of Treats","Ice Cream Chef","Ice Cream Quest Giver",false},
    {2150,"Sea of Treats","Ice Cream Commander","Ice Cream Quest Giver",false},
    {2175,"Sea of Treats","Cake Queen","Ice Cream Quest Giver",true},
    {2200,"Sea of Treats","Cookie Crafter","Cake Quest Giver 1",false},
    {2225,"Sea of Treats","Cake Guard","Cake Quest Giver 1",false},
    {2250,"Sea of Treats","Baking Staff","Cake Quest Giver 2",false},
    {2275,"Sea of Treats","Head Baker","Cake Quest Giver 2",false},
    {2300,"Sea of Treats","Cocoa Warrior","Chocolate Quest Giver 1",false},
    {2325,"Sea of Treats","Chocolate Bar Battler","Chocolate Quest Giver 1",false},
    {2350,"Sea of Treats","Sweet Thief","Chocolate Quest Giver 2",false},
    {2375,"Sea of Treats","Candy Rebel","Chocolate Quest Giver 2",false},
    {2400,"Sea of Treats","Candy Pirate","Candy Cane Quest Giver",false},
    {2425,"Sea of Treats","Snow Demon","Candy Cane Quest Giver",false},
    {2450,"Tiki Outpost","Isle Outlaw","Tiki Quest Giver 1",false},
    {2475,"Tiki Outpost","Island Boy","Tiki Quest Giver 1",false},
    {2500,"Tiki Outpost","Sun-kissed Warrior","Tiki Quest Giver 2",false},
    {2525,"Tiki Outpost","Isle Champion","Tiki Quest Giver 2",false},
    {2550,"Tiki Outpost","Serpent Hunter","Tiki Quest Giver 3",false},
    {2575,"Tiki Outpost","Skull Slayer","Tiki Quest Giver 3",false},
    {2600,"Submerged Island","Reef Bandit","Submerged Quest Giver 1",false},
    {2625,"Submerged Island","Coral Pirate","Submerged Quest Giver 1",false},
    {2650,"Submerged Island","Sea Chanter","Submerged Quest Giver 2",false},
    {2675,"Submerged Island","Ocean Prophet","Submerged Quest Giver 2",false},
    {2675,"Submerged Island","High Disciple","Submerged Quest Giver 3",false},
    {2700,"Submerged Island","Grand Devotee","Submerged Quest Giver 3",false},
}
local function norm(v)
    return (v:lower():gsub("<.->",""):gsub("%[.-%]",""):gsub("[^%w]",""))
end
local function mar(n) return n>=1500 and 3 or n>=700 and 2 or 1 end
local function rota(n,sea,marine,modo,disponivel)
    local normal,boss
    for _,q in ipairs(rotas) do
        if mar(q[1])==sea and q[1]<=n and (q[1]>0 or (q[3]=="Trainee")==marine) then
            if not q[5] then normal=q
            elseif modo==3 or (modo==2 and disponivel[norm(q[3])]) then boss=q end
        end
    end
    if modo==3 then return boss end
    return boss or normal
end
local function visivel(b)
    while b and b~=plr.PlayerGui do
        if b:IsA("GuiObject") and not b.Visible then return false end
        if b:IsA("ScreenGui") and not b.Enabled then return false end
        b=b.Parent
    end
    return b~=nil
end
local function painelTexto(p)
    local botoesUI,partes={},{}
    if p and visivel(p) then
        for _,v in ipairs(p:GetDescendants()) do
            if (v:IsA("TextLabel") or v:IsA("TextButton")) and visivel(v) and v.TextTransparency<1 then
                local t=norm(v.Text)
                if #t>0 then
                    partes[#partes+1]=t
                    local b=v:IsA("GuiButton") and v or v:FindFirstAncestorWhichIsA("GuiButton")
                    if b and b.Active and b.Interactable then botoesUI[t]=b end
                end
            end
        end
    end
    return table.concat(partes," "),botoesUI
end
local function corresponde(txt,q)
    local nome=norm(q[3])
    return txt:find(nome,1,true) or (nome:sub(-1)=="y" and txt:find(nome:sub(1,-2).."ies",1,true))
end
local function identificar(txt)
    local melhor
    for _,q in ipairs(rotas) do
        if corresponde(txt,q) and (not melhor or #q[3]>#melhor[3]) then melhor=q end
    end
    return melhor
end
local modo,pendente,aguarde,limite,ultimoNPC=2,nil,0,0,0
local function clicar(x,y,botaoUI)
    if os.clock()<aguarde or game:GetService("UserInputService"):GetFocusedTextBox() then return false end
    local objs=plr.PlayerGui:GetGuiObjectsAtPosition(x,y)
    local achou=false
    for _,v in ipairs(objs) do
        if botaoUI and (v==botaoUI or v:IsDescendantOf(botaoUI)) then achou=true; break end
        if v:IsA("GuiButton") or v:IsA("TextBox") or v.BackgroundTransparency<0.95 then return false end
    end
    if botaoUI and not achou then return false end
    aguarde=os.clock()+1.3
    return pcall(function()
        VIManager:SendMouseButtonEvent(x,y,0,true,game,0)
        VIManager:SendMouseButtonEvent(x,y,0,false,game,0)
    end)
end
local function pressionar(b)
    local tela=b:FindFirstAncestorWhichIsA("ScreenGui")
    local pos=b.AbsolutePosition+b.AbsoluteSize/2
    if tela and not tela.IgnoreGuiInset then pos=pos+game:GetService("GuiService"):GetGuiInset() end
    return clicar(math.floor(pos.X),math.floor(pos.Y),b)
end
-- Travessia pelo mapa carregado. Não compra barcos nem usa portais.
local viagem={ativa=true}
local encerrado=false
local function frear()
    local banco=viagem.banco
    if banco and banco.Parent and banco.Occupant==viagem.piloto then
        banco.ThrottleFloat=0
        banco.SteerFloat=0
    end
    viagem.banco=nil
    viagem.piloto=nil
    viagem.referencia=nil
end
local function cancelarRota()
    frear()
    viagem.percurso=nil
    viagem.alvo=nil
    viagem.espera=nil
    pararPassos()
end
local function habilitado()
    return not encerrado and viagem.ativa and S.quest and not naRaid() and vivo()
end
local function leme(frente,direita,dist)
    if dist<12 then return 0,0 end
    local virar=math.clamp(direita*2.5,-1,1)
    if frente<0 and math.abs(direita)<0.1 then virar=1 end
    local motor=frente<0.7 and 0.22 or (dist<90 and 0.38 or 1)
    return motor,virar
end
local function meuBarco(r)
    local pasta=WS:FindFirstChild("Boats")
    if not pasta then return end
    local melhor,menor=nil,500
    for _,barco in ipairs(pasta:GetChildren()) do
        local dono=barco:FindFirstChild("Owner")
        local valor=dono and dono:IsA("ValueBase") and dono.Value or barco:GetAttribute("Owner")
        if valor==plr or valor==plr.Name or tostring(valor)==tostring(plr.UserId) then
            local banco=barco:FindFirstChildWhichIsA("VehicleSeat",true)
            if banco and not banco.Occupant then
                local d=(banco.Position-r.Position).Magnitude
                if d<menor then melhor,menor=banco,d end
            end
        end
    end
    return melhor,menor
end
local function caminho(r,p)
    local agora=os.clock()
    if not viagem.alvo or (viagem.alvo-p).Magnitude>5 or agora>=viagem.expira then
        viagem.alvo=p
        viagem.expira=agora+3
        viagem.percurso=nil
        local rotaPe=game:GetService("PathfindingService"):CreatePath({
            AgentCanJump=true,WaypointSpacing=7,Costs={Water=math.huge}
        })
        local ok=pcall(function() rotaPe:ComputeAsync(r.Position,p) end)
        if not habilitado() or r~=hrp() or viagem.alvo~=p then return nil end
        if ok and rotaPe.Status==Enum.PathStatus.Success then
            viagem.percurso=rotaPe:GetWaypoints()
            viagem.indice=2
        end
    end
    local pts=viagem.percurso
    if not pts or #pts<2 then return nil end
    while viagem.indice<#pts and (pts[viagem.indice].Position-r.Position).Magnitude<5 do
        viagem.indice=viagem.indice+1
    end
    return pts[viagem.indice]
end
local function andar(h,ponto)
    andando=h
    if ponto.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
    h:MoveTo(ponto.Position)
end
local function conduzir(r,p,nome)
    local h=plr.Character:FindFirstChildOfClass("Humanoid")
    local d=(p-r.Position).Magnitude
    local msg=nome.." • "..math.floor(d).." studs"
    if not habilitado() then
        frear()
        if d<=150 and not h.SeatPart and S.quest and not naRaid() and not encerrado then
            andando=h
            h:MoveTo(p)
            return "A pé: "..msg
        end
        pararPassos()
        return "Viagem desligada • "..msg
    end
    local banco=h.SeatPart
    if banco and not banco:IsA("VehicleSeat") then frear(); return "Sente no banco do piloto" end
    if banco then
        pararPassos()
        if banco.Occupant~=h then frear(); return "Aguardando piloto" end
        local delta=p-banco.Position
        local plano=Vector3.new(delta.X,0,delta.Z)
        if plano.Magnitude<240 then
            if viagem.banco then banco.ThrottleFloat=0; banco.SteerFloat=0 end
            local ponto=caminho(r,p)
            if not habilitado() or h.SeatPart~=banco then return "Recalculando" end
            if ponto then
                frear()
                h.Sit=false
                h.Jump=true
                return "Desembarcando • "..nome
            end
        end
        if plano.Magnitude<12 then frear(); return "Atraque perto de um caminho para "..nome end
        if viagem.espera and os.clock()<viagem.espera then return "Passagem bloqueada • "..nome end
        if not viagem.referencia or (viagem.referencia-banco.Position).Magnitude>8 then
            viagem.referencia=banco.Position
            viagem.inicio=os.clock()
        elseif os.clock()-viagem.inicio>8 then
            frear()
            viagem.espera=os.clock()+12
            return "Barco parado • ajuste o rumo"
        end
        viagem.banco,viagem.piloto=banco,h
        banco.ThrottleFloat,banco.SteerFloat=leme(banco.CFrame.LookVector:Dot(plano.Unit),banco.CFrame.RightVector:Dot(plano.Unit),plano.Magnitude)
        return "Navegando • "..msg
    end
    frear()
    local ponto
    if d<2500 then ponto=caminho(r,p) end
    if not habilitado() or r~=hrp() then return "Viagem interrompida" end
    if ponto then andar(h,ponto); return "A pé • "..msg end
    local assento,dist=meuBarco(r)
    if not assento then pararPassos(); return "Entre em um barco • "..msg end
    if dist<6 then
        pararPassos()
        assento:Sit(h)
        return "Embarcando • "..nome
    end
    local acesso=caminho(r,assento.Position)
    if not habilitado() or r~=hrp() then return "Viagem interrompida" end
    if acesso then andar(h,acesso); return "Indo ao barco • "..nome end
    pararPassos()
    return "Sente no banco do piloto • "..nome
end
local function localIlha(nome)
    local mapa=WS:FindFirstChild("Map")
    if not mapa then return end
    for _,v in ipairs(mapa:GetChildren()) do
        if norm(v.Name)==norm(nome) and (v:IsA("Model") or v:IsA("BasePart")) then
            return v:GetPivot().Position
        end
    end
end

-- Desbloqueio pelos diálogos e objetivos da história visíveis ao jogador.
local historia={ativa=true,indice=1}
local etapas={
    {
        {"fala","Military Detective","Prison"},
        {"porta","Key","Frozen Village"},
        {"luta","Ice Admiral","Frozen Village"},
        {"fala","Military Detective","Prison"},
        {"viagem","Experienced Captain","Middle Town"}
    },
    {
        {"fala","Bartilo","Kingdom of Rose"},
        {"grupo","Swan Pirate","Kingdom of Rose"},
        {"fala","Bartilo","Kingdom of Rose"},
        {"luta","Jeremy","Kingdom of Rose"},
        {"fala","Bartilo","Kingdom of Rose"},
        {"runas","Gladiadores","Colosseum"},
        {"trevor","Trevor","Mansion"},
        {"luta","Don Swan","Mansion"},
        {"fala","King Red Head","Colosseum"},
        {"luta","rip_indra","Indra Island"},
        {"viagem","Mr. Captain","Green Zone"}
    }
}
local function definirEtapa(i)
    local lista=etapas[historia.sea]
    if not lista then return end
    cancelarRota()
    historia.indice=math.clamp(i,1,#lista)
    historia.inimigo=nil
    historia.runa=1
    historia.tick=0
    historia.sumiu=nil
    historia.prazo=nil
    pendente=nil
    limite=0
end
local function localizar(pasta,nome,r)
    local root,dist
    if pasta then
        for _,v in ipairs(pasta:GetChildren()) do
            local parte=v:FindFirstChild("HumanoidRootPart")
            if parte and norm(v.Name)==norm(nome) then
                local d=(parte.Position-r.Position).Magnitude
                if not dist or d<dist then root,dist=parte,d end
            end
        end
    end
    return root,dist
end
local function acessoDialogo(texto,npc,op,viagemFinal)
    if not texto:find(norm(npc),1,true) then return nil end
    for _,k in ipairs({"trevor","fruit","fruta","buy","comprar","robux","trade","trocar","give","pagar","purchase"}) do
        if texto:find(k,1,true) then return nil end
    end
    if viagemFinal then return op.travel or op.viajar or op.teleport or op.yes or op.sim end
    return op.quest or op.accept or op.aceitar or op.talk or op.falar or op.continue or op.continuar or op.yes or op.sim
end
local function objetoEtapa(pasta,nomes,r)
    if not pasta then return end
    local melhor,dist
    for _,v in ipairs(pasta:GetDescendants()) do
        if v:IsA("BasePart") and nomes[v.Name:lower()] and v.Transparency<1 then
            local d=(v.Position-r.Position).Magnitude
            if not dist or d<dist then melhor,dist=v,d end
        end
    end
    return melhor,dist
end
-- Pagamento único e opcional. Apenas uma Quake física, sem outras frutas.
local entrega={ativa=false,usada=false,proxima=0}
local function ehQuake(v)
    if not v:IsA("Tool") then return false end
    local s=v.Name:lower()
    return s=="quake fruit" or s=="fruta quake"
end
local function inventarioQuake(c,b)
    if not c or not b then return nil,"Aguardando mochila" end
    local q
    for _,pasta in ipairs({c,b}) do
        for _,v in ipairs(pasta:GetChildren()) do
            if v:IsA("Tool") then
                local nome=v.Name:lower()
                if ehQuake(v) then
                    if q then return nil,"Deixe uma única Quake física" end
                    q=v
                elseif nome:find("fruit",1,true) or nome:find("fruta",1,true) or v:GetAttribute("FruitName") then
                    return nil,"Guarde as outras frutas antes da entrega"
                end
            end
        end
    end
    return q
end
local function acharQuake(r)
    if os.clock()<entrega.proxima then return end
    entrega.proxima=os.clock()+2
    local alvo,menor
    for _,v in ipairs(WS:GetDescendants()) do
        if ehQuake(v) and not v:FindFirstAncestorOfClass("Model") then
            local handle=v:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                local d=(r.Position-handle.Position).Magnitude
                if not menor or d<menor then alvo,menor=handle,d end
            end
        end
    end
    entrega.alvo=alvo
end
local function respostaTrevor(txt,op)
    local t=txt:gsub("%s","")
    if not t:find("trevor",1,true) then return end
    if t:find("maynowspeaktoswan") or t:find("thatwasanicefruit") or t:find("podefalarcomswan") or t:find("podeagorafalarcomswan") then return "ok" end
    if t:find("garbage") or t:find("lixo") or t:find("robux") or t:find("trade") or t:find("comprar") or t:find("purchase") or t:find("buy") then return end
    if t:find("fruit") or t:find("fruta") then
        local b=op.givefruit or op.givebloxfruit or op.entregarfruta or op.darfruta or op.give or op.entregar
        if b then return "dar",b end
        if t:find("giveme") or t:find("handitover") or t:find("givethefruit") or t:find("entregarafruta") then return "dar",op.yes or op.sim or op.confirm or op.confirmar end
    end
    if t:find("joinourorganization") or t:find("nossaorganiza") then return "falar",op.yes or op.sim end
    return "falar",op.talk or op.falar or op.continue or op.continuar
end
local function entregarQuake(r,mochila,txt,op,prox)
    local function pausa(msg) cancelarRota(); return nil,msg end
    local acao,b=respostaTrevor(txt,op)
    if acao=="ok" then
        entrega.ativa=false
        entrega.usada=true
        return prox()
    end
    if entrega.usada then return pausa("Confira o acesso a Don Swan • sem nova entrega") end
    if not entrega.ativa then return pausa("Acesso Seas • ative Entregar 1 Quake ou use Já concluí") end
    local q,erro=inventarioQuake(plr.Character,mochila)
    if erro then return pausa(erro) end
    if not q then
        if entrega.vista then
            entrega.usada=true
            entrega.ativa=false
            return pausa("Quake saiu da mochila • confira a entrega")
        end
        acharQuake(r)
        local alvo=entrega.alvo
        if not alvo or not alvo.Parent or not ehQuake(alvo.Parent) or not alvo:IsDescendantOf(WS) or alvo:FindFirstAncestorOfClass("Model") then
            return pausa("Buscando Quake física no chão")
        end
        if (alvo.Position-r.Position).Magnitude<7 then
            andando=plr.Character:FindFirstChildOfClass("Humanoid")
            andando:MoveTo(alvo.Position)
            return nil,"Tentando recolher Quake"
        end
        return nil,conduzir(r,alvo.Position,"Quake")
    end
    if entrega.vista and entrega.vista~=q then return pausa("Quake mudou • entrega interrompida") end
    entrega.vista=q
    local parte,d=localizar(WS:FindFirstChild("NPCs"),"Trevor",r)
    if not parte then
        local p=localIlha("Mansion")
        if p and (p-r.Position).Magnitude>75 then return nil,conduzir(r,p,"Mansão") end
        return pausa("Trevor não carregado • Mansão do Sea 2")
    end
    if d>6 or plr.Character:FindFirstChildOfClass("Humanoid").SeatPart then return nil,conduzir(r,parte.Position,"Trevor") end
    cancelarRota()
    if txt~="" and acao and q.Parent~=plr.Character then
        plr.Character:FindFirstChildOfClass("Humanoid"):EquipTool(q)
        return nil,"Equipando Quake para Trevor"
    end
    if txt~="" then
        if not b or not acao then return nil,"Trevor • diálogo não reconhecido" end
        if not S.quest or naRaid() or not entrega.ativa or inventarioQuake(plr.Character,mochila)~=q or q.Parent~=plr.Character then return nil,"Entrega pausada" end
        if pressionar(b) and acao=="dar" then
            entrega.usada=true
            entrega.ativa=false
        end
        return nil,"Trevor • aguardando confirmação"
    end
    local cam=WS.CurrentCamera
    if cam and os.clock()>ultimoNPC+3 then
        local p,vis=cam:WorldToViewportPoint(parte.Position)
        local hit=WS:Raycast(cam.CFrame.Position,parte.Position-cam.CFrame.Position)
        -- Nunca clicar no mundo com a fruta equipada.
        if vis and hit and hit.Instance:IsDescendantOf(parte.Parent) then
            local h=plr.Character:FindFirstChildOfClass("Humanoid")
            h:UnequipTools()
            if q.Parent==mochila and clicar(math.floor(p.X),math.floor(p.Y)) then ultimoNPC=os.clock() end
        end
    end
    return nil,"Trevor • deixe o NPC visível"
end

local function desbloquear(r,sea,ui,ativa)
    if historia.sea~=sea then historia.sea=sea; definirEtapa(1) end
    local i=historia.indice
    local e=etapas[sea][i]
    local tipo,nome,ilha=e[1],e[2],e[3]
    local function prox()
        if tipo=="porta" and historia.arma and historia.arma.Parent then
            local h=plr.Character:FindFirstChildOfClass("Humanoid")
            if h then h:EquipTool(historia.arma) end
            historia.arma=nil
        end
        definirEtapa(i+1)
        return nil,"Próxima etapa: "..etapas[sea][historia.indice][2]
    end
    local function buscar()
        local p=localIlha(ilha)
        if p and (p-r.Position).Magnitude>75 then return nil,conduzir(r,p,ilha) end
        cancelarRota()
        return nil,ilha.." • procure "..nome
    end
    local mochila=plr:FindFirstChildOfClass("Backpack")
    local function item(t)
        return plr.Character:FindFirstChild(t) or (mochila and mochila:FindFirstChild(t))
    end
    local chave=item("Key") or item("Ice Key") or item("Chave")
    local texto=ativa and visivel(ativa) and painelTexto(ativa) or ""
    local dialogo=ui:FindFirstChild("Dialogue") or ui:FindFirstChild("Dialog") or plr.PlayerGui:FindFirstChild("Dialogue")
    local txt,op=painelTexto(dialogo)
    local agora=os.clock()
    if sea==1 and i==1 and chave then return prox() end
    if sea==2 and (i==1 or i==3) and texto:find("swanpirate") and texto:find("50") then definirEtapa(2); return nil,"Objetivo: 50 Swan Pirates" end
    if sea==2 and i<=3 and texto:find("jeremy") then definirEtapa(4); return nil,"Objetivo: Jeremy" end
    if sea==2 and i<=6 and item("Warrior Helmet") then definirEtapa(7); return nil,"Confira o acesso a Don Swan" end
    if tipo=="trevor" then return entregarQuake(r,mochila,txt,op,prox) end
    if tipo=="porta" then
        local mapa=WS:FindFirstChild("Map")
        local gelo=mapa and (mapa:FindFirstChild("Frozen Village") or mapa:FindFirstChild("Ice"))
        local porta,d=objetoEtapa(gelo,{icedoor=true,door=true,["wooden door"]=true},r)
        if not porta then
            local boss=localizar(WS:FindFirstChild("Enemies"),"Ice Admiral",r)
            if boss and (boss.Position-r.Position).Magnitude<50 and not chave then return prox() end
            return buscar()
        end
        if not porta.CanCollide then return prox() end
        if not chave then cancelarRota(); return nil,"Pegue a chave com o detetive" end
        if d>10 then return nil,conduzir(r,porta.Position,"Porta da caverna") end
        local h=plr.Character:FindFirstChildOfClass("Humanoid")
        if chave:IsA("Tool") and chave.Parent~=plr.Character then
            historia.arma=plr.Character:FindFirstChildOfClass("Tool") or historia.arma
            h:EquipTool(chave)
        end
        andando=h
        h:MoveTo(porta.Position)
        return nil,"Abrindo a porta com a chave"
    end
    if tipo=="runas" then
        local mapa=WS:FindFirstChild("Map")
        local arena=mapa and (mapa:FindFirstChild("Colosseum",true) or mapa:FindFirstChild("Coliseum",true))
        local simbolos={"ᛉ","ᛞ","ᛈ","ᛃ","ᛖ","ᚫ","ᚺ","ᛒ"}
        local siglas={"y","∞","c","s","m","f","n","b"}
        local j=historia.runa
        if j>8 then cancelarRota(); return nil,"Confirme o resgate e toque em Já concluí" end
        local botao,d=objetoEtapa(arena,{[simbolos[j]]=true,[siglas[j]]=true},r)
        if not botao then
            cancelarRota()
            return nil,"Coliseu: Y ∞ C S M F N B • depois toque em Já concluí"
        end
        if d>5 then return nil,conduzir(r,botao.Position,"Runa "..j.."/8") end
        andando=plr.Character:FindFirstChildOfClass("Humanoid")
        andando:MoveTo(botao.Position)
        if d<3.5 and agora>historia.tick then historia.runa=j+1; historia.tick=agora+0.6 end
        return nil,"Runa "..j.."/8"
    end
    if tipo=="luta" or tipo=="grupo" then
        if tipo=="grupo" then
            if texto:find("swanpirate") and texto:find("5050",1,true) then return prox() end
            if texto:find("swanpirate") and texto:find("50") then historia.sumiu=nil
            else
                cancelarRota()
                historia.sumiu=historia.sumiu or agora
                if agora-historia.sumiu>3 then
                    definirEtapa(1)
                    return nil,"Confirme o progresso com Bartilo"
                end
                return nil,"Verificando missão de Bartilo"
            end
        elseif historia.inimigo and historia.inimigo.Health<=0 then return prox() end
        local pos,d=localizar(WS:FindFirstChild("Enemies"),nome,r)
        if not pos then return buscar() end
        local hum=pos.Parent:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health<=0 then cancelarRota(); return nil,"Aguardando "..nome end
        if tipo=="luta" then
            historia.inimigo=hum
            if nome=="rip_indra" and hum.Health<=hum.MaxHealth*0.5 then
                definirEtapa(i+1)
                historia.prazo=agora+12
                return nil,"Aguardando cena do Sea 3"
            end
        end
        if d>100 or plr.Character:FindFirstChildOfClass("Humanoid").SeatPart then return nil,conduzir(r,pos.Position,nome) end
        if chave and chave.Parent==plr.Character then cancelarRota(); return nil,"Equipe uma arma para "..nome end
        return {0,ilha,nome}
    end
    if historia.prazo and agora<historia.prazo then return nil,"Aguardando cena do Sea 3" end
    if sea==2 and i==9 then
        local rei,dist=localizar(WS:FindFirstChild("Enemies"),"rip_indra",r)
        if rei and dist<500 then return prox() end
    end
    if txt~="" then
        cancelarRota()
        if sea==1 and i==4 and (txt:find("experiencedcaptain") or txt:find("middle town") or txt:find("middletown")) then return prox() end
        if sea==2 and i<=5 and (txt:find("gladiator") or txt:find("gladiador")) then definirEtapa(6); return nil,"Resgate os gladiadores" end
        local b=acessoDialogo(txt,nome,op,tipo=="viagem")
        if b then pressionar(b) end
        return nil,"Diálogo • "..nome
    end
    local parte,d=localizar(WS:FindFirstChild("NPCs"),nome,r)
    if not parte then return buscar() end
    if d>6 then return nil,conduzir(r,parte.Position,nome) end
    cancelarRota()
    local cam=WS.CurrentCamera
    if cam and agora>ultimoNPC+3 then
        local p,vis=cam:WorldToViewportPoint(parte.Position)
        local hit=WS:Raycast(cam.CFrame.Position,parte.Position-cam.CFrame.Position)
        if vis and hit and hit.Instance:IsDescendantOf(parte.Parent) and clicar(math.floor(p.X),math.floor(p.Y)) then ultimoNPC=agora end
    end
    return nil,"Deixe "..nome.." à vista • "..ilha
end

local function missao(r)
    local data=plr:FindFirstChild("Data")
    local lv=data and data:FindFirstChild("Level")
    local n=lv and tonumber(lv.Value)
    local ui=plr.PlayerGui:FindFirstChild("Main")
    if not n or not ui then cancelarRota(); return nil,"Aguardando nível e HUD" end
    local sea=({[2753915549]=1,[4442272183]=2,[7449423635]=3})[game.PlaceId] or mar(n)
    local ativa=ui:FindFirstChild("Quest")
    if sea<mar(n) and historia.ativa then return desbloquear(r,sea,ui,ativa) end
    if ativa and visivel(ativa) then
        frear()
        local txt=painelTexto(ativa)
        local q=identificar(txt) or (os.clock()<limite and pendente)
        if q then pendente=q; return q end
        return nil,"Missão ativa não identificada"
    end
    if sea<mar(n) then cancelarRota(); return nil,sea==1 and "Nível 700+ • desbloqueie o Sea 2 com o detetive" or "Nível 1500+ • conclua o acesso ao Sea 3" end
    if os.clock()<limite then return nil,"Aguardando confirmação da missão" end
    local vivos={}
    if modo==2 then
        for _,v in ipairs(inimigos()) do
            if (v.root.Position-r.Position).Magnitude<=150 then vivos[norm(v.nome)]=true end
        end
    end
    local q=rota(n,sea,plr.Team~=nil and norm(plr.Team.Name):find("marine",1,true)~=nil,modo,vivos)
    if not q then cancelarRota(); return nil,"Sem missão neste modo e nível" end
    local destino=q[2].." / "..q[3]
    local dialogo=ui:FindFirstChild("Dialogue") or ui:FindFirstChild("Dialog") or plr.PlayerGui:FindFirstChild("Dialogue")
    if dialogo and visivel(dialogo) then
        cancelarRota()
        local txt,op=painelTexto(dialogo)
        local aceitar=op.accept or op.aceitar or op.confirm or op.confirmar
        if aceitar then
            if identificar(txt)~=q or not (txt:find("defeat") or txt:find("derrote") or txt:find("elimine")) then
                return nil,"Confira a missão: "..destino
            end
            if pressionar(aceitar) then pendente=q; limite=os.clock()+4 end
        elseif txt:find("quest") or txt:find("miss") or txt:find(norm(q[4]),1,true) then
            local alvoQuest=op[norm(q[3])] or op[norm(q[3]).."s"] or op.quest or op.missao
            if alvoQuest then pressionar(alvoQuest) end
        end
        return nil,"Seleção: "..destino
    end
    local pasta=WS:FindFirstChild("NPCs")
    local npc,dist
    if pasta then
        for _,v in ipairs(pasta:GetChildren()) do
            local parte=v:FindFirstChild("HumanoidRootPart")
            if parte and norm(v.Name)==norm(q[4]) then
                local d=(parte.Position-r.Position).Magnitude
                if (not dist or d<dist) then npc,dist=parte,d end
            end
        end
    end
    if not npc then
        local p=localIlha(q[2])
        if p and (r.Position-p).Magnitude>70 then return nil,conduzir(r,p,q[2]) end
        cancelarRota()
        return nil,"NPC não carregado • "..destino.." • "..q[4]
    end
    if dist>6 or plr.Character:FindFirstChildOfClass("Humanoid").SeatPart then
        return nil,conduzir(r,npc.Position,destino)
    end
    cancelarRota()
    local cam=WS.CurrentCamera
    if cam and os.clock()>ultimoNPC+3 then
        local pos,vis=cam:WorldToViewportPoint(npc.Position)
        local hit=WS:Raycast(cam.CFrame.Position,npc.Position-cam.CFrame.Position)
        if vis and hit and hit.Instance:IsDescendantOf(npc.Parent) and clicar(math.floor(pos.X),math.floor(pos.Y)) then ultimoNPC=os.clock() end
    end
    return nil,"Deixe "..q[4].." visível • "..q[3]
end

-- Seleção de ferramenta para NPCs. Nunca selecionar fruta física ou chave.
local equipamento = {grupo=1, nome="", grupos={"Equipado","Espada","Fruta","Estilo de luta","Arma de fogo","Todos"}}
function equipamento.tipo(t)
    if not t or not t:IsA("Tool") then return end
    local n=t.Name:lower()
    if n:match(" fruit$") or n:match("^fruta ") or n:match("key$") or n:match("^chave") or t:GetAttribute("FruitName") then return end
    local tag=norm(t.ToolTip or "")
    local tipos={sword=2,espada=2,bloxfruit=3,fruit=3,fruta=3,devilfruit=3,melee=4,fightingstyle=4,luta=4,gun=5,arma=5}
    local id=tipos[tag] or tipos[norm(tostring(t:GetAttribute("Categoria") or ""))]
    if id then return id end
    if n:find("fruit",1,true) or n:find("fruta",1,true) then return end
    return 6
end
function equipamento.lista()
    local lista={}
    local function incluir(pasta)
        if not pasta then return end
        for _,v in ipairs(pasta:GetChildren()) do
            local tipo=equipamento.tipo(v)
            if tipo and (equipamento.grupo==6 or equipamento.grupo==tipo) then
                lista[#lista+1]=v
            end
        end
    end
    incluir(plr.Character)
    incluir(plr:FindFirstChildOfClass("Backpack"))
    table.sort(lista,function(a,b) return a.Name<b.Name end)
    return lista
end
function equipamento.obter()
    local char=plr.Character
    local atual=char and char:FindFirstChildOfClass("Tool")
    if not S.aura or equipamento.grupo==1 then
        if equipamento.tipo(atual) then return atual end
        return nil,"Equipe uma arma ou habilidade"
    end
    local escolhido
    for _,v in ipairs(equipamento.lista()) do
        if v.Name==equipamento.nome then escolhido=v; break end
    end
    if not escolhido then return nil,equipamento.nome=="" and "Escolha um item para a Aura" or "Indisponível: "..equipamento.nome end
    if escolhido.Parent==char then return escolhido end
    local h=char and char:FindFirstChildOfClass("Humanoid")
    if h and h.Health>0 then h:EquipTool(escolhido) end
    return nil,"Equipando "..escolhido.Name
end

local function passoNPC()
    local farm = S.quest and not naRaid()
    local r = hrp()
    if not r or not vivo() then cancelarRota(); return "Aguardando personagem" end
    local alvoFarm=alvoNome
    if farm then
        local q,mensagem=missao(r)
        if not q then return mensagem end
        alvoFarm=q[3]:lower()
    end
    local arma,motivo=equipamento.obter()
    if not arma then pararPassos(); return motivo end
    local dados = plr:FindFirstChild("Data")
    local nivel = dados and dados:FindFirstChild("Level")
    local lista = inimigos()
    for _,v in ipairs(lista) do v.nivel = nivelNPC(v.root.Parent) end
    local a,d
    if S.aura and not farm then a,d = escolher(lista,r.Position,nil,"",false) end
    if not a and farm then
        a,d = escolher(lista,r.Position,nivel and tonumber(nivel.Value),alvoFarm,true)
    end
    if not a then
        if farm and viagem.ativa then
            local proximo,distancia=nil,1800
            for _,v in ipairs(lista) do
                local dist=(v.root.Position-r.Position).Magnitude
                if norm(v.nome)==norm(alvoFarm) and dist<distancia then proximo,distancia=v.root,dist end
            end
            if proximo then return conduzir(r,proximo.Position,alvoFarm) end
        end
        pararPassos()
        return farm and "Sem alvo em 150 studs: "..alvoFarm.."" or "Aura aguardando NPC em até 8 studs"
    end
    if d > 6 and farm and not (S.aura and d <= 8) then
        andando = plr.Character:FindFirstChildOfClass("Humanoid")
        andando:MoveTo(a.root.Position)
        return "Indo até " .. a.nome
    end
    pararPassos()
    local delta = a.root.Position-r.Position
    local plano = Vector3.new(delta.X,0,delta.Z)
    if plano.Magnitude > 0.1 then r.CFrame = CFrame.lookAt(r.Position,r.Position+plano) end
    if not arma.Enabled then return "Aguardando a arma",a.hum,arma end
    local vidaAntes=a.hum.Health
    arma:Activate()
    return "Tentativa com " .. arma.Name .. " em " .. a.nome,a.hum,arma,vidaAntes
end
-- pesca
task.spawn(function()
    while task.wait(0.5) do
        if S.fish and vivo() then
            local vara
            for _, t in ipairs(plr.Character:GetChildren()) do
                if t:IsA("Tool") and (t.Name:lower():find("rod") or t.Name:lower():find("vara")) then vara = t end
            end
            if vara then
                pcall(function() vara:Activate() end)
                task.wait(3 + math.random() * 3)
                pcall(function() vara:Activate() end)
                task.wait(1.5)
            else
                for _, t in ipairs(plr.Backpack:GetChildren()) do
                    if t:IsA("Tool") and (t.Name:lower():find("rod") or t.Name:lower():find("vara")) then
                        pcall(function() plr.Character.Humanoid:EquipTool(t) end)
                    end
                end
            end
        end
    end
end)

-- race
task.spawn(function() while task.wait(0.5) do
    if S.race and vivo() then
        local l = inimigos(); maisPerto(l)
        local a = l[1]
        if a and a.root and a.root.Parent then
            tp(a.root.Position); golpear()
            for _, k in ipairs({Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V}) do tecla(k) end
        end
    end
end end)

-- combate
task.spawn(function() while task.wait(0.3) do
    if S.boss and vivo() and not coletaPausada() then
        local l = bosses(); maisPerto(l)
        local a = l[1]
        if a and a.root and a.root.Parent then tp(a.root.Position); if S.fast then golpear() end end
    end
end end)

task.spawn(function() while task.wait(0.4) do
    if S.beast and vivo() and not coletaPausada() then
        local l = {}
        for _, v in ipairs(inimigos()) do
            local n = v.nome:lower()
            if n:find("sea beast") or n:find("terror") or n:find("leviathan") or n:find("hydra") then l[#l+1] = v end
        end
        maisPerto(l)
        local a = l[1]
        if a and a.root and a.root.Parent then tp(a.root.Position); golpear() end
    end
end end)

task.spawn(function() while task.wait(0.3) do
    if S.mastery and vivo() and not coletaPausada() then
        local l = inimigos(); maisPerto(l)
        local a = l[1]
        if a and a.root and a.root.Parent then
            tp(a.root.Position); golpear()
            for _, k in ipairs({Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V}) do tecla(k) end
        end
    end
end end)

task.spawn(function() while task.wait(1.5) do
    if S.haki and vivo() and CommF then
        pcall(function() CommF:InvokeServer("BuyHaki", "Buso") end)
        pcall(function() CommF:InvokeServer("BuyHaki", "Ken") end)
        local hg = plr.PlayerGui.Main:FindFirstChild("Haki")
        if hg then
            local b = hg:FindFirstChild("Buso", true)
            if b and b:IsA("TextButton") then pcall(function() b:Activate() end) end
        end
    end
end end)

task.spawn(function() while task.wait(0.4) do
    if S.bounty and vivo() and not coletaPausada() then
        local r = hrp(); local alvo, dist = nil, 1e9
        for _, v in ipairs(P:GetPlayers()) do
            if v ~= plr and v.Character then
                local h = v.Character:FindFirstChildOfClass("Humanoid")
                local rr = v.Character:FindFirstChild("HumanoidRootPart")
                if h and rr and h.Health > 0 and v.Team ~= plr.Team then
                    local d = (rr.Position - r.Position).Magnitude
                    if d < dist then alvo, dist = rr, d end
                end
            end
        end
        if alvo then tp(alvo.Position); golpear() end
    end
end end)

task.spawn(function()
    local semInimigo = 0
    while task.wait(0.4) do
        if S.raid and vivo() then
            if not emRaid then
                local p = lobbyRaid(); if p then tp(p); task.wait(1) end
                pcall(function() CommF:InvokeServer("RaidsNpc", "Select", chip) end)
                task.wait(0.8)
                pcall(function() CommF:InvokeServer("RaidsNpc", "Start") end)
                task.wait(3); emRaid = true; semInimigo = 0
            else
                local l = inimigos(); maisPerto(l)
                local a = l[1]
                if a and a.root and a.root.Parent then
                    semInimigo = 0; tp(a.root.Position); golpear()
                else
                    semInimigo = semInimigo + 0.4
                    if semInimigo > 12 then
                        emRaid = false
                        pcall(function() CommF:InvokeServer("RaidsNpc", "Start") end)
                        task.wait(2)
                    end
                end
            end
        end
    end
end)

-- HUD 9.1
local input = game:GetService("UserInputService")
local function painel(tipo, pai, largura, altura, cor, raio)
    local f = Instance.new(tipo)
    f.Size = UDim2.fromOffset(largura, altura)
    f.BorderSizePixel = 0
    if cor then f.BackgroundColor3 = cor else f.BackgroundTransparency = 1 end
    if raio then Instance.new("UICorner", f).CornerRadius = UDim.new(0, raio) end
    f.Parent = pai
    return f
end
local function rotulo(f, txt, tam, cor)
    f.Text = txt
    f.Font = Enum.Font.GothamBold
    f.TextColor3 = cor or TEXTO
    f.TextSize = tam
    f.TextTruncate = Enum.TextTruncate.AtEnd
    return f
end
local sg = Instance.new("ScreenGui")
sg.Name = GUI_NAME
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.Parent = plr:WaitForChild("PlayerGui")
local area = painel("Frame", sg, 0, 0)
area.Size = UDim2.fromScale(1,1)
local main = painel("Frame", area, 480, 560, FUNDO, 14)
main.Active = true
main.ClipsDescendants = true
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(94,83,48)
local topo = painel("Frame", main, 0, 52, FUNDO2, 12)
topo.Size = UDim2.new(1,0,0,52)
local titulo = rotulo(painel("TextLabel", topo, 0, 52), "BANANA   /   9.6", 15, AMARELO)
titulo.Position = UDim2.fromOffset(14,0)
titulo.Size = UDim2.new(1,-68,1,0)
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.Active = true
local min = rotulo(painel("TextButton", topo, 36, 36, BTN, 9), "−", 22, AMARELO)
min.Position = UDim2.new(1,-44,0,8)
local menu = rotulo(painel("TextButton",main,0,36,BTN,8),"Menu",14,AMARELO)
menu.Position = UDim2.fromOffset(10,60)
menu.Size = UDim2.new(1,-20,0,36)
local function lista(pai)
    local f = painel("ScrollingFrame",pai,0,0)
    f.CanvasSize = UDim2.new()
    f.ScrollingDirection = Enum.ScrollingDirection.Y
    f.ScrollBarThickness = 4
    f.ScrollBarImageColor3 = AMARELO_ESC
    f.ClipsDescendants = true
    local l = Instance.new("UIListLayout",f)
    l.Padding = UDim.new(0,6)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    local function ajustar() f.CanvasSize = UDim2.fromOffset(0,l.AbsoluteContentSize.Y+10) end
    l:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(ajustar)
    ajustar()
    return f
end
local barra = lista(main)
local conteudo = painel("Frame",main,0,0)
local abas, abasBtn = {}, {}
local compacto, navegando, minimizado = false,false,false
local atual = "farm"
local x,y = 14,30
local uiMenu={}
uiMenu.nomes={farm="Farm",aura="Equipamento",acesso="Acesso Seas",quest="Raids",item="Coleta",sea="Exploração",race="Raça V4",pvp="PvP",stats="Status",cfg="Ajustes"}
uiMenu.busca=painel("TextBox",main,0,38,FUNDO2,9)
uiMenu.busca.Text=""
uiMenu.busca.PlaceholderText="Buscar opção"
uiMenu.busca.PlaceholderColor3=Color3.fromRGB(182,189,207)
uiMenu.busca.TextColor3=TEXTO
uiMenu.busca.Font=Enum.Font.Gotham
uiMenu.busca.TextSize=14
uiMenu.busca.ClearTextOnFocus=false
uiMenu.vazio=rotulo(painel("TextLabel",barra,0,50),"Nada encontrado",13,TEXTO)
uiMenu.vazio.Size=UDim2.new(1,-8,0,50)
uiMenu.vazio.Visible=false
uiMenu.vazio.TextWrapped=true
uiMenu.vazio.TextTruncate=Enum.TextTruncate.None
uiMenu.indice={}
uiMenu.titulo=rotulo(painel("TextLabel",main,0,38),"Farm",18,TEXTO)
uiMenu.titulo.TextXAlignment=Enum.TextXAlignment.Left
uiMenu.rodape=rotulo(painel("TextLabel",main,0,34),"",13,TEXTO)
uiMenu.rodape.TextXAlignment=Enum.TextXAlignment.Left
uiMenu.rodape.Position=UDim2.new(0,14,1,-45)
uiMenu.rodape.Size=UDim2.new(1,-158,0,34)
function uiMenu.normalizar(s)
    local mapa={["Á"]="a",["À"]="a",["Â"]="a",["Ê"]="e",["Í"]="i",["Ó"]="o",["Ô"]="o",["á"]="a",["à"]="a",["ã"]="a",["â"]="a",["é"]="e",["ê"]="e",["í"]="i",["ó"]="o",["õ"]="o",["ô"]="o",["ú"]="u",["ç"]="c",["Ã"]="a",["Ç"]="c",["Ú"]="u",["É"]="e",["Õ"]="o"}
    return (s:lower():gsub("[\194-\244][\128-\191]+",mapa):gsub("[^a-z0-9]",""))
end
function uiMenu.indexar(p,s)
    if p.Name and abas[p.Name]==p then
        uiMenu.indice[p.Name]=(uiMenu.indice[p.Name] or "").." "..uiMenu.normalizar(s)
    end
end
function uiMenu.filtrar()
    local q=uiMenu.normalizar(uiMenu.busca.Text)
    local total=0
    for k,b in pairs(abasBtn) do
        b.Visible=q=="" or (uiMenu.indice[k] or ""):find(q,1,true)~=nil
        if b.Visible then total=total+1 end
    end
    uiMenu.vazio.Visible=total==0
    barra.CanvasPosition=Vector2.zero
end
uiMenu.busca:GetPropertyChangedSignal("Text"):Connect(uiMenu.filtrar)
local function ajustarHUD()
    local tela = area.AbsoluteSize
    if tela.X < 1 or tela.Y < 1 then return end
    local w = math.max(1,math.min(585,tela.X-16))
    local h = math.max(1,math.min(minimizado and 52 or 628,tela.Y-16))
    compacto = w < 490
    if not compacto then navegando = false end
    x = math.clamp(x,0,tela.X-w)
    y = math.clamp(y,0,tela.Y-h)
    main.Position = UDim2.fromOffset(x,y)
    main.Size = UDim2.fromOffset(w,h)
    menu.Visible = compacto and not minimizado
    menu.Text = navegando and "Voltar" or ("Menu   /   " .. (abasBtn[atual] and abasBtn[atual].Text or "Farm"))
    barra.Visible = not minimizado and (not compacto or navegando)
    conteudo.Visible = not minimizado and not navegando
    local topoLista=compacto and 154 or 108
    local margem=compacto and 12 or 180
    local largura=compacto and w-24 or 156
    local altura=math.max(0,h-54-topoLista)
    uiMenu.busca.Visible=barra.Visible
    uiMenu.busca.Position=UDim2.fromOffset(12,compacto and 106 or 60)
    uiMenu.busca.Size=UDim2.fromOffset(largura,38)
    uiMenu.titulo.Visible=not compacto and not minimizado
    uiMenu.titulo.Position=UDim2.fromOffset(margem,60)
    uiMenu.titulo.Size=UDim2.fromOffset(w-margem-12,38)
    uiMenu.titulo.Text=uiMenu.nomes[atual] or "Menu"
    uiMenu.rodape.Visible=not minimizado
    if botoes.off then botoes.off.Visible=not minimizado end
    barra.Position=UDim2.fromOffset(12,topoLista)
    barra.Size=UDim2.fromOffset(largura,altura)
    conteudo.Position=UDim2.fromOffset(margem,108)
    conteudo.Size=UDim2.fromOffset(math.max(0,w-margem-12),math.max(0,h-162))
end
local function mostrar(nome)
    atual, navegando = nome,false
    if uiMenu.busca.Text~="" then uiMenu.busca.Text=""; uiMenu.filtrar() end
    for k,f in pairs(abas) do
        f.Visible = k == nome
        abasBtn[k].BackgroundColor3 = f.Visible and AMARELO or FUNDO2
        abasBtn[k].TextColor3 = f.Visible and FUNDO or TEXTO
    end
    ajustarHUD()
end
local nomes = uiMenu.nomes
local function novaAba(nome, label, ordem)
    local f = lista(conteudo)
    f.Name = nome
    f.Visible = false
    f.Size = UDim2.fromScale(1,1)
    abas[nome] = f
    uiMenu.indexar(f,nomes[nome] or label)
    local b = rotulo(painel("TextButton",barra,0,40,FUNDO2,9),nomes[nome] or label,14)
    b.Size = UDim2.new(1,-8,0,40)
    b.LayoutOrder = ordem
    abasBtn[nome] = b
    b.Activated:Connect(function() mostrar(nome) end)
    return f
end
local indicadores = {}
local function atualizar()
    local total=0
    for k,v in pairs(S) do if v==true then total=total+1 end end
    uiMenu.rodape.Text=total==0 and "Sem modos ativos" or ("Modos ativos • "..total)
    for b,estado in pairs(indicadores) do
        local ligado = estado.ler()
        estado.tag.Text = ligado and "ON" or "OFF"
        estado.tag.BackgroundColor3 = ligado and AMARELO or FUNDO
        estado.tag.TextColor3 = ligado and FUNDO or TEXTO
        b.BackgroundColor3 = ligado and ON or BTN
    end
end
local function indicador(b,ler)
    local tag = rotulo(painel("TextLabel",b,42,24,FUNDO,7),"OFF",11)
    tag.Position = UDim2.new(1,8,0.5,-12)
    indicadores[b] = {ler=ler,tag=tag}
    b.TextXAlignment = Enum.TextXAlignment.Left
    local pad = Instance.new("UIPadding",b)
    pad.PaddingLeft = UDim.new(0,12)
    pad.PaddingRight = UDim.new(0,60)
    b.TextWrapped = true
    b.TextTruncate = Enum.TextTruncate.None
end
local movimento = {quest=true,chest=true,fruit=true,drop=true,mastery=true,boss=true,beast=true,race=true,bounty=true,fish=true}
local function priorizar(k)
    if not movimento[k] then return end
    for outro in pairs(movimento) do
        if outro ~= k then S[outro] = false end
    end
end
local function botao(parent, txt, key, cor)
    uiMenu.indexar(parent,txt)
    local b = Instance.new("TextButton")
    b.TextWrapped=true
    b.Size = UDim2.new(1, -8, 0, 44); b.BackgroundColor3 = cor or BTN
    b.TextColor3 = TEXTO; b.Font = Enum.Font.Gotham
    b.TextSize = 14; b.Text = txt; b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    if key then botoes[key] = b end
    if key and S[key] ~= nil then
        indicador(b,function() return S[key] end)
    elseif key == "beast2" then
        indicador(b,function() return S.beast end)
    end
    b.Activated:Connect(function()
        if key == "off" then
            entrega.ativa=false
            cancelarRota()
            for k in pairs(S) do S[k] = false end
            emRaid = false
            for k, x in pairs(botoes) do if k ~= "chip" and x:IsA("TextButton") then x.BackgroundColor3 = BTN end end
            return
        end
        if key == "sair" then S.raid = false; emRaid = false; local p = lobbyRaid(); if p then tp(p) end; return end
        if key == "questnpc" then local p = npcQuest(); if p then tp(p) end; return end
        if key == "salvar" then
            local ok = pcall(function()
                writefile(CFG, HS:JSONEncode({s = S, chip = chip, filtro = filtro, travar = travarTp, pausar = pausarColeta, grupoAura=equipamento.grupo, itemAura=equipamento.nome}))
            end)
            avisar(ok and "CONFIG SALVA" or "ERRO AO SALVAR")
            return
        end
        if key == "carregar" then
            local ok, dados = pcall(function() return HS:JSONDecode(readfile(CFG)) end)
            if ok and dados then
                for k, v in pairs(dados.s or {}) do if S[k] ~= nil then S[k] = v end end
                if dados.chip then chip = dados.chip; if botoes.chip then botoes.chip.Text = "Chip: " .. chip end end
                if dados.filtro then filtro = dados.filtro; if botoes.filtro then botoes.filtro.Text = dados.filtro end end
                if dados.travar ~= nil then travarTp = dados.travar end
                if dados.pausar ~= nil then pausarColeta = dados.pausar end
                for k, v in pairs(S) do
                    local x = botoes[k]
                    if x and x:IsA("TextButton") then x.BackgroundColor3 = v and ON or BTN end
                end
                equipamento.grupo=equipamento.grupos[dados.grupoAura] and dados.grupoAura or 1
                equipamento.nome=type(dados.itemAura)=="string" and dados.itemAura or ""
                equipamento.exibir()
                if S.quest then priorizar("quest") end
                avisar("CONFIG CARREGADA")
            else
                avisar("NADA SALVO")
            end
            return
        end
        if not key or S[key] == nil then return end
        if key=="quest" then pendente=nil; limite=0; cancelarRota() end
        if not S[key] and (key == "quest" or S.quest) then priorizar(key) end
        S[key] = not S[key]
        b.BackgroundColor3 = S[key] and ON or BTN
    end)
    return b
end

local function texto(parent, txt)
    uiMenu.indexar(parent,txt)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,-8,0,44); l.BackgroundTransparency = 1
    l.Text = txt; l.Font = Enum.Font.Gotham
    l.TextWrapped = true; l.TextColor3=TEXTO; l.TextSize = 13; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = parent
    return l
end

-- FARM
function uiMenu.secao(p,nome)
    local h=texto(p,nome)
    h.Size=UDim2.new(1,-8,0,29)
    h.Font=Enum.Font.GothamBold
    h.TextColor3=AMARELO
end
local tFarm = novaAba("farm","Farm",1)
local tAura = novaAba("aura","Equipamento",2)
local painelSea=novaAba("acesso","Acesso Seas",3)
local tQuest=novaAba("quest","Raids",4)
local tItem=novaAba("item","Coleta",5)
local tSea=novaAba("sea","Exploração",6)
local tRace=novaAba("race","Raça V4",7)
local treino=novaAba("pvp","PvP",8)
local tStats=novaAba("stats","Status",9)
local tCfg=novaAba("cfg","Ajustes",10)
uiMenu.indexar(tAura,"espada fruta estilo de luta arma de fogo aura dano hp mochila kill aura")
uiMenu.indexar(tFarm,"missao missões quests chefes filtro filtrar chefe pelo nome")
uiMenu.indexar(tStats,"nível beli fragmentos pontos sea raid")
uiMenu.indexar(tItem,"notifier drops baus")
uiMenu.indexar(tQuest,"chip raid")
uiMenu.indexar(tSea,"mar vulcão miragem pesca")
uiMenu.indexar(treino,"treino duelo")
uiMenu.indexar(tCfg,"configuração salvar carregar")
uiMenu.secao(tFarm,"Progresso")
uiMenu.secao(tAura,"Kill Aura • leitura de vida")
uiMenu.secao(tItem,"Itens e baús")
uiMenu.secao(tQuest,"Participação")
uiMenu.secao(painelSea,"Travessia")
uiMenu.secao(tSea,"Pesca")
uiMenu.secao(tRace,"Evolução e destinos")
uiMenu.secao(treino,"Jogadores")
uiMenu.secao(tStats,"Personagem")
uiMenu.secao(tCfg,"Durante a raid")
local statusNPC = texto(tFarm,estadoFarm)
statusNPC.Size=UDim2.new(1,-8,0,66)
-- Indicador visual. A vida do NPC não identifica quem causou a queda.
uiMenu.situacao=texto(tAura,"")
uiMenu.situacao.Size=UDim2.new(1,-8,0,60)
local visorAura=texto(tAura,"")
visorAura.Size=UDim2.new(1,-8,0,62)
visorAura.Visible=false
local leitura={}
local function limparLeitura()
    if leitura.conexao then leitura.conexao:Disconnect() end
    leitura={}
end
local function mostrarLeitura(ok,hum,arma,antes)
    visorAura.Visible=S.aura
    local vermelho=Color3.fromRGB(255,123,115)
    local verde=Color3.fromRGB(107,230,174)
    local function exibir(msg,cor)
        local alvo=hum and hum.Parent
        local nome=alvo and alvo.Name
        visorAura.Text=msg..(nome and string.format("\n%s • %.1f HP",nome,hum.Health) or "")
        visorAura.TextColor3=cor or AMARELO
    end
    if not S.aura or naRaid() or not ok or not hum or not hum.Parent then
        limparLeitura()
        if not S.aura then visorAura.Text=""; return end
        if naRaid() then return exibir("Pausada durante a raid") end
        if not ok then return exibir("Erro na tentativa de ataque",vermelho) end
        return exibir("Medição pausada • sem tentativa")
    end
    local mudou=leitura.alvo~=hum or leitura.arma~=arma
    if not antes then
        if mudou or os.clock()-(leitura.tentativa or 0)>3 then limparLeitura() end
        return exibir("Medição pausada • aguardando equipamento")
    end
    local agora=os.clock()
    if mudou then
        limparLeitura()
        leitura.alvo,leitura.arma,leitura.hp,leitura.inicio=hum,arma,antes,agora
        local atual=leitura
        atual.observar=function(hp)
            if hp<atual.hp then
                atual.queda=atual.hp-hp
                atual.inicio=os.clock()
            end
            atual.hp=hp
        end
        atual.conexao=hum.HealthChanged:Connect(atual.observar)
    end
    leitura.tentativa=agora
    leitura.observar(hum.Health)
    if leitura.hp<=0 then return exibir("NPC sem vida",verde) end
    local tempo=os.clock()-leitura.inicio
    if tempo>=3 then
        return exibir("Sem dano observado há "..math.floor(tempo).." s",vermelho)
    end
    if leitura.queda then
        return exibir(string.format("Vida do NPC caiu %.1f HP",leitura.queda),verde)
    end
    exibir("Verificando a vida do NPC…")
end
botao(tAura, "Kill Aura", "aura")
uiMenu.secao(tAura,"Seleção de equipamento")
local categoriaAura=botao(tAura,"Categoria")
local itemAura=botao(tAura,"Item")
local opcoesAura=painel("Frame",tAura,0,0)
opcoesAura.Visible=false
local detalheAura=texto(tAura,"")
detalheAura.Size=UDim2.new(1,-8,0,58)
local menuEquip={linhas={}}
local function fecharEquip()
    for _,linha in ipairs(menuEquip.linhas) do linha:Destroy() end
    menuEquip.linhas={}
    menuEquip.tipo=nil
    opcoesAura.Visible=false
end
local function nomesAura()
    local nomes,vistos={},{}
    if equipamento.grupo~=1 then
        for _,tool in ipairs(equipamento.lista()) do
            if not vistos[tool.Name] then
                nomes[#nomes+1]=tool.Name
                vistos[tool.Name]=true
            end
        end
    end
    return nomes,vistos
end
local function renderEquip()
    local atual=plr.Character and plr.Character:FindFirstChildOfClass("Tool")
    local nomes,vistos=nomesAura()
    local manual=equipamento.grupo==1
    local escolhido=equipamento.nome
    local ausente=not manual and escolhido~="" and not vistos[escolhido]
    categoriaAura.Text="Categoria • "..equipamento.grupos[equipamento.grupo].."  ▾"
    itemAura.Visible=not manual
    itemAura.Text=(escolhido~="" and escolhido or "Escolher item").."  ("..#nomes..")  ▾"
    itemAura.TextWrapped=true
    local aviso=""
    if ausente then aviso="Item escolhido indisponível"
    elseif not manual and #nomes==0 then aviso="Categoria vazia • confira Todos"
    elseif not manual and escolhido=="" then aviso="Escolha um item na lista"
    elseif not manual and (not atual or atual.Name~=escolhido) then aviso="Seleção diferente do item em uso"
    elseif manual then aviso="Acompanha o equipamento atual"
    else aviso="Item selecionado em uso" end
    detalheAura.Text="Equipado • "..(atual and atual.Name or "Nenhum").."\n"..aviso
    detalheAura.TextColor3=ausente and Color3.fromRGB(255,144,122) or TEXTO
    if not menuEquip.tipo then return end
    local categorias=menuEquip.tipo=="grupo"
    local itens=categorias and equipamento.grupos or nomes
    local assinatura=table.concat(itens,"\n")
    if assinatura==menuEquip.assinatura then return end
    menuEquip.assinatura=assinatura
    for _,linha in ipairs(menuEquip.linhas) do linha:Destroy() end
    menuEquip.linhas={}
    local function linha(txt,ativo,fn)
        local b=botao(opcoesAura,txt,nil,ativo and ON or FUNDO2)
        b.Position=UDim2.fromOffset(0,#menuEquip.linhas*44)
        b.Size=UDim2.new(1,0,0,40)
        b.TextWrapped=true
        b.Activated:Connect(fn)
        table.insert(menuEquip.linhas,b)
    end
    linha("Fechar lista",false,fecharEquip)
    for i,nome in ipairs(itens) do
        local marcado=(categorias and equipamento.grupo==i) or (not categorias and nome==escolhido)
        linha((marcado and "✓  " or "")..nome,marcado,function()
            if categorias then
                if equipamento.grupo~=i then equipamento.nome="" end
                equipamento.grupo=i
            else
                equipamento.nome=nome
            end
            equipamento.exibir()
        end)
    end
    opcoesAura.Size=UDim2.new(1,-8,0,#menuEquip.linhas*44)
    opcoesAura.Visible=true
end
function equipamento.exibir()
    fecharEquip()
    limparLeitura()
    renderEquip()
end
local function abrirEquip(tipo)
    local repetir=menuEquip.tipo==tipo
    fecharEquip()
    if repetir then return end
    menuEquip.tipo=tipo
    menuEquip.assinatura=nil
    renderEquip()
end
categoriaAura.Activated:Connect(function() abrirEquip("grupo") end)
itemAura.Activated:Connect(function() abrirEquip("item") end)
equipamento.exibir()
local navegar=botao(painelSea,"Viajar entre ilhas")
indicador(navegar,function() return viagem.ativa end)
navegar.Activated:Connect(function()
    viagem.ativa=not viagem.ativa
    cancelarRota()
end)
local acesso=botao(painelSea,"Desbloquear Seas")
indicador(acesso,function() return historia.ativa end)
acesso.Activated:Connect(function()
    historia.ativa=not historia.ativa
    cancelarRota()
end)
uiMenu.secao(painelSea,"Trevor • entrega opcional")
local pagar=botao(painelSea,"Entregar 1 Quake")
indicador(pagar,function() return entrega.ativa end)
pagar.Activated:Connect(function()
    if entrega.usada then avisar("Entrega já tentada"); return end
    entrega.ativa=not entrega.ativa
    if not entrega.ativa then cancelarRota() end
end)
texto(painelSea,"Ao ativar, você autoriza consumir uma Quake física no Trevor.")
texto(painelSea,"Procura Quake no chão ou na mochila. Guarde outras frutas.")
uiMenu.secao(painelSea,"Roteiro e requisitos")
local resumo=texto(painelSea,"Ative Auto Farm Level na aba Farm.")
resumo.Size=UDim2.new(1,-8,0,90)
local anteriorSea=botao(painelSea,"Voltar uma etapa")
local proximaSea=botao(painelSea,"Já concluí esta etapa")
local reinicioSea=botao(painelSea,"Reiniciar roteiro")
anteriorSea.Activated:Connect(function() definirEtapa(historia.indice-1) end)
proximaSea.Activated:Connect(function() definirEtapa(historia.indice+1) end)
reinicioSea.Activated:Connect(function() definirEtapa(1) end)
texto(painelSea,"Os botões ajustam o roteiro local. O jogo valida cada requisito.")
texto(painelSea,"Sea 2 • Nível 700, detetive, chave, Ice Admiral e capitão.")
texto(painelSea,"Sea 3 • Nível 1500, Bartilo, Coliseu, Don Swan, rei e rip_indra.")
texto(painelSea,"Runas do Coliseu • Y ∞ C S M F N B")
task.spawn(function()
    while sg.Parent do
        local lista=etapas[historia.sea]
        if lista then
            resumo.Text="Sea "..(historia.sea+1).." • "..historia.indice.."/"..#lista.." • "..lista[historia.indice][2].."\n"..statusNPC.Text
        else
            resumo.Text="Ative Auto Farm Level e Desbloquear Seas. Início no nível 700 ou 1500."
        end
        anteriorSea.Visible=lista~=nil and historia.indice>1
        proximaSea.Visible=lista~=nil and historia.indice<#lista
        reinicioSea.Visible=lista~=nil
        task.wait(0.35)
    end
end)

local modos={"Missões comuns","Comuns + chefes próximos","Só chefes por nível"}
local seletor=botao(tFarm,modos[modo])
seletor.Activated:Connect(function()
    modo=modo%#modos+1
    seletor.Text=modos[modo]
end)
local bQuest = botao(tFarm, "Auto Farm Level", "quest")
botao(tItem,"Auto Baú", "chest")
botao(tFarm,"TP: NPC de Quest", "questnpc")
uiMenu.secao(tFarm,"Treino e chefes")
botao(tFarm, "Auto Mastery", "mastery")
botao(tFarm, "Fast Attack", "fast")
botao(tFarm, "Auto Boss", "boss")
botao(tFarm, "Auto Haki", "haki")
botao(tQuest,"Auto Raid", "raid")

local box = Instance.new("TextBox")
box.Size = UDim2.new(1,-8,0,42); box.BackgroundColor3 = Color3.fromRGB(26,29,38)
box.PlaceholderText = "Filtrar chefe pelo nome"
box.Text = ""; box.TextColor3 = TEXTO; box.Font = Enum.Font.Gotham
box.TextSize = 14; box.ClearTextOnFocus = false; box.Parent = tFarm
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
botoes.filtro = box
box.FocusLost:Connect(function() filtro = box.Text end)

local CHIPS = {"Flame","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Magma","Quake","Buddha","Rumble","Pain","Blizzard","Gravity","Dough","Shadow","Venom","Control","Spirit","Dragon","Leopard","Kitsune","Gas","T-Rex","Mammoth"}
local idx = 1
local bChip = botao(tQuest,"Chip: " .. chip, "chip", Color3.fromRGB(60,52,18))
bChip.Activated:Connect(function()
    idx = idx % #CHIPS + 1
    chip = CHIPS[idx]
    bChip.Text = "Chip: " .. chip
end)

local bMaster = botao(tItem,"Ativar coleta", nil, Color3.fromRGB(107,85,11))
local PEGA = {"chest","fruit","drop","notifier","esp"}
bMaster.Activated:Connect(function()
    S.quest = false
    for _, k in ipairs(PEGA) do S[k] = true end
    for _, k in ipairs(PEGA) do local b = botoes[k]; if b then b.BackgroundColor3 = ON end end
    avisar("COLETA ATIVADA")
end)

-- QUEST
uiMenu.secao(tQuest,"Destinos")
botao(treino,"Auto Bounty", "bounty")
botao(tQuest, "TP: Raid", "raidtp", Color3.fromRGB(50,44,80))
botoes.raidtp.Activated:Connect(function() local p = lobbyRaid(); if p then tp(p) end end)
botao(tQuest, "Sair da Raid", "sair", Color3.fromRGB(70,40,40))

uiMenu.secao(treino,"Treino de duelos")
local placar = texto(treino,"")
placar.Size = UDim2.new(1,-8,0,86)
placar.TextSize = 16
local iniciar = botao(treino,"Iniciar duelo")
local pausa = botao(treino,"Pausar")
local fim = botao(treino,"Finalizar e contar duelo")
local cancelar = botao(treino,"Cancelar duelo")
local limpar = botao(treino,"Zerar histórico")
local anterior = texto(treino,"")
texto(treino,"Contagem manual nesta sessão. O treino não ativa o PvP do jogo.")
local inicio,acumulado,total,ultimo,abertoDuelo = nil,0,0,0,false
local function tempo(t)
    return string.format("%02d:%02d.%d",math.floor(t/60),math.floor(t)%60,math.floor(t*10)%10)
end
local function duracao()
    return acumulado + (inicio and os.clock()-inicio or 0)
end
local function renderTreino()
    placar.Text = (inicio and "EM DUELO" or abertoDuelo and "PAUSADO" or "PRONTO").."   "..tempo(duracao()).."\nDuelos concluídos: "..total
    anterior.Text = total>0 and ("Último duelo: "..tempo(ultimo)) or "Nenhum duelo concluído"
    pausa.Text = abertoDuelo and not inicio and "Continuar" or "Pausar"
    iniciar.Visible = not abertoDuelo
    limpar.Visible = not abertoDuelo and total>0
    pausa.Visible,fim.Visible,cancelar.Visible = abertoDuelo,abertoDuelo,abertoDuelo
end
iniciar.Activated:Connect(function()
    if abertoDuelo then return end
    abertoDuelo,inicio,acumulado=true,os.clock(),0
    renderTreino()
end)
pausa.Activated:Connect(function()
    if not abertoDuelo then return end
    if inicio then acumulado=duracao(); inicio=nil else inicio=os.clock() end
    renderTreino()
end)
local function encerrar(contar)
    if not abertoDuelo then return end
    if contar then total,ultimo=total+1,duracao() end
    abertoDuelo,inicio,acumulado=false,nil,0
    renderTreino()
end
fim.Activated:Connect(function() encerrar(true) end)
cancelar.Activated:Connect(function() encerrar(false) end)
limpar.Activated:Connect(function()
    if not abertoDuelo then total,ultimo=0,0; renderTreino() end
end)
renderTreino()
task.spawn(function()
    while sg.Parent do
        if treino.Visible and inicio then renderTreino() end
        task.wait(0.1)
    end
end)

-- ITEM

botao(tItem, "Auto Coletar Drop", "drop")
botao(tItem, "Auto Coletar Fruta", "fruit")
botao(tItem, "Aviso de fruta", "notifier")
texto(tItem, "Drops são itens deixados por chefes.")

-- FRUTA
uiMenu.secao(tItem,"Localização")
botao(tItem, "ESP Fruta/Baú", "esp")
botao(tItem, "TP: Fruta mais próxima", "tpfruta", Color3.fromRGB(50,70,40))
botoes.tpfruta.Activated:Connect(function()
    local l = frutas(); maisPerto(l)
    local a = l[1]; if a then tp(a.Position) else avisar("NENHUMA FRUTA") end
end)

-- FISH

botao(tSea, "Auto Pesca", "fish")
botao(tSea, "TP: Ponto de Pesca", "fishpt", Color3.fromRGB(40,60,70))
botoes.fishpt.Activated:Connect(function()
    if not tpNome("fish") and not tpNome("pier") then avisar("PONTO NÃO ENCONTRADO") end
end)
texto(tSea, "É preciso ter uma vara equipada ou na mochila.")

-- RACE

botao(tRace, "Auto Race V4", "race")
botao(tRace, "TP: Temple of Time", "temple", Color3.fromRGB(60,50,80))
botoes.temple.Activated:Connect(function()
    if not tpNome("temple") then avisar("TEMPLE NÃO ENCONTRADO") end
end)
botao(tRace, "TP: Trial", "trial", Color3.fromRGB(60,50,80))
botoes.trial.Activated:Connect(function()
    if not tpNome("trial") then avisar("TRIAL NÃO ENCONTRADA") end
end)
texto(tRace, "Essa opção usa o Fast Attack.")

-- SEA
uiMenu.secao(tSea,"Eventos marítimos")
botao(tSea, "Auto Sea Beast", "beast")
texto(tSea, "Sea Beast, Terror Shark, Leviathan, Hydra")

-- MIRAGE
uiMenu.secao(tSea,"Ilhas e destinos")
botao(tSea, "TP: Mirage Island", "mirage", Color3.fromRGB(50,44,80))
botoes.mirage.Activated:Connect(function()
    if not tpNome("mirage") then avisar("MIRAGE NÃO ENCONTRADA") end
end)
botao(tSea, "TP: Castle on the Sea", "castle", Color3.fromRGB(50,44,80))
botoes.castle.Activated:Connect(function()
    if not tpNome("castle") then avisar("CASTLE NÃO ENCONTRADA") end
end)

-- VOLC
uiMenu.secao(tSea,"Vulcão")
botao(tSea, "TP: Vulcão", "volc", Color3.fromRGB(80,45,25))
botoes.volc.Activated:Connect(function()
    if not tpNome("volcano") then avisar("VULCÃO NÃO ENCONTRADO") end
end)
botao(tSea, "Auto Evento Vulcão", "beast2", Color3.fromRGB(80,45,25))
botoes.beast2.Activated:Connect(function()
    if not S.beast then S.quest = false end
    S.beast = not S.beast
    botoes.beast2.BackgroundColor3 = S.beast and ON or Color3.fromRGB(80,45,25)
    botoes.beast.BackgroundColor3 = S.beast and ON or BTN
end)

-- STATS

local lblStats = Instance.new("TextLabel")
lblStats.Size = UDim2.new(1,-8,0,140); lblStats.BackgroundColor3 = Color3.fromRGB(26,29,38)
lblStats.Text = "carregando..."; lblStats.TextColor3 = AMARELO
lblStats.Font = Enum.Font.Code; lblStats.TextSize = 15
lblStats.TextXAlignment = Enum.TextXAlignment.Left
lblStats.TextYAlignment = Enum.TextYAlignment.Top
lblStats.Parent = tStats
Instance.new("UICorner", lblStats).CornerRadius = UDim.new(0, 8)
local padS = Instance.new("UIPadding", lblStats)
padS.PaddingLeft = UDim.new(0,8); padS.PaddingTop = UDim.new(0,6)
botao(tStats, "ESP Player", "espPlayer")

task.spawn(function()
    while sg.Parent and task.wait(1) do
        local d = plr:FindFirstChild("Data")
        local function val(k)
            local x = d and d:FindFirstChild(k)
            return x and x.Value or 0
        end
        lblStats.Text = string.format(
            "Nível: %s\nBeli: %s\nFragmentos: %s\nPontos: %s\nSea: %s\nRaid: %s",
            tostring(val("Level")), tostring(val("Beli")), tostring(val("Fragment")),
            tostring(val("StatPoints")), tostring(val("Sea")), emRaid and "ATIVA" or "não"
        )
    end
end)

-- CFG

local bTravar = botao(tCfg, "Travar TP na raid", nil, ON)
local bPausar = botao(tCfg, "Pausar coleta na raid", nil, ON)
uiMenu.secao(tCfg,"Preferências")
botao(tCfg, "Salvar config", "salvar")
botao(tCfg, "Carregar config", "carregar")
botao(main,"Parar tudo","off",Color3.fromRGB(131,43,54))
botoes.off.Size=UDim2.fromOffset(126,36)
botoes.off.Position=UDim2.new(1,-140,1,-46)
botoes.off.Font=Enum.Font.GothamBold
texto(tCfg,"F1 abre ou fecha o painel. Arraste pelo título para mover.")
texto(tCfg,"A busca filtra as abas pelo nome das opções.")

indicador(bTravar,function() return travarTp end)
indicador(bPausar,function() return pausarColeta end)
bTravar.Activated:Connect(function() travarTp = not travarTp end)
bPausar.Activated:Connect(function() pausarColeta = not pausarColeta end)
local aviso = 0
function avisar(txt)
    aviso = aviso+1
    local id = aviso
    titulo.Text = txt
    task.delay(2,function()
        if aviso == id and titulo.Parent then titulo.Text = "BANANA   /   9.6" end
    end)
end
menu.Activated:Connect(function() navegando = not navegando; ajustarHUD() end)
min.Activated:Connect(function()
    minimizado = not minimizado
    min.Text = minimizado and "+" or "−"
    ajustarHUD()
end)
area:GetPropertyChangedSignal("AbsoluteSize"):Connect(ajustarHUD)
local toque,origem,ax,ay
titulo.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        toque,origem,ax,ay = i,i.Position,x,y
    end
end)
local conexoes = {
    input.InputChanged:Connect(function(i)
        if toque and (i == toque or (toque.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement)) then
            local delta = i.Position-origem
            x,y = ax+delta.X,ay+delta.Y
            ajustarHUD()
        end
    end),
    input.InputEnded:Connect(function(i)
        if i == toque or i.UserInputType == Enum.UserInputType.MouseButton1 then toque=nil end
    end),
    input.InputBegan:Connect(function(i,g)
        if not g and i.KeyCode == Enum.KeyCode.F1 then
            toque=nil
            main.Visible = not main.Visible
        end
    end)
}
sg.Destroying:Connect(function()
    limparLeitura()
    encerrado=true
    S.quest=false
    cancelarRota()
    for _,c in ipairs(conexoes) do c:Disconnect() end
end)
mostrar("farm")
atualizar()
task.spawn(function()
    while sg.Parent do
        atualizar()
        if main.Visible and tAura.Visible and conteudo.Visible then
            uiMenu.situacao.Text=S.aura and statusNPC.Text or "Escolha uma categoria e um item abaixo."
            renderEquip()
        end
        local raid = naRaid()
        bQuest.Interactable = not raid
        bQuest.Text = raid and "Farm bloqueado" or "Auto Farm Level"
        bQuest.TextTransparency = raid and 0.45 or 0
        local bloqueado = tpBloqueado()
        for _,k in ipairs({"raidtp","mirage","castle","volc","fishpt","temple","trial"}) do
            botoes[k].Interactable = not bloqueado
            botoes[k].TextTransparency = bloqueado and 0.45 or 0
        end
        task.wait(0.2)
    end
end)

task.spawn(function()
    while sg.Parent do
        if not S.quest or naRaid() then frear() end
        if (S.aura or S.quest) and not naRaid() then
            local ok,msg,hum,arma,antes = pcall(passoNPC)
            if not sg.Parent then break end
            mostrarLeitura(ok,hum,arma,antes)
            if not ok then
                cancelarRota()
                warn("HUD NPC: ", msg)
            end
            statusNPC.Text = ok and msg or "Erro no controle de NPC. Veja o console."
        else
            pararPassos()
            mostrarLeitura(true)
            statusNPC.Text = S.quest and "Farm pausado durante a raid" or (S.aura and "Raid em andamento" or estadoFarm)
        end
        task.wait(S.fast and 0.2 or 0.4)
    end
    pararPassos()
end)
