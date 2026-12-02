regras-da-sala
-- name: Regras da Sala
-- description: Mostra as regras ao entrar e libera o comando /regras

local regras = {
    "=== REGRAS DA SALA ===",
    "1. Se voce tem mais de 10 anos, pode fazer qualquer coisa, menos fazer cheats.",
    "2. Se voce tem menos de 10 anos, pode fazer qualquer coisa.",
    "3. Se voce tambem e meu amigo, pode fazer qualquer coisa, qualquer coisa mesmo!",
    "4. Se voce nao e autista, pode fazer qualquer coisa, menos usar as minhas skins (Ex: Rick, Coo and Kine).",
    "5. Se voce e autista igual eu, pode fazer todas as coisas que quiser: fazer trapaca, ser meu amigo, aparecer no clipe, usar mods/jogos e tambem usar as minhas skins!"
}

local aviso_mostrado = false

-- Mostra as regras no chat
local function mostrar_regras_no_chat()
    for i, linha in ipairs(regras) do
        if i == 1 then
            djui_chat_message_create("\\#FFD700\\" .. linha) -- Titulo em dourado
        elseif i == 4 then
            djui_chat_message_create("\\#55FF55\\" .. linha) -- Regra 3 em verde
        elseif i == 5 then
            djui_chat_message_create("\\#55FFFF\\" .. linha) -- Regra 4 em azul claro
        elseif i == 6 then
            djui_chat_message_create("\\#FF77FF\\" .. linha) -- Regra 5 em lilas claro
        else
            djui_chat_message_create("\\#FFFFFF\\" .. linha) -- Regras 1 e 2 em branco
        end
    end
    return true
end

-- Mostra o aviso assim que alguem entra na sala
local function on_player_connected(m)
    if m.playerIndex == 0 and not aviso_mostrado then
        aviso_mostrado = true
        djui_popup_create("Bem-vindo! Leia as regras no chat ou digite /regras.", 3)
        mostrar_regras_no_chat()
    end
end

hook_chat_command("regras", "- Mostra as regras da sala", mostrar_regras_no_chat)
hook_event(HOOK_ON_PLAYER_CONNECTED, on_player_connected)
