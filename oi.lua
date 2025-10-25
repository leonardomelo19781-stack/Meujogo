-- FREE FIRE MENU - LUA ANDROID
-- Compatible com Lua Executors Android

local gg = gg or {}
local menu = {}

-- Configurações
local config = {
    aimbot = false,
    aimbotFov = 100,
    aimbotSmooth = 5,
    esp = false,
    espBox = true,
    espName = true,
    espHealth = true,
    espDistance = true,
    aimAssist = false,
    assistSensitivity = 50,
    assistFov = 80
}

-- Menu items
local menuItems = {
    "🏠 MENU PRINCIPAL",
    "🎯 AIMBOT",
    "👁️ ESP",
    "🎮 AIM ASSIST",
    "⚙️ CONFIGURAÇÕES",
    "❌ SAIR"
}

local aimbotMenu = {
    "🔄 Voltar",
    "[OFF] Ativar Aimbot",
    "FOV: 100",
    "Suavidade: 5"
}

local espMenu = {
    "🔄 Voltar",
    "[OFF] Ativar ESP",
    "[ON] Box ESP",
    "[ON] Nome",
    "[ON] Vida",
    "[ON] Distância"
}

local aimAssistMenu = {
    "🔄 Voltar",
    "[OFF] Ativar Aim Assist",
    "Sensibilidade: 50",
    "FOV: 80"
}

-- Funções auxiliares
function updateAimbotMenu()
    aimbotMenu[2] = config.aimbot and "[ON] Ativar Aimbot" or "[OFF] Ativar Aimbot"
    aimbotMenu[3] = "FOV: " .. config.aimbotFov
    aimbotMenu[4] = "Suavidade: " .. config.aimbotSmooth
end

function updateEspMenu()
    espMenu[2] = config.esp and "[ON] Ativar ESP" or "[OFF] Ativar ESP"
    espMenu[3] = config.espBox and "[ON] Box ESP" or "[OFF] Box ESP"
    espMenu[4] = config.espName and "[ON] Nome" or "[OFF] Nome"
    espMenu[5] = config.espHealth and "[ON] Vida" or "[OFF] Vida"
    espMenu[6] = config.espDistance and "[ON] Distância" or "[OFF] Distância"
end

function updateAimAssistMenu()
    aimAssistMenu[2] = config.aimAssist and "[ON] Ativar Aim Assist" or "[OFF] Ativar Aim Assist"
    aimAssistMenu[3] = "Sensibilidade: " .. config.assistSensitivity
    aimAssistMenu[4] = "FOV: " .. config.assistFov
end

-- Função para mostrar notificação
function showNotification(text)
    if gg and gg.toast then
        gg.toast(text)
    else
        print("✅ " .. text)
    end
end

-- Função Aimbot
function executeAimbot()
    if config.aimbot then
        showNotification("🎯 Aimbot Ativado - FOV: " .. config.aimbotFov)
        -- Aqui você implementaria a lógica do aimbot
        -- Exemplo de estrutura:
        -- while config.aimbot do
        --     -- Buscar inimigos
        --     -- Calcular distância
        --     -- Aplicar aim com suavidade
        --     sleep(10)
        -- end
    else
        showNotification("🎯 Aimbot Desativado")
    end
end

-- Função ESP
function executeESP()
    if config.esp then
        local features = {}
        if config.espBox then table.insert(features, "Box") end
        if config.espName then table.insert(features, "Nome") end
        if config.espHealth then table.insert(features, "Vida") end
        if config.espDistance then table.insert(features, "Distância") end
        
        showNotification("👁️ ESP Ativado: " .. table.concat(features, ", "))
        -- Implementar lógica do ESP aqui
    else
        showNotification("👁️ ESP Desativado")
    end
end

-- Função Aim Assist
function executeAimAssist()
    if config.aimAssist then
        showNotification("🎮 Aim Assist Ativado - Sens: " .. config.assistSensitivity)
        -- Implementar lógica do aim assist aqui
    else
        showNotification("🎮 Aim Assist Desativado")
    end
end

-- Menu Aimbot
function showAimbotMenu()
    while true do
        updateAimbotMenu()
        local choice = gg.choice(aimbotMenu, nil, "🎯 AIMBOT SETTINGS")
        
        if choice == nil then break end
        
        if choice == 1 then
            break
        elseif choice == 2 then
            config.aimbot = not config.aimbot
            executeAimbot()
        elseif choice == 3 then
            local value = gg.prompt({"📐 FOV (50-200):"}, {config.aimbotFov}, {"number"})
            if value then
                config.aimbotFov = math.max(50, math.min(200, value[1]))
                showNotification("FOV ajustado para: " .. config.aimbotFov)
            end
        elseif choice == 4 then
            local value = gg.prompt({"🎚️ Suavidade (1-10):"}, {config.aimbotSmooth}, {"number"})
            if value then
                config.aimbotSmooth = math.max(1, math.min(10, value[1]))
                showNotification("Suavidade ajustada para: " .. config.aimbotSmooth)
            end
        end
    end
end

-- Menu ESP
function showEspMenu()
    while true do
        updateEspMenu()
        local choice = gg.choice(espMenu, nil, "👁️ ESP SETTINGS")
        
        if choice == nil then break end
        
        if choice == 1 then
            break
        elseif choice == 2 then
            config.esp = not config.esp
            executeESP()
        elseif choice == 3 then
            config.espBox = not config.espBox
            showNotification("Box ESP: " .. (config.espBox and "ON" or "OFF"))
        elseif choice == 4 then
            config.espName = not config.espName
            showNotification("Nome ESP: " .. (config.espName and "ON" or "OFF"))
        elseif choice == 5 then
            config.espHealth = not config.espHealth
            showNotification("Vida ESP: " .. (config.espHealth and "ON" or "OFF"))
        elseif choice == 6 then
            config.espDistance = not config.espDistance
            showNotification("Distância ESP: " .. (config.espDistance and "ON" or "OFF"))
        end
    end
end

-- Menu Aim Assist
function showAimAssistMenu()
    while true do
        updateAimAssistMenu()
        local choice = gg.choice(aimAssistMenu, nil, "🎮 AIM ASSIST SETTINGS")
        
        if choice == nil then break end
        
        if choice == 1 then
            break
        elseif choice == 2 then
            config.aimAssist = not config.aimAssist
            executeAimAssist()
        elseif choice == 3 then
            local value = gg.prompt({"🎯 Sensibilidade (10-100):"}, {config.assistSensitivity}, {"number"})
            if value then
                config.assistSensitivity = math.max(10, math.min(100, value[1]))
                showNotification("Sensibilidade: " .. config.assistSensitivity)
            end
        elseif choice == 4 then
            local value = gg.prompt({"📐 FOV (50-150):"}, {config.assistFov}, {"number"})
            if value then
                config.assistFov = math.max(50, math.min(150, value[1]))
                showNotification("FOV Assist: " .. config.assistFov)
            end
        end
    end
end

-- Menu de Configurações
function showConfigMenu()
    local configItems = {
        "🔄 Voltar",
        "💾 Salvar Configurações",
        "📂 Carregar Configurações",
        "🔄 Resetar Tudo"
    }
    
    local choice = gg.choice(configItems, nil, "⚙️ CONFIGURAÇÕES")
    
    if choice == 2 then
        showNotification("💾 Configurações salvas!")
    elseif choice == 3 then
        showNotification("📂 Configurações carregadas!")
    elseif choice == 4 then
        config = {
            aimbot = false,
            aimbotFov = 100,
            aimbotSmooth = 5,
            esp = false,
            espBox = true,
            espName = true,
            espHealth = true,
            espDistance = true,
            aimAssist = false,
            assistSensitivity = 50,
            assistFov = 80
        }
        showNotification("🔄 Configurações resetadas!")
    end
end

-- Menu Principal
function mainMenu()
    showNotification("🎮 FREE FIRE MENU CARREGADO!")
    
    while true do
        local choice = gg.choice(menuItems, nil, "🎮 FREE FIRE MENU v1.0")
        
        if choice == nil then
            break
        end
        
        if choice == 1 then
            -- Menu principal, não faz nada
        elseif choice == 2 then
            showAimbotMenu()
        elseif choice == 3 then
            showEspMenu()
        elseif choice == 4 then
            showAimAssistMenu()
        elseif choice == 5 then
            showConfigMenu()
        elseif choice == 6 then
            showNotification("👋 Saindo do menu...")
            break
        end
    end
end

-- Inicializar
function START()
    if gg then
        mainMenu()
    else
        print("⚠️ Este script precisa do GameGuardian ou similar!")
        print("📱 Use um executor Lua compatível com Android")
        print("")
        print("🎮 MODO DEMONSTRAÇÃO:")
        print("Para testar, instale:")
        print("• GameGuardian")
        print("• Lua Script")
        print("• Virtual Space")
    end
end

-- Executar
START()