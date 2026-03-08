display.setDefault("background", 0, 0.5, 1) -- Azul claro
-------------------------------------------------
local titulo = display.newText({
    text = "Calculadora de IMC",
    x = display.contentCenterX,
    y = 40,
    font = native.systemFontBold,
    fontSize = 28
})
titulo:setFillColor(1)
-------------------------------------------------
-----------------------------------------
local peso = native.newTextField(display.contentCenterX, 100, 220, 40)
peso.placeholder = "Peso (kg)"
peso.inputType = "decimal"
local altura = native.newTextField(display.contentCenterX, 160, 220, 40)
altura.placeholder = "Altura (m)"
altura.inputType = "decimal"

local ultimoRegistro = "No hay registros"

local resultado = display.newText({
    text = "IMC: --",
    x = display.contentCenterX,
    y = 230,
    font = native.systemFont,
    fontSize = 22
})
resultado:setFillColor(1)
-- FUNCION PARA CALCULAR IMC
-------------------------------------------------
local function calcularIMC()
local p = tonumber(peso.text)
local h = tonumber(altura.text)
-- Validaciones
if peso.text == "" or altura.text == "" then
    resultado.text = "Completa todos los campos"
return
end
if not p or not h then
    resultado.text = "Usa solo números"
return
end
if h <= 0 then
    resultado.text = "Altura invalida"
return
end
-- Cálculo del IMC
local imc = p / (h * h)
imc = math.floor(imc * 10) / 10 -- Redondeo 1 decimal
-- Clasificacion
local categoria = ""
if imc < 18.5 then
    categoria = "Bajo peso"
    resultado:setFillColor(1, 0, 0)
elseif imc < 25 then
    categoria = "Peso normal"
    resultado:setFillColor(0, 1, 0)
elseif imc < 30 then
    categoria = "Sobrepeso"
    resultado:setFillColor(1, 1, 0)
else
    categoria = "Obesidad"
    resultado:setFillColor(1, 0, 0)
end
resultado.text = "IMC: " .. imc .. " (" .. categoria .. ")"
ultimoRegistro = resultado.text
end
-- FUNCION PARA LIMPIAR CAMPOS
-------------------------------------------------
local function limpiar()
    peso.text = ""
    altura.text = ""
    resultado.text = "IMC: --"
end

local function verUltimo()
    local path = system.pathForFile("ultimo_imc.txt", system.DocumentsDirectory)
    local file, errorString = io.open(path, "r")
    if file then
        local contenido = file:read("*a")
        io.close(file)
        resultado.text = "Último guardado:\n" .. contenido
        resultado:setFillColor(1) -- Blanco para diferenciar
    else
        resultado.text = "No hay registros"
    end
end

-- BOTON CALCULAR
-------------------------------------------------
local btnCalcular = display.newText({
text = "Calcular IMC",
x = display.contentCenterX,
y = 290,
font = native.systemFontBold,
fontSize = 24
})
btnCalcular:setFillColor(0, 1, 0)
btnCalcular:addEventListener("tap", calcularIMC)
-------------------------------------------------
-- BOTON LIMPIAR
-------------------------------------------------
local btnLimpiar = display.newText({
text = "Limpiar",
x = display.contentCenterX,
y = 340,
font = native.systemFontBold,
fontSize = 22
})
local btnVer = display.newText({
    text = "Ver Último Registro",
    x = display.contentCenterX,
    y = 390,
    font = native.systemFontBold,
    fontSize = 22
})

btnLimpiar:setFillColor(1, 1, 0)
btnLimpiar:addEventListener("tap", limpiar)
btnVer:setFillColor(0, 0.8, 1)
btnVer:addEventListener("tap", verUltimo)