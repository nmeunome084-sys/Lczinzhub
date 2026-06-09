local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🎯 LCZIN HUB | Arena de Pistolas",
   LoadingTitle = "Carregando LCZIN HUB...",
   LoadingSubtitle = "By LCZIN",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "LCZINHubConfig",
      FileName = "ConfiguracaoPrincipal"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

-- ABAS
local TabCombat = Window:CreateTab("🎯 Aimbot", 4430654846)
local TabHitbox = Window:CreateTab("🔥 Hitbox", 4430654846)

-- VARIÁVEIS DO AIMBOT
_G.AimbotAtivo = true
_G.AimbotBotao = Enum.UserInputType.MouseButton2
_G.MiraAlvo = "Cabeça"
_G.Suavidade = 1
_G.DistanciaMaxima = 500
_G.ApenasVisivel = true

Rayfield:Notify({
   Title = "✅ LCZIN HUB Ativado!",
   Content = "Aimbot e Hitbox prontos!",
   Duration = 4,
   Image = 4430654846,
})

-- ✅ ABA DO AIMBOT
TabCombat:CreateSection("CONFIGURAÇÕES DO AIMBOT")

TabCombat:CreateToggle({
   Name = "Ativar/Desativar Aimbot",
   CurrentValue = true,
   Flag = "ToggleAimbot",
   Callback = function(Value)
      _G.AimbotAtivo = Value
   end,
})

TabCombat:CreateDropdown({
   Name = "Mirar em:",
   Options = {"Cabeça", "Peito", "Torso"},
   CurrentOption = "Cabeça",
   Flag = "DropdownMira",
   Callback = function(Value)
      _G.MiraAlvo = Value
   end,
})

TabCombat:CreateSlider({
   Name = "Suavidade da Mira",
   Range = {1, 10},
   Increment = 1,
   Suffix = "Nível",
   CurrentValue = 1,
   Flag = "SliderSuavidade",
   Callback = function(Value)
      _G.Suavidade = Value
   end,
})

TabCombat:CreateSlider({
   Name = "Distância Máxima",
   Range = {50, 1000},
   Increment = 50,
   Suffix = "Studs",
   CurrentValue = 500,
   Flag = "SliderDistancia",
   Callback = function(Value)
      _G.DistanciaMaxima = Value
   end,
})

TabCombat:CreateToggle({
   Name = "Apenas Inimigos Visíveis",
   CurrentValue = true,
   Flag = "ToggleVisivel",
   Callback = function(Value)
      _G.ApenasVisivel = Value
   end,
})

-- SISTEMA DO AIMBOT
spawn(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local Camera = workspace.CurrentCamera
    local UIS = game:GetService("UserInputService")

    while true do
        task.wait()
        if _G.AimbotAtivo and UIS:IsMouseButtonPressed(_G.AimbotBotao) then
            
            local MelhorAlvo = nil
            local MenorDistancia = math.huge

            for _, Jogador in pairs(Players:GetPlayers()) do
                if Jogador ~= LocalPlayer and Jogador.Character then
                    local Humanoide = Jogador.Character:FindFirstChildWhichIsA("Humanoid")
                    local HRP = Jogador.Character:FindFirstChild("HumanoidRootPart")
                    
                    if Humanoide and HRP and Humanoide.Health > 0 then
                        local ParteAlvo
                        if _G.MiraAlvo == "Cabeça" then
                            ParteAlvo = Jogador.Character:FindFirstChild("Head")
                        elseif _G.MiraAlvo == "Peito" then
                            ParteAlvo = Jogador.Character:FindFirstChild("UpperTorso") or Jogador.Character:FindFirstChild("Torso")
                        else
                            ParteAlvo = HRP
                        end

                        if ParteAlvo then
                            local PosTela, Visivel = Camera:WorldToScreenPoint(ParteAlvo.Position)
                            local DistanciaReal = (Camera.CFrame.Position - HRP.Position).Magnitude

                            if DistanciaReal <= _G.DistanciaMaxima and (Visivel or not _G.ApenasVisivel) then
                                local PosMouse = LocalPlayer:GetMouse()
                                local DistanciaDaTela = (Vector2.new(PosMouse.X, PosMouse.Y) - Vector2.new(PosTela.X, PosTela.Y)).Magnitude

                                if DistanciaDaTela < MenorDistancia then
                                    MenorDistancia = DistanciaDaTela
                                    MelhorAlvo = ParteAlvo
                                end
                            end
                        end
                    end
                end
            end

            if MelhorAlvo then
                local PosAtual = Camera.CFrame.Position
                local NovaPos = CFrame.new(PosAtual, MelhorAlvo.Position)
                Camera.CFrame = Camera.CFrame:Lerp(NovaPos, 1 / _G.Suavidade)
            end
        end
    end
end)

-- ✅ ABA DA HITBOX
_G.HitboxAtivo = true
_G.HitboxTamanho = 50

TabHitbox:CreateSection("HITBOX GIGANTE")

TabHitbox:CreateToggle({
   Name = "Ativar/Desativar Hitbox",
   CurrentValue = true,
   Flag = "ToggleHitbox",
   Callback = function(Value)
      _G.HitboxAtivo = Value
   end,
})

TabHitbox:CreateSlider({
   Name = "Tamanho da Hitbox",
   Range = {2, 150},
   Increment = 1,
   Suffix = "Tamanho",
   CurrentValue = 50,
   Flag = "SliderHitbox",
   Callback = function(Value)
      _G.HitboxTamanho = Value
   end,
})

-- LOOP DA HITBOX
spawn(function()
   local Players = game:GetService("Players")
   local LocalPlayer = Players.LocalPlayer

   while true do
      task.wait(0.2)
      
      for _, player in pairs(Players:GetPlayers()) do
         if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            
            if _G.HitboxAtivo then
               hrp.Size = Vector3.new(_G.HitboxTamanho, _G.HitboxTamanho, _G.HitboxTamanho)
               hrp.Transparency = 0.7
               hrp.BrickColor = BrickColor.new("Bright red")
               hrp.Material = Enum.Material.Neon
               hrp.CanCollide = false
               hrp.CastShadow = false
            else
               hrp.Size = Vector3.new(2, 2, 1)
               hrp.Transparency = 1
               hrp.CanCollide = true
               hrp.BrickColor = BrickColor.new("Medium stone grey")
               hrp.Material = Enum.Material.Plastic
            end
         end
      end
   end
end)
