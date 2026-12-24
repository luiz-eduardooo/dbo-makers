-- Up de maker (Goku, Zamasu ou C18), 100% afk, varias hunts por level e varias cidades.
-- Liga o botao "Up AFK". "Modo leve" baixa o FPS pra rodar muitos chars no mesmo PC.
setDefaultTab("Main")

Up = {}

-- hunts: geradas pelo gera_up20.py. lv = level de entrada, n = bichos na volta
local HUNTS = {
  {id = "1_A_0", lv = 1, cidade = nil, n = 6, nome = "Android (Earth)"},
  {id = "1_A_1", lv = 1, cidade = nil, n = 10, nome = "Assassin (Earth)"},
  {id = "8_W_2", lv = 8, cidade = nil, n = 68, nome = "Wolf (Earth)"},
  {id = "8_S_3", lv = 8, cidade = nil, n = 81, nome = "Swampper (Earth)"},
  {id = "8_S_4", lv = 8, cidade = nil, n = 76, nome = "Swampper (Earth)"},
  {id = "8_BS_6", lv = 8, cidade = nil, n = 23, nome = "Bandit Swordman (Earth)"},
  {id = "8_S_7", lv = 8, cidade = nil, n = 53, nome = "Snake (Earth)"},
  {id = "22_AW_8", lv = 22, cidade = nil, n = 81, nome = "Android Warrior (Earth)"},
  {id = "22_T_9", lv = 22, cidade = nil, n = 10, nome = "Terminator (Earth)"},
  {id = "22_D_10", lv = 22, cidade = nil, n = 8, nome = "Destroyer (Earth)"},
  {id = "30_N_11", lv = 30, cidade = "Namek", n = 45, nome = "Namekjin (Namek)"},
  {id = "30_N_12", lv = 30, cidade = "Namek", n = 58, nome = "Namekjin (Namek)"},
  {id = "30_N_13", lv = 30, cidade = "Namek", n = 35, nome = "Namekjin (Namek)"},
  {id = "40_PF_14", lv = 40, cidade = nil, n = 53, nome = "Poison Fly (Earth)"},
  {id = "40_PF_15", lv = 40, cidade = nil, n = 39, nome = "Poison Fly (Earth)"},
  {id = "40_PF_16", lv = 40, cidade = nil, n = 46, nome = "Poison Fly (Earth)"},
  {id = "40_A_17", lv = 40, cidade = nil, n = 28, nome = "Acqua (Earth)"},
  {id = "67_T_18", lv = 67, cidade = "Tsufur", n = 59, nome = "Tsuful (Tsufur)"},
  {id = "67_S_19", lv = 67, cidade = "Premia", n = 45, nome = "Scorpion (Premia)"},
  {id = "67_C_20", lv = 67, cidade = nil, n = 12, nome = "Crusader (Earth)"},
  {id = "67_S_21", lv = 67, cidade = nil, n = 23, nome = "Scorpion (Earth)"},
  {id = "75_FB_22", lv = 75, cidade = nil, n = 47, nome = "Fat Boo (Earth)"},
  {id = "90_B_23", lv = 90, cidade = "Tsufur", n = 55, nome = "Baby (Tsufur)"},
  {id = "90_B_24", lv = 90, cidade = "Tsufur", n = 58, nome = "Baby (Tsufur)"},
  {id = "90_PO_25", lv = 90, cidade = "Vegeta", n = 22, nome = "Prince Oozaru (Vegeta)"},
  {id = "100_FE_26", lv = 100, cidade = nil, n = 8, nome = "Fire Elemental (Earth)"},
  {id = "105_CJ_27", lv = 105, cidade = nil, n = 14, nome = "Cell Jr (Earth)"},
  {id = "140_Y_28", lv = 140, cidade = "Zelta", n = 29, nome = "Yakon (Zelta)"},
  {id = "150_DM_29", lv = 150, cidade = "Tsufur", n = 34, nome = "Different Machine (Tsufur)"},
  {id = "150_GSM_30", lv = 150, cidade = "Ruudo", n = 22, nome = "Gohan SSJ2 MVP (Ruudo)"},
  {id = "180_IE_31", lv = 180, cidade = "Snowtron", n = 27, nome = "Ice Elemental (Snowtron)"},
  {id = "180_IE_32", lv = 180, cidade = "Snowtron", n = 19, nome = "Ice Elemental (Snowtron)"},
  {id = "180_IE_33", lv = 180, cidade = "Snowtron", n = 21, nome = "Ice Elemental (Snowtron)"},
  {id = "180_IE_34", lv = 180, cidade = "Snowtron", n = 22, nome = "Ice Elemental (Snowtron)"},
  {id = "180_IE_35", lv = 180, cidade = "Snowtron", n = 15, nome = "Ice Elemental (Snowtron)"},
  {id = "250_GB_36", lv = 250, cidade = "City 17", n = 36, nome = "Guardian Bear (City 17)"},
  {id = "250_AI_38", lv = 250, cidade = "Skull Valley", n = 38, nome = "Android III (Skull Valley)"},
  {id = "250_GB_41", lv = 250, cidade = "Ruudo", n = 14, nome = "Guardian Bear (Ruudo)"},
  {id = "350_GD_43", lv = 350, cidade = "City 17", n = 31, nome = "Ghost Demon (City 17)"},
  {id = "350_GD_44", lv = 350, cidade = "Gardia", n = 46, nome = "Ghost Demon (Gardia)"},
  {id = "350_GD_46", lv = 350, cidade = "Skull Valley", n = 40, nome = "Ghost Demon (Skull Valley)"},
  {id = "400_GS_47", lv = 400, cidade = "Skull Valley", n = 51, nome = "Golden Samurai (Skull Valley)"},
  {id = "400_GS_48", lv = 400, cidade = "Skull Valley", n = 32, nome = "Golden Samurai (Skull Valley)"},
  {id = "400_GS_49", lv = 400, cidade = "Skull Valley", n = 13, nome = "Golden Samurai (Skull Valley)"},
  {id = "400_GS_50", lv = 400, cidade = "Skull Valley", n = 49, nome = "Golden Samurai (Skull Valley)"},
  {id = "400_RS_51", lv = 400, cidade = "Gardia", n = 64, nome = "Ryan Shenlong (Gardia)"},
  {id = "400_D_52", lv = 400, cidade = "Gardia", n = 33, nome = "Demonic (Gardia)"},
  {id = "400_GS_53", lv = 400, cidade = "Gardia", n = 21, nome = "Golden Samurai (Gardia)"},
  {id = "450_PM_54", lv = 450, cidade = nil, n = 57, nome = "Paikuhan MVP (Earth)"},
  {id = "450_PM_55", lv = 450, cidade = "City 17", n = 44, nome = "Paikuhan MVP (City 17)"},
  {id = "450_PM_56", lv = 450, cidade = "City 17", n = 37, nome = "Paikuhan MVP (City 17)"},
  {id = "450_LSS_57", lv = 450, cidade = "Tsufur", n = 37, nome = "Legendary SSJ4 Saiyan (Tsufur)"},
  {id = "450_SGW_58", lv = 450, cidade = "Vegeta", n = 55, nome = "Saiyan God Warrior (Vegeta)"},
  {id = "450_GBO_59", lv = 450, cidade = "Snowtron", n = 34, nome = "Gogeta Blue Overlimit (Snowtron)"},
  {id = "450_GoD_60", lv = 450, cidade = "Sand City", n = 58, nome = "God of Destruction (Sand City)"},
  {id = "450_AS_61", lv = 450, cidade = "Boar's Island", n = 37, nome = "Ancient Saiyan (Boar's Island)"},
  {id = "450_WS_62", lv = 450, cidade = "Gardia", n = 30, nome = "White Saibaman (Gardia)"},
  {id = "500_HD_63", lv = 500, cidade = "Tsufur", n = 105, nome = "Hell Dabura (Tsufur)"},
  {id = "500_HD_64", lv = 500, cidade = "Tsufur", n = 82, nome = "Hell Demigra (Tsufur)"},
  {id = "500_HZ_65", lv = 500, cidade = "Gardia", n = 57, nome = "Hell Zamasu (Gardia)"},
  {id = "500_FG_66", lv = 500, cidade = "Gardia", n = 55, nome = "Furie Gogeta (Gardia)"},
  {id = "500_GF_67", lv = 500, cidade = "Zelta", n = 48, nome = "Golden Freeza (Zelta)"},
  {id = "500_HB_68", lv = 500, cidade = nil, n = 35, nome = "Hell Broly (Earth)"},
  {id = "500_HBM_69", lv = 500, cidade = "Namek", n = 28, nome = "Hell Black Moro (Namek)"},
  {id = "500_SS_70", lv = 500, cidade = "Skull Valley", n = 37, nome = "Special Soldier (Skull Valley)"},
  {id = "500_SS_71", lv = 500, cidade = "Ruudo", n = 59, nome = "Special Soldier (Ruudo)"},
  {id = "500_HZ_72", lv = 500, cidade = "Snowtron", n = 59, nome = "Hell Zombie (Snowtron)"},
  {id = "90_Z_100", lv = 90, cidade = "Namek", n = 35, nome = "Zarbon (Namek)"},
  {id = "100_C_103", lv = 100, cidade = "Premia", n = 21, nome = "C18 (Premia)"},
  {id = "150_GSM_104", lv = 150, cidade = "Ruudo", n = 20, nome = "Gohan SSJ2 MVP (Ruudo)"},
  {id = "150_GSM_105", lv = 150, cidade = "Ruudo", n = 16, nome = "Gohan SSJ2 MVP (Ruudo)"},
  {id = "175_I_108", lv = 175, cidade = "Sand City", n = 28, nome = "Invader (Sand City)"},
  {id = "200_SS_109", lv = 200, cidade = "Sand City", n = 47, nome = "San Shenron (Sand City)"},
  {id = "350_SC_113", lv = 350, cidade = "Ruudo", n = 35, nome = "Soldier Cyborg (Ruudo)"},
  {id = "350_AV_114", lv = 350, cidade = "Skull Valley", n = 21, nome = "Android V (Skull Valley)"},
  {id = "250_GB_GARDIA", lv = 250, cidade = "Gardia", n = 58, nome = "Guardian Bear (Gardia)"},
}
local PARAR = 600 -- no 600 volta pra Earth e espera a quest
local QUEIMA = 90 * 60 -- cidade onde player matou fica de lado por 90 min
local GATE = "Gate Keaper"

if type(storage.up) ~= "table" then storage.up = {} end
local nome = g_game.getCharacterName()
if type(storage.up[nome]) ~= "table" then storage.up[nome] = {} end
-- estado num arquivo por char: com dois clientes abertos, um apagava o do outro no storage
-- estado na pasta comum dos tres personagens: assim um Goku e um Zamasu nao pegam a mesma hunt
local DIR = "/bot/Goku/estado20"
pcall(function() if not g_resources.directoryExists(DIR) then g_resources.makeDir(DIR) end end)
local ARQ = DIR .. "/up_estado_" .. nome:gsub("[^%w]", "_") .. ".json"
pcall(function()
  local t = json.decode(g_resources.readFileContents(ARQ))
  if type(t) == "table" then storage.up[nome] = t end
end)
local S = storage.up[nome]
local function salvar()
  pcall(function() g_resources.writeFileContents(ARQ, json.encode(S)) end)
end
if type(S.mortes) ~= "table" then S.mortes = {} end
if type(S.pular) ~= "table" then S.pular = {} end
if type(S.morteEm) ~= "table" then S.morteEm = {} end
if type(S.queimada) ~= "table" then S.queimada = {} end
if type(S.cheia) ~= "table" then S.cheia = {} end
if type(S.ritmos) ~= "table" then S.ritmos = {} end

for _, m in ipairs({"Up AFK", "Combo", "Cura", "Buff e speed", "Treinar ki", "Kaioken", "Correr", "Auto Stamina Potion"}) do
  if storage._macros[m] == nil then storage._macros[m] = true end
end
-- versao 2: Up AFK ligado de fabrica (sem ele o target nao liga) e modo leve so se o usuario ligar
if storage.upVersao ~= 2 then
  storage.upVersao = 2
  storage._macros["Up AFK"] = true
  storage._macros["Modo leve"] = false
end

-- tela e registro ----------------------------------------------------------
local status = UI.Label("Up: desligado")
local textoAtual = ""
local registro = {}
pcall(function()
  local t = g_resources.readFileContents(configDir .. "/up_log_" .. nome:gsub("[^%w]", "_") .. ".txt")
  for l in t:gmatch("[^\n]+") do table.insert(registro, l) end
end)

local function anotar(t)
  table.insert(registro, os.date("%d/%m %H:%M:%S") .. " " .. nome .. " lv" .. player:getLevel() .. " " .. t)
  while #registro > 400 do table.remove(registro, 1) end
  pcall(function()
    g_resources.writeFileContents(configDir .. "/up_log_" .. nome:gsub("[^%w]", "_") .. ".txt", table.concat(registro, "\n"))
  end)
end
do
  local ok, v = pcall(function() return g_resources.readFileContents(configDir .. "/versao.txt") end)
  anotar("ligou o bot, versao " .. (ok and tostring(v) or "?"))
end

local function mostrar(t)
  if t == textoAtual then return end
  textoAtual = t
  status:setText(t)
  anotar(t)
end

-- bless: so conta como feita com resposta clara do jogo ----------------------
local blessOk = false
local blessAte = 0
local esperando = false

local function limpo(t)
  return (t:lower():gsub("[\128-\255]+", ""))
end

local NAO = {"no tem", "nao tem", "no possui", "nao possui", "don't have", "do not have", "enough", "insuf", "precisa", "you need",
  "deseja", "quer ", "want", "would you", "%?", "batalha", "battle", "combate", "no pode", "nao pode", "cannot", "can't", "falta"}
local SIM = {"comprou", "bought", "already", "j est", "ja esta", "j tem", "ja tem", "j possui", "ja possui", "j foi", "ja foi",
  "j comprou", "been blessed", "are blessed", "are now", "foi aben", "est aben", "esta aben", "abenoad", "abencoad", "recebeu", "received", "adquiri"}

Up.respostaBless = function(texto)
  local t = limpo(texto)
  for _, p in ipairs(NAO) do if t:find(p) then return false end end
  for _, p in ipairs(SIM) do if t:find(p) then return true end end
  return nil
end

local function ouvir(quem, texto)
  if now > blessAte or type(texto) ~= "string" then return end
  anotar("[resposta bless] " .. quem .. ": " .. texto)
  if Up.respostaBless(texto) then blessOk = true end
end

onTalk(function(name, level, mode, text)
  if type(name) == "string" and name:lower() == "blessing" then ouvir(name, text) end
end)

-- mensagem do jogo precisa falar de bless, pra nao confundir com loot etc.
onTextMessage(function(mode, text)
  if now > blessAte or type(text) ~= "string" then return end
  local t = limpo(text)
  if t:find("bless") or t:find("aben") then ouvir("jogo", text) end
end)

-- utilidades -----------------------------------------------------------------
local function noTemplo()
  local p = pos()
  return p.z == 7 and p.x >= 635 and p.x <= 680 and p.y >= 365 and p.y <= 400
end

local function gate()
  return getCreatureByName(GATE)
end

-- a cave e grande: le a lista uma vez e guarda (varrer a lista toda pesava o jogo)
local LISTA = {n = -1}
local function lista()
  local l = CaveBot.actionList
  local n = l:getChildCount()
  if n ~= LISTA.n then
    local sec, gotos, viagem, tem, s = {}, {}, {}, {}, ""
    for i, c in ipairs(l:getChildren()) do
      if c.action == "label" then s = c.value tem[s] = true end
      sec[i] = s
      if c.action == "goto" then
        local x, y, z = c.value:match("(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
        gotos[i] = {x = tonumber(x), y = tonumber(y), z = tonumber(z)}
      elseif c.action == "function" then
        local cid = c.value:match('viajar%("([^"]+)"')
        if cid and not viagem[cid] then viagem[cid] = i end
      end
    end
    LISTA = {n = n, sec = sec, gotos = gotos, viagem = viagem, tem = tem}
  end
  return LISTA
end

-- cave de cada faixa de level (gerado)
local CAVES = {
  {ate = 139, nome = "Up_20_1"},
  {ate = 299, nome = "Up_20_2"},
  {ate = 449, nome = "Up_20_3"},
  {ate = 99999, nome = "Up_20_4"},
}
local function caveCerta()
  local lv = player:getLevel()
  for _, c in ipairs(CAVES) do if lv <= c.ate then return c.nome end end
  return CAVES[#CAVES].nome
end
local function caveAtual()
  return storage._configs and storage._configs.cavebot_configs and storage._configs.cavebot_configs.selected
end
Up.caveCerta = caveCerta

local POR_ID = {}
for _, h in ipairs(HUNTS) do POR_ID[h.id] = h end

local semViagemAte = 0

-- botao por char: sem set nao vai do 250 pra cima
local botaoSet
local function temSet() return S.set ~= false end
local function textoSet() botaoSet:setText(temSet() and "Set: sim" or "Set: nao") end
botaoSet = UI.Button("Set", function() S.set = not temSet() salvar() textoSet() end)
textoSet()

-- rota: cada numero pega uma hunt diferente em cada faixa (combinar entre os PCs: cada um usa um numero)
local botaoRota
local function rota() return tonumber(S.rota) or 1 end
botaoRota = UI.Button("Rota", function()
  S.rota = rota() % 4 + 1
  salvar()
  botaoRota:setText("Rota: " .. rota())
end)
botaoRota:setText("Rota: " .. rota())
-- posicao de cada hunt dentro da sua faixa (1a, 2a, 3a...)
local POSICAO = {}
do
  local conta = {}
  for _, h in ipairs(HUNTS) do
    conta[h.lv] = (conta[h.lv] or 0) + 1
    POSICAO[h.id] = conta[h.lv]
  end
end
local function daMinhaRota(h) return (POSICAO[h.id] - 1) % 4 + 1 == rota() end

-- varios makers juntos: cada um reserva a sua hunt (do 100 pra cima) e os outros pegam a proxima
local outros, outrosEm = {}, -60000
local function lerOutros()
  if now - outrosEm < 10000 then return end
  outrosEm = now
  pcall(function()
    for _, f in ipairs(g_resources.listDirectoryFiles(DIR, true, false)) do
      if f:find("up_estado_", 1, true) and f:match("[^/]+$") ~= ARQ:match("[^/]+$") then
        local ok, o = pcall(function() return json.decode(g_resources.readFileContents(f)) end)
        if ok and type(o) == "table" and o.alvo then outros[f] = o end
      end
    end
  end)
end

-- cada hunt tem um dono; quem chegou depois pega outra
local function ocupada(id)
  -- abaixo do 100 passa rapido: pode juntar
  if POR_ID[id] and POR_ID[id].lv < 100 then return false end
  for _, o in pairs(outros) do
    if o.alvo == id and os.time() - (o.ativo or 0) < 300 then
      if S.alvo ~= id then return true end
      local dele, meu = o.alvoEm or 0, S.alvoEm or 0
      if dele < meu or dele == meu and (o.nome or "") < nome then return true end
    end
  end
  return false
end

local function queimada(cidade)
  return cidade and os.time() - (S.queimada[cidade] or 0) < QUEIMA
end

-- espalha os chars: cada nome tem uma ordem propria entre hunts iguais
local function sorteio(id)
  local v = 0
  for c in (nome .. id):gmatch(".") do v = (v * 31 + c:byte()) % 100003 end
  return v
end

Up.parado = function() return player:getLevel() >= PARAR end

Up.alvo = function()
  lerOutros()
  local nivel = player:getLevel()
  local melhor, nota
  for _, h in ipairs(HUNTS) do
    local pulada = (S.pular[h.id] or 0) > nivel
    local pode = lista().tem["Hunt_" .. h.id] and nivel >= (h.min or h.lv) and nivel - h.lv <= 220 and not pulada and (temSet() or h.lv < 250)
      and not (h.cidade and now < semViagemAte) and not ocupada(h.id) and os.time() - (S.cheia[h.id] or 0) >= 1800
    if pode then
      -- level da hunt primeiro; cidade queimada perde; depois tamanho e sorteio
      local n = h.lv * 1000000 - (queimada(h.cidade or "Earth") and 400000000 or 0) + (daMinhaRota(h) and 200000 or 0)
        + math.min(h.n, 99) * 1000 + sorteio(h.id) % 1000
      if h.id == S.alvo then n = n + 500 end
      if not nota or n > nota then melhor, nota = h, n end
    end
  end
  -- nada livre: a mais forte da cave que o level aguenta (nunca acima do level)
  if not melhor then
    for _, h in ipairs(HUNTS) do
      if lista().tem["Hunt_" .. h.id] and (h.lv <= nivel or not melhor) and (not melhor or h.lv > melhor.lv or melhor.lv > nivel) then melhor = h end
    end
  end
  melhor = melhor or HUNTS[1]
  if S.alvo ~= melhor.id then S.alvo, S.alvoEm = melhor.id, os.time() end
  return melhor
end

-- hunt em que ele esta agora (nil no caminho)
local function huntAtual()
  local atual = CaveBot.actionList:getFocusedChild()
  if not atual then return nil end
  local sec = lista().sec[CaveBot.actionList:getChildIndex(atual)] or ""
  return sec:match("^Hunt_(.+)$")
end

-- ponto de rota mais perto que da pra chegar andando
-- ponto por ponto, so ate onde ele esta (varrer 40 sqm de uma vez travava o jogo)
local achadoEm, achados = "", {}
local function daPraChegar(eu, p)
  local chave = eu.x .. "," .. eu.y .. "," .. eu.z
  if achadoEm ~= chave then achadoEm, achados = chave, {} end
  local k = p.x .. "," .. p.y
  if achados[k] == nil then
    local d = getDistanceBetween(eu, p)
    achados[k] = findPath(eu, p, math.min(40, d + 10), {ignoreNonPathable = true, ignoreCreatures = true, precision = 1}) and true or false
  end
  return achados[k]
end

local function focarPerto(aceita)
  local raio = 38
  local l, eu, perto = lista(), pos(), {}
  for i, p in pairs(l.gotos) do
    if p.z == eu.z and aceita(l.sec[i]) then
      local d = math.abs(p.x - eu.x) + math.abs(p.y - eu.y)
      if d <= raio then table.insert(perto, {i = i, d = d, p = p}) end
    end
  end
  table.sort(perto, function(a, b) if a.d == b.d then return a.i < b.i end return a.d < b.d end)
  local cb = CaveBot.actionList
  for n = 1, math.min(#perto, 5) do
    local c = perto[n]
    if c.d <= 1 or daPraChegar(eu, c.p) then
      cb:focusChild(cb:getChildByIndex(c.i - 1))
      return true
    end
  end
  return false
end

local function focarViagem(cidade)
  local i = lista().viagem[cidade]
  if not i then return false end
  CaveBot.actionList:focusChild(CaveBot.actionList:getChildByIndex(i - 1))
  return true
end

-- acoes usadas pela cavebot ----------------------------------------------------
local tentativas = 0
local longe = 0

-- chamada com o char ja do lado do NPC Blessing
Up.bless = function()
  if not noTemplo() then esperando = false return true end
  if blessOk then esperando = false tentativas = 0 return true end
  esperando = true
  blessAte = now + 6000
  local fase = tentativas % 5
  tentativas = tentativas + 1
  if fase == 0 then
    mostrar("Up: comprando bless")
    NPC.say("hi") CaveBot.delay(1200)
  elseif fase == 1 then
    NPC.say("bless") CaveBot.delay(1200)
  elseif fase == 2 then
    NPC.say("yes") CaveBot.delay(2000)
  elseif fase == 3 then
    -- confirma: se a do NPC entrou, o jogo avisa que ja tem
    say("!bless") CaveBot.delay(2500)
  else
    mostrar("Up: SEM BLESS, parado na PZ")
    CaveBot.delay(60000)
  end
  return "retry"
end

Up.inicio = function()
  if noTemplo() then
    CaveBot.gotoLabel("Templo")
    return true
  end

  local sairDaqui = false
  if not blessOk then
    blessAte = now + 6000
    tentativas = tentativas + 1
    if tentativas <= 4 then
      mostrar("Up: conferindo bless")
      say("!bless")
      CaveBot.delay(2500)
      return "retry"
    end
    if isInPz() then
      mostrar("Up: SEM BLESS, parado na PZ")
      esperando = true
      tentativas = 0
      CaveBot.delay(60000)
      return "retry"
    end
    -- sem bless no meio do caminho: volta pra Earth
    mostrar("Up: SEM BLESS, voltando pra PZ")
    sairDaqui = true
  end
  esperando = false
  tentativas = 0

  -- mudou de faixa: em Earth recarrega o bot com a cave da faixa nova
  if caveAtual() ~= caveCerta() then
    local perto = not gate() and posz() == 7 and getDistanceBetween(pos(), {x = 95, y = 190, z = 7}) <= 15
    if perto and storage._configs and storage._configs.cavebot_configs then
      anotar("level " .. player:getLevel() .. ": trocando pra cave " .. caveCerta())
      storage._configs.cavebot_configs.selected = caveCerta()
      schedule(500, function() reload() end)
      CaveBot.delay(5000)
      return "retry"
    end
    sairDaqui = true
  end
  local alvo = Up.alvo()
  if Up.parado() then
    -- level 600: fica na Earth esperando a quest
    if not gate() and getDistanceBetween(pos(), {x = 95, y = 190, z = 7}) <= 12 and posz() == 7 then
      mostrar("Up: 600, pronto pra quest")
      esperando = true
      CaveBot.delay(30000)
      return "retry"
    end
    sairDaqui = true
  end
  if not sairDaqui then
    if focarPerto(function(s) return s == "Ida_" .. alvo.id or s == "Hunt_" .. alvo.id end) then
      mostrar("Up: " .. alvo.nome)
      return true
    end
  end
  if gate() then
    focarViagem((alvo.cidade and not sairDaqui) and alvo.cidade or "Earth")
    return true
  end
  if focarPerto(function(s) return s:find("^Volta_") ~= nil end) then
    longe = 0
    if not sairDaqui then mostrar("Up: indo pra " .. alvo.nome) end
    return true
  end
  -- subiu ou desceu uma escada atras de mob: volta pro andar da hunt
  if focarPerto(function(s) return s:find("^Fuga_") ~= nil end) then
    longe = 0
    anotar("fora do andar da hunt, voltando")
    return true
  end
  -- no meio de uma hunt que nao e mais a dele: termina a volta, que acaba onde comeca a saida
  if focarPerto(function(s) return s:find("^Hunt_") ~= nil end) or focarPerto(function(s) return s:find("^Ida_") ~= nil end) then
    longe = 0
    mostrar("Up: no meio da rota, seguindo ate a saida")
    return true
  end
  -- longe: o proprio cliente caminha ate o ponto de rota mais perto (nao pesa na macro)
  longe = longe + 1
  -- caiu num andar sem rota (bueiro, buraco que o mapa nao mostra): sobe pela escada mais perto
  if Up.subir() then return "retry" end
  local eu, melhor, dist = pos(), nil, 200
  for _, p in pairs(lista().gotos) do
    if p.z == eu.z then
      local d = math.abs(p.x - eu.x) + math.abs(p.y - eu.y)
      if d > 1 and d < dist then melhor, dist = {x = p.x, y = p.y, z = eu.z}, d end
    end
  end
  if melhor then pcall(function() player:autoWalk(melhor) end) end
  mostrar("Up: longe da rota, leve o char ate Earth")
  CaveBot.delay(5000)
  return "retry"
end

local escadaRuim, escadaTentou, escadaAlvo = {}, 0, nil
Up.subir = function()
  local eu = pos()
  -- tem rota perto neste andar: tenta ela primeiro; se em 3 vezes nao deu, usa a escada mesmo assim
  if longe <= 3 then
    for _, p in pairs(lista().gotos) do
      if p.z == eu.z and math.abs(p.x - eu.x) + math.abs(p.y - eu.y) <= 60 then return false end
    end
  end
  local alvo, dmin
  for dx = -20, 20 do
    for dy = -20, 20 do
      local q = {x = eu.x + dx, y = eu.y + dy, z = eu.z}
      if not escadaRuim[q.x .. "," .. q.y .. "," .. q.z] then
        local ok, cor = pcall(function() return g_map.getMinimapColor(q) end)
        if ok and cor and cor >= 210 and cor <= 213 then
          local d = math.max(math.abs(dx), math.abs(dy))
          if not dmin or d < dmin then alvo, dmin = q, d end
        end
      end
    end
  end
  if not alvo then return false end
  local chave = alvo.x .. "," .. alvo.y .. "," .. alvo.z
  if escadaAlvo ~= chave then escadaAlvo, escadaTentou = chave, 0 end
  escadaTentou = escadaTentou + 1
  if escadaTentou > 8 then
    escadaRuim[chave] = true
    anotar("escada " .. chave .. " nao levou a nada, tentando outra")
    return true
  end
  if escadaTentou == 1 then anotar("caiu pro andar " .. eu.z .. " em " .. eu.x .. "," .. eu.y .. ": subindo pela escada " .. chave) end
  mostrar("Up: caiu de andar, voltando pela escada")
  if dmin <= 1 then
    local t = g_map.getTile(alvo)
    local c = t and t:getTopUseThing()
    if c and escadaTentou % 2 == 0 then use(c) end
  end
  autoWalk(alvo, 40, {ignoreNonPathable = true, precision = 0})
  CaveBot.delay(1200)
  return true
end

local viagem = {}
-- viagem: "hi" + cidade ja leva pra nave da outra cidade (a sala e igual, so muda a
-- posicao) e o NPC nao responde nada. Depois e so sair pelo portal azul, 5 sqm abaixo dele.
local CIDADES = {
  ["Earth"] = {90, 187, 7}, ["Zelta"] = {406, 382, 7}, ["Snowtron"] = {823, 509, 7}, ["City 17"] = {799, 1135, 7},
  ["Tsufur"] = {752, 742, 7}, ["Skull Valley"] = {1168, 104, 7}, ["Namek"] = {404, 102, 7}, ["Sand City"] = {356, 929, 7},
  ["Vegeta"] = {686, 45, 7}, ["Premia"] = {105, 80, 14}, ["Boar's Island"] = {95, 608, 7}, ["Ruudo"] = {441, 846, 14},
  ["Gardia"] = {48, 1276, 7},
}
local gateAte, gateDisse, viagensRuins = 0, nil, 0
onTalk(function(name, level, mode, text)
  if now > gateAte or type(name) ~= "string" or name:lower() ~= GATE:lower() or type(text) ~= "string" then return end
  gateDisse = text
  if viagem.passo == "cidade" then anotar("[gate] " .. text) end
end)

local function naCidade(cidade)
  local c, eu = CIDADES[cidade], pos()
  return c and eu.z == c[3] and math.abs(eu.x - c[1]) <= 25 and math.abs(eu.y - c[2]) <= 25
end

local function viagemFalhou(cidade)
  viagem = {}
  viagensRuins = viagensRuins + 1
  anotar("nao viajou pra " .. cidade)
  if cidade ~= "Earth" and viagensRuins >= 2 then
    viagensRuins = 0
    mostrar("Up: nao viajou pra " .. cidade .. ", indo pra hunt a pe")
    semViagemAte = now + 15 * 60 * 1000
  end
  CaveBot.gotoLabel("Inicio")
  CaveBot.delay(1000)
  return true
end

Up.viajar = function(cidade, lv)
  if not viagem.ativa then viagem = {ativa = true, anda = 0, sumiu = 0, sai = 0, passo = "hi"} end
  if viagem.cidade then cidade = viagem.cidade end
  local npc = gate()
  if not npc then
    if viagem.passo == "sair" then
      if naCidade(cidade) then
        viagem = {}
        viagensRuins = 0
        CaveBot.delay(800)
        return true
      end
      return viagemFalhou(cidade)
    end
    viagem.sumiu = viagem.sumiu + 1
    if viagem.sumiu > 10 then viagem = {} CaveBot.gotoLabel("Inicio") return true end
    CaveBot.delay(500)
    return "retry"
  end
  if cidade ~= "Earth" and not blessOk then cidade = "Earth" end
  local n, eu = npc:getPosition(), pos()

  if viagem.passo == "sair" then
    viagem.sai = viagem.sai + 1
    if viagem.sai > 20 then return viagemFalhou(cidade) end
    local px = n.x + ({0, -1, 1})[math.floor(viagem.sai / 3) % 3 + 1]
    if eu.x == px and eu.y == n.y + 4 then
      walk(2)
      CaveBot.delay(800)
    else
      autoWalk({x = px, y = n.y + 4, z = n.z}, 20, {ignoreNonPathable = true, precision = 0})
      CaveBot.delay(1200)
    end
    return "retry"
  end

  if viagem.passo == "hi" then
    if getDistanceBetween(eu, n) > 3 and viagem.anda < 10 then
      viagem.anda = viagem.anda + 1
      autoWalk(n, 20, {ignoreNonPathable = true, precision = 2})
      CaveBot.delay(1000)
      return "retry"
    end
    if isPzLocked() then
      mostrar("Up: esperando sair o PZ lock")
      CaveBot.delay(5000)
      return "retry"
    end
    NPC.say("hi")
    viagem.passo = "fala"
    viagem.cidade = cidade
    CaveBot.delay(1500)
  elseif viagem.passo == "fala" then
    gateAte, gateDisse = now + 6000, nil
    viagem.passo = "cidade"
    NPC.say(cidade)
    CaveBot.delay(2500)
  else
    -- calado = viajou; se respondeu e continua na mesma sala, e recusa (gold, level...)
    viagem.passo = "sair"
    CaveBot.delay(100)
  end
  return "retry"
end

local escadaTenta = 0
Up.escada = function(x, y, z, dz)
  if posz() == dz then escadaTenta = 0 return true end
  escadaTenta = escadaTenta + 1
  if escadaTenta > 8 or posz() ~= z then
    escadaTenta = 0
    anotar("nao passou na escada " .. x .. "," .. y .. "," .. z)
    CaveBot.gotoLabel("Inicio")
    return true
  end
  local p = {x = x, y = y, z = z}
  if escadaTenta % 3 == 1 then
    autoWalk(p, 10, {ignoreNonPathable = true, precision = 0})
  elseif escadaTenta % 3 == 2 then
    local tile = g_map.getTile(p)
    local coisa = tile and tile:getTopUseThing()
    if coisa then use(coisa) end
  elseif dz < z then
    say("skip")
  end
  CaveBot.delay(900)
  return "retry"
end

local portaTenta = 0
Up.porta = function(x, y, z)
  local p = {x = x, y = y, z = z}
  local tile = g_map.getTile(p)
  local eu = pos()
  if (eu.x == x and eu.y == y and eu.z == z) or (tile and tile:isWalkable()) then portaTenta = 0 return true end
  portaTenta = portaTenta + 1
  if portaTenta > 6 or not tile then
    portaTenta = 0
    anotar("nao abriu a porta " .. x .. "," .. y .. "," .. z)
    return false
  end
  local coisa = tile:getTopUseThing()
  if coisa then use(coisa) end
  CaveBot.delay(800)
  return "retry"
end

-- anota quanto de exp por minuto cada volta rendeu
local volta = {}
local function anotarVolta(id)
  local ok, exp = pcall(function() return player:getExperience() end)
  if not ok or not exp then return end
  if volta.id == id and exp > volta.exp then
    local min = (now - volta.t) / 60000
    anotar(string.format("volta %s: %.1f min, %dk exp/min", id, min, math.floor((exp - volta.exp) / min / 1000)))
  end
  volta = {id = id, exp = exp, t = now}
end

-- ritmo de EXP: janelas de 10 min na mesma hunt. Abaixo da metade do normal do char
-- (mediana das janelas das ultimas 3h em outras hunts): a hunt fica de lado 30 min.
local janela = {}
local RITMO_MIN, RITMO_JANELA = 0.5, 10 * 60000
local function ritmoBaixo(id)
  local ok, exp = pcall(function() return player:getExperience() end)
  if not ok or not exp then return false end
  if janela.id ~= id then janela = {id = id, t = now, exp = exp} return false end
  if now - janela.t < RITMO_JANELA then return false end
  local ritmo = (exp - janela.exp) / ((now - janela.t) / 60000)
  janela = {id = id, t = now, exp = exp}
  -- o normal: so janelas de outras hunts, das ultimas 3 horas
  local outros = {}
  for _, r in ipairs(S.ritmos) do
    if os.time() - r.t < 3 * 3600 and r.id ~= id then table.insert(outros, r.v) end
  end
  table.insert(S.ritmos, {t = os.time(), id = id, v = ritmo})
  while #S.ritmos > 30 do table.remove(S.ritmos, 1) end
  salvar()
  if #outros < 2 then return false end
  table.sort(outros)
  local normal = outros[math.floor((#outros + 1) / 2)]
  if ritmo < normal * RITMO_MIN then
    anotar(string.format("rendendo pouco na %s: %dk exp/min, o normal e %dk: trocando", id, math.floor(ritmo / 1000), math.floor(normal / 1000)))
    return true
  end
  return false
end

Up.fim = function(id)
  anotarVolta(id)
  if ritmoBaixo(id) then
    S.cheia[id] = os.time()
    salvar()
  end
  local alvo = Up.alvo()
  if not blessOk then
    CaveBot.gotoLabel("Inicio")
  elseif alvo.id ~= id or Up.parado() or caveAtual() ~= caveCerta() then
    volta = {}
    mostrar(Up.parado() and "Up: 600, voltando pra Earth" or "Up: indo pra " .. alvo.nome)
    CaveBot.gotoLabel("Volta_" .. id)
  elseif focarPerto(function(s) return s == "Hunt_" .. id end) then
    S.hunt = id
    CaveBot.gotoLabel("Hunt_" .. id)
  else
    CaveBot.gotoLabel("Inicio")
    CaveBot.delay(1000)
  end
  return true
end

-- vigia: religa, percebe morte e destrava ------------------------------------
local parado, ultima, desligadoDesde = now, "", nil
local estavaNoTemplo = false
local alvoOffAte = 0
local salvoEm = -5000
local expUlt, expEm, semExp = nil, now, 0

-- target que aprende: copia os ajustes da primeira entrada e salva
local jaSabe = {}
Up.aprender = function(n)
  if jaSabe[n] then return end
  jaSabe[n] = true
  pcall(function()
    local lista = TargetBot.targetList:getChildren()
    for _, w in ipairs(lista) do
      if w.value and type(w.value.name) == "string" then
        for parte in w.value.name:gmatch("[^,]+") do
          if parte:trim():lower() == n:lower() then return end
        end
      end
    end
    local base = lista[1] and lista[1].value
    if not base then return end
    local c = {}
    for k, v in pairs(base) do c[k] = v end
    c.name, c.regex = n, nil
    TargetBot.Creature.addConfig(c)
    TargetBot.save()
    anotar("target: aprendeu " .. n)
  end)
end

-- quem bateu por ultimo: so conta como player se tem mesmo um player com esse nome na tela
onTextMessage(function(mode, text)
  if type(text) ~= "string" then return end
  local quem = text:match("^You lose? .*hitpoints? .*attack of (.+)$") or text:match("^You lost .*hitpoints? .*attack of (.+)$")
    or text:match("^You los[et] .*hitpoints? .*attack by (.+)$")
  if not quem then return end
  quem = quem:gsub("%.$", ""):gsub("^[Aa]n? ", "")
  S.golpe = quem
  local c = getCreatureByName(quem)
  -- monstro que bateu e nao esta no target: entra na lista (o nome no jogo pode ser outro do mapa)
  if c and not c:isPlayer() then Up.aprender(c:getName()) end
  if c and c:isPlayer() then S.golpePlayer = os.time() end
end)

local afk = macro(500, "Up AFK", function()
  -- PvP sempre desligado
  if not g_game.isSafeFight() then g_game.setSafeFight(true) end
  if now < alvoOffAte then
    if TargetBot.isOn() then TargetBot.setOff() end
  elseif not TargetBot.isOn() then
    TargetBot.setOn()
  end
  -- da hunt 100 em diante junta 3 monstros e fica batendo area; antes disso mata um por um
  -- cercado: nao puxa mais nada
  if player:getLevel() >= 100 and not Up.cercado then TargetBot.enableLuring() else TargetBot.disableLuring() end
  if CaveBot.isOn() then
    desligadoDesde = nil
  else
    desligadoDesde = desligadoDesde or now
    if now - desligadoDesde > 5000 or textoAtual == "" then CaveBot.setOn() end
    return
  end

  if now - salvoEm >= 5000 then
    salvoEm = now
    S.ativo, S.nivel, S.nome = os.time(), player:getLevel(), nome
    local alvo = Up.alvo().id
    -- morto, o level ja caiu e o alvo muda: so vale a hunt de quando estava vivo
    if not noTemplo() and not isInPz() and player:getHealthPercent() > 0 then S.risco = huntAtual() or alvo end
    salvar()
  end

  local templo = noTemplo()
  if templo and not estavaNoTemplo then
    blessOk = false
    tentativas = 0
    viagem = {}
    -- conta a morte mesmo no meio da primeira volta ou no caminho, e mesmo se o cliente relogou
    if S.risco and os.time() - (S.riscoEm or 0) < 300 then
      local k = tostring(S.risco)
      local porPlayer = os.time() - (S.golpePlayer or 0) < 330 and (S.riscoEm or 0) - (S.golpePlayer or 0) < 30
      anotar("morreu na hunt " .. k .. (porPlayer and " (foi player)" or "") .. (S.golpe and ", ultimo golpe: " .. S.golpe or ""))
      -- 3 mortes pra monstro em 1 hora: hunt forte demais, fica na anterior por 10 levels
      -- player matou: essa cidade fica de lado e ele vai pra outra
      local h = POR_ID[k]
      if porPlayer and h then
        S.queimada[h.cidade or "Earth"] = os.time()
        anotar("player matou em " .. (h.cidade or "Earth") .. ", trocando de cidade")
      end
      if not porPlayer then
        if os.time() - (S.morteEm[k] or 0) > 3600 then S.mortes[k] = 0 end
        S.morteEm[k] = os.time()
        S.mortes[k] = (S.mortes[k] or 0) + 1
        if S.mortes[k] >= 3 and POR_ID[k] and POR_ID[k].lv > 1 then
          S.mortes[k] = nil
          S.pular[k] = player:getLevel() + 15
          anotar("hunt " .. k .. " forte demais, voltando pra anterior")
        end
      end
    end
    S.hunt, S.risco = nil, nil
    salvar()
    CaveBot.gotoLabel("Inicio")
  end
  estavaNoTemplo = templo
  if not templo and blessOk and not isInPz() then
    S.riscoEm = os.time()
  end

  -- 8 min sem ganhar exp: solta o alvo e recomeca; 16 min: desiste dessa hunt por 10 levels
  local exp = player:getExperience()
  if exp ~= expUlt then
    if expUlt and exp > expUlt then semExp = 0 end
    expUlt, expEm = exp, now
  elseif esperando or isPzLocked() and gate() then
    expEm = now
  elseif now - expEm > 480000 then
    expEm = now
    semExp = semExp + 1
    local h = S.risco or Up.alvo().id
    anotar("8 min sem exp na hunt " .. h .. " em " .. pos().x .. "," .. pos().y .. "," .. pos().z .. ", recomecando")
    if semExp >= 2 and POR_ID[h] and POR_ID[h].lv > 1 then
      semExp = 0
      S.pular[h] = player:getLevel() + 15
      anotar("desistiu da hunt " .. h .. " por 10 levels")
      salvar()
    end
    alvoOffAte = now + 15000
    g_game.cancelAttack()
    viagem = {}
    CaveBot.gotoLabel("Inicio")
  end

  local p = pos()
  local aqui = p.x .. "," .. p.y .. "," .. p.z
  if aqui ~= ultima or esperando or isPzLocked() and gate() then
    ultima, parado = aqui, now
  elseif now - parado > 90000 then
    parado = now
    anotar("travado em " .. aqui .. ", recomecando")
    alvoOffAte = now + 10000
    g_game.cancelAttack()
    viagem = {}
    CaveBot.gotoLabel("Inicio")
  end
end)

-- stamina: abaixo de 40h usa a Stamina Potion da mochila (igual a da zzzzzzzzz)
local STAMINA_POTION, STAMINA_MIN = 11372, 40 * 60
local staminaUsou = -60000
macro(1000, "Auto Stamina Potion", function()
  if player:getStamina() >= STAMINA_MIN or now - staminaUsou < 60000 then return end
  local potion = findItem(STAMINA_POTION)
  if potion then
    use(potion)
    staminaUsou = now
    anotar("usou stamina potion (stamina " .. math.floor(player:getStamina() / 60) .. "h)")
  end
end)

-- modo leve: menos FPS pro PC aguentar varios clientes -------------------------
local FPS_LEVE = 10
local function fps(v)
  pcall(function() modules.client_options.setOption("backgroundFrameRate", v) end)
  pcall(function() g_app.setMaxFps(v) end)
  pcall(function() g_app.setForegroundPaneMaxFps(v) end)
  pcall(function() g_app.setBackgroundPaneMaxFps(v) end)
end
local leveAntes
macro(5000, "Modo leve", function()
  if not leveAntes then
    leveAntes = 57
    pcall(function() leveAntes = modules.client_options.getOption("backgroundFrameRate") or 57 end)
    if leveAntes <= FPS_LEVE then leveAntes = 57 end
    fps(FPS_LEVE)
  end
end)
macro(5000, function()
  -- desligou o modo leve: volta o FPS de antes
  if leveAntes and storage._macros["Modo leve"] == false then fps(leveAntes) leveAntes = nil end
end)

-- hunt dividida com outro player (de outro PC): fica quem tem o nome que vem antes no alfabeto;
-- o outro sai em 3 min. Com player de fora, sai em 10 min. A hunt fica de lado por 30 min.
local divide = {}
macro(5000, function()
  local id = huntAtual()
  if not id or isInPz() or noTemplo() then divide = {} return end
  local outro
  for _, c in ipairs(getSpectators()) do
    if c:isPlayer() and not c:isLocalPlayer() then outro = c:getName() break end
  end
  if not outro then
    if divide.ultimo and now - divide.ultimo > 30000 then divide = {} end
    return
  end
  if divide.id ~= id then divide = {id = id, desde = now} end
  divide.ultimo = now
  divide.menor = divide.menor or outro:lower() < nome:lower()
  local tempo = now - divide.desde
  if tempo >= 600000 or divide.menor and tempo >= 180000 then
    S.cheia[id] = os.time()
    salvar()
    anotar("hunt " .. id .. " dividida com " .. outro .. ": termina a volta e troca")
    divide = {}
  end
end)

-- bloqueado: a cavebot tentando andar sem conseguir recalcula o caminho sem parar e trava o jogo.
-- Com qualquer monstro colado e o char parado ha 1s, a cavebot espera e o target mata (sem puxar mais).
-- Se em 20s nao limpar (bicho que o target nao ataca), solta a cave por 5s e tenta de novo.
local paradoDesde, ultimoAqui, bloqDesde, soltoAte, cercadoAnotado = now, "", nil, 0, -60000
macro(250, function()
  local p = pos()
  local aqui = p.x .. "," .. p.y .. "," .. p.z
  if aqui ~= ultimoAqui then ultimoAqui, paradoDesde, bloqDesde = aqui, now, nil end
  local colados = 0
  if not isInPz() and TargetBot.isOn() and now - paradoDesde >= 1000 then
    for _, c in ipairs(getSpectators()) do
      if c:isMonster() and getDistanceBetween(p, c:getPosition()) <= 1 then colados = colados + 1 end
    end
  end
  Up.cercado = colados >= 1 and now >= soltoAte
  if not Up.cercado then
    if colados == 0 then bloqDesde = nil end
    return
  end
  bloqDesde = bloqDesde or now
  if colados < 3 and now - bloqDesde > 20000 then
    Up.cercado, bloqDesde, soltoAte = false, nil, now + 5000
    return
  end
  TargetBot.disableLuring()
  CaveBot.delay(1000)
  if now - cercadoAnotado >= 60000 then
    cercadoAnotado = now
    anotar("bloqueado por " .. colados .. " monstro(s) em " .. aqui .. ": parando a cave ate limpar")
  end
end)

-- goto repetido sem sair do lugar: espera entre uma tentativa e outra, em vez de 50 por segundo
do
  local acao = CaveBot.Actions["goto"]
  local original, ultimo, vezes = acao.callback, "", 0
  acao.callback = function(value, retries, prev)
    local p = pos()
    local aqui = p.x .. "," .. p.y .. "," .. p.z
    if aqui == ultimo and retries > 0 then vezes = vezes + 1 else vezes = 0 end
    ultimo = aqui
    local t0 = os.clock()
    local r = original(value, retries, prev)
    local ms = (os.clock() - t0) * 1000
    if ms > 150 then anotar(string.format("goto lento: %d ms em %s indo pra %s", math.floor(ms), aqui, value)) end
    if r == "retry" and vezes >= 2 then CaveBot.delay(500) end
    return r
  end
end

-- combate (golpes do personagem desta config) ------------------------------------
local GOLPES = {
  {"energy blade", 400, 125, 5175},
  {"divine wrath", 300, 110, 4025, true},
  {"heavenly arrow", 250, 100, 3220},
  {"planet bomb", 200, 85, 1955},
  {"god split cut", 150, 70, 1265},
  {"energy blast", 75, 0, 1000},
  {"ki blast", 30, 0, 500},
  {"generic ki blast", 1, 0, 100},
}
local AREA = "exploding wave"
local FUGAS = {{"fly kubu", 125, 25, 45000, 2000}, {"immortal body", 375, 25, 60000, 10000}, {"divine regeneration", 325, 50, 45000, 0}}
local ATAQUES = {}

-- o servidor manda vida e ki em % (maximo 100), nao da pra comparar com o custo da magia
local function kiEmPorcento() return player:getMaxMana() <= 100 end

local function pode(lv, ml, ki)
  return player:getLevel() >= lv and player:getMagicLevel() >= ml and (kiEmPorcento() or player:getMana() >= ki)
end

local function virar(p)
  local eu = pos()
  local dx, dy = p.x - eu.x, p.y - eu.y
  local dir
  if math.abs(dx) > math.abs(dy) then dir = dx > 0 and 1 or 3 else dir = dy > 0 and 2 or 0 end
  if player:getDirection() ~= dir then turn(dir) end
end

-- speed primeiro: insiste ate pegar (igual ao Speed.lua) e o combo guarda o ki dele
local semSpeed = 0
local function faltaSpeed()
  if player:getLevel() < 10 or isInPz() or hasHaste() then semSpeed = 0 return false end
  if semSpeed == 0 then semSpeed = now end
  return true
end

macro(100, "Correr", function()
  if not faltaSpeed() then return end
  say(player:getLevel() >= 100 and player:getMagicLevel() >= 60 and "super speed" or "speed up")
  delay(300)
end)

local waveKi, waveFalhou = nil, 0
macro(250, "Combo", function()
  local alvo = g_game.getAttackingCreature()
  if not alvo or isInPz() then return end
  if getDistanceBetween(pos(), alvo:getPosition()) > 7 then return end
  local ki, usados = player:getMana(), 0
  -- em %: com pouco ki usa so as baratas
  if kiEmPorcento() then
    if faltaSpeed() and now - semSpeed < 8000 and ki < 50 then return end
    ki = ki >= 30 and 1000000 or 1100
  end
  -- no maximo 15s guardando, pra nunca parar de bater
  if not kiEmPorcento() and faltaSpeed() and now - semSpeed < 15000 and player:getMaxMana() >= 2000 then
    ki = ki - 1000
    if ki < 100 then return end
  end
  local perto = false
  for _, c in ipairs(getSpectators()) do
    if c:isMonster() and getDistanceBetween(pos(), c:getPosition()) <= 2 then perto = true break end
  end
  -- area e reta so com o PvP desligado, pra nao pegar skull
  local seguro = g_game.isSafeFight()
  -- do 50 pra cima e so area: nao gasta ki com magia de alvo
  if seguro and player:getLevel() >= 50 then
    if not perto then return end
    if pode(100, 60, 3220) then
      -- so a wave; a big explosion entra uma vez se ela falhar 5 seguidas por falta de ki
      local agora = player:getMana()
      if waveKi and agora >= waveKi and manapercent() < 40 then waveFalhou = waveFalhou + 1 else waveFalhou = 0 end
      if waveFalhou >= 5 then
        waveFalhou, waveKi = 0, nil
        say("big explosion")
      else
        waveKi = agora
        say(AREA)
      end
    else
      say("big explosion")
    end
    delay(1000)
    return
  end
  for _, g in ipairs(GOLPES) do
    if usados >= 3 then break end
    if pode(g[2], g[3], g[4]) and ki >= g[4] and not (g[5] and not seguro) then
      if g[5] then virar(alvo:getPosition()) end
      say(g[1])
      ki = ki - g[4]
      usados = usados + 1
    end
  end
  delay(1000)
end)

-- especiais (tempos do site, aba Personagens). So conta a recarga quando a tecnica sai de verdade
local espAte, espAtiva, espTenta, espPula = {}, 0, nil, {}
local espDesde, espProx = 0, 0
local ESP_CD = {}
for _, f in ipairs(FUGAS) do ESP_CD[f[1]] = {f[4], f[5]} end
for _, a in ipairs(ATAQUES) do ESP_CD[a[1]] = {a[3], 0} end
onTalk(function(quem, level, mode, text)
  if type(quem) ~= "string" or type(text) ~= "string" or quem:lower() ~= nome:lower() then return end
  local t = text:lower():gsub("^%s+", ""):gsub("%s+$", "")
  local e = ESP_CD[t]
  if not e or now < (espAte[t] or 0) then return end
  espAte[t] = now + e[1]
  espAtiva = math.max(espAtiva, now + e[2])
  if espTenta == t then espTenta = nil end
  anotar("especial: " .. t .. " (vida " .. player:getHealthPercent() .. "%)")
end)

-- a primeira fuga pronta, na ordem da lista; a que nao saiu em 0,5s passa a vez por 1s
local function fugir(vida)
  if vida <= 0 or isInPz() or now < espAtiva then espTenta = nil return end
  if now < espProx then return end
  if espTenta and now - espDesde >= 500 then espPula[espTenta] = now + 1000 espTenta = nil end
  for _, f in ipairs(FUGAS) do
    if vida <= f[3] and player:getLevel() >= f[2] and now >= (espAte[f[1]] or 0) and now >= (espPula[f[1]] or 0) then
      if espTenta ~= f[1] then espTenta, espDesde = f[1], now end
      espProx = now + 50 -- no ritmo da cura, senao ela toma a vez da fuga
      say(f[1])
      return
    end
  end
end

macro(1000, "Especiais", function()
  if isInPz() or player:getHealthPercent() < 70 or manapercent() < 60 then return end
  local alvo = g_game.getAttackingCreature()
  if not alvo or not alvo:isMonster() or getDistanceBetween(pos(), alvo:getPosition()) > 7 then return end
  for _, a in ipairs(ATAQUES) do
    if player:getLevel() >= a[2] and now >= (espAte[a[1]] or 0) then
      say(a[1])
      delay(3000)
      return
    end
  end
end)

macro(50, "Cura", function()
  local vida = player:getHealthPercent()
  fugir(vida)
  if vida > 90 then return end
  say(player:getLevel() >= 175 and "big regeneration" or "regeneration")
end)

macro(500, "Buff e speed", function()
  if isInPz() then return end
  if not g_game.getAttackingCreature() then return end
  local aura = player:getOutfit().aura or 0
  local tem = aura == 0 and 0 or aura == 525 and 1 or aura == 524 and 2 or 3
  if pode(400, 110, 3000) and tem < 3 then say("ultimate power up") delay(2000)
  elseif pode(250, 80, 8000) and tem < 2 then say("giga power up") delay(2000)
  elseif pode(100, 50, 2500) and tem < 1 then say("big power up") delay(2000) end
end)

-- powerdown gasta o ki pra subir o ki level: so com ki cheio e sem luta
macro(500, "Treinar ki", function()
  if player:getLevel() < 25 or manapercent() < 95 or g_game.getAttackingCreature() then return end
  -- primeiro o speed, depois seca o ki
  if faltaSpeed() and now - semSpeed < 15000 then return end
  -- com monstro na tela guarda o ki pro combo
  for _, c in ipairs(getSpectators()) do if c:isMonster() and not isInPz() then return end end
  say("powerdown")
  delay(1500)
end)
