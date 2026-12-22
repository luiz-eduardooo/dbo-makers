-- Atualizador: ao ligar o bot (e a cada 10 min), confere no GitHub se tem versao nova
-- desta config e, se tiver, baixa tudo e recarrega o bot sozinho.
-- Repositorio: https://github.com/luiz-eduardooo/dbo-makers
local BASE = "https://raw.githubusercontent.com/luiz-eduardooo/dbo-makers/main/"
local CONFIG = configDir:match("([^/]+)$")
-- pasta renomeada (ex.: "C18 2"): usa a config cujo nome comeca igual
local function acharConfig(configs)
  if type(configs[CONFIG]) == "table" then return CONFIG end
  for nome, lista in pairs(configs) do
    if type(lista) == "table" and CONFIG:lower():sub(1, #nome) == nome:lower() then return nome end
  end
end
local ARQ_VERSAO = configDir .. "/versao.txt"

local function versaoLocal()
  local ok, v = pcall(function() return tonumber(g_resources.readFileContents(ARQ_VERSAO)) end)
  return ok and v or 0
end
-- versao que este char carregou. Outro char da mesma pasta pode atualizar os arquivos antes:
-- ai o disco fica mais novo que a memoria e basta recarregar
local carregada = versaoLocal()
local function aviso(t) pcall(function() print("[Atualizador] " .. t) end) end

local baixando = false
local function atualizar(forcar)
  if baixando then return end
  if versaoLocal() > carregada then
    carregada = versaoLocal()
    aviso("outro char ja baixou a versao " .. carregada .. ", recarregando")
    schedule(1000, function() reload() end)
    return
  end
  baixando = true
  HTTP.get(BASE .. "manifest.json?t=" .. os.time(), function(data, err)
    local ok, m = pcall(function() return json.decode(data) end)
    if err or not ok or type(m) ~= "table" or type(m.configs) ~= "table" or not acharConfig(m.configs) then
      baixando = false
      return aviso("nao consegui ler a versao no GitHub (" .. tostring(err or "config fora da lista") .. ")")
    end
    local nova = tonumber(m.versao) or 0
    if nova <= versaoLocal() and not forcar then baixando = false return end
    -- baixa tudo primeiro; so grava se todos vierem (nunca fica meio atualizado)
    local origem = acharConfig(m.configs)
    local lista, dados, i = m.configs[origem], {}, 0
    local function proximo()
      i = i + 1
      if i > #lista then
        for _, f in ipairs(lista) do
          local pasta = f:match("^(.*)/[^/]+$")
          if pasta and not g_resources.directoryExists(configDir .. "/" .. pasta) then g_resources.makeDir(configDir .. "/" .. pasta) end
          g_resources.writeFileContents(configDir .. "/" .. f, dados[f])
        end
        g_resources.writeFileContents(ARQ_VERSAO, string.format("%d", nova))
        baixando = false
        carregada = nova
        aviso("atualizado pra versao " .. nova .. ", recarregando")
        schedule(1000, function() reload() end)
        return
      end
      local f = lista[i]
      HTTP.get(BASE .. origem .. "/" .. f:gsub(" ", "%%20") .. "?v=" .. nova, function(d, e)
        if e or type(d) ~= "string" or d:len() == 0 then
          baixando = false
          return aviso("falhou baixar " .. f .. ": fica na versao atual")
        end
        dados[f] = d
        proximo()
      end)
    end
    proximo()
  end)
end

schedule(3000, function() atualizar(false) end)
macro(10 * 60 * 1000, function() atualizar(false) end)
UI.Button("Atualizar agora", function() atualizar(true) end)
