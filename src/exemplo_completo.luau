-- Exemplo completo da biblioteca MatrizLuna
-- Demonstra todas as funcionalidades disponíveis

local matriz = require("./matriz")
local Matriz = matriz  -- Para manter compatibilidade com o código existente

print("🌙 MatrizLuna - Demonstração Completa")
print("====================================\n")

-- 1. Criação de matrizes básicas
print("1. CRIAÇÃO DE MATRIZES")
print("----------------------")

local A = Matriz.new(2, 3, 1)
print("Matriz A (2x3 preenchida com 1):")
print(A)

local B = Matriz.new(2, 3, function(i, j) return i * j end)
print("Matriz B (2x3 com função i*j):")
print(B)

-- 2. Matrizes especiais
print("2. MATRIZES ESPECIAIS")
print("---------------------")

local I = Matriz.identity(3)
print("Matriz Identidade 3x3:")
print(I)

local Z = Matriz.zeros(2, 4)
print("Matriz de zeros 2x4:")
print(Z)

local O = Matriz.ones(3, 2)
print("Matriz de uns 3x2:")
print(O)

-- 3. Operações aritméticas
print("3. OPERAÇÕES ARITMÉTICAS")
print("------------------------")

local C = Matriz.new(2, 3, 2)
local D = Matriz.new(2, 3, 1)

print("Matriz C (2x3 preenchida com 2):")
print(C)
print("Matriz D (2x3 preenchida com 1):")
print(D)

local sum = C + D
print("C + D:")
print(sum)

local diff = C - D
print("C - D:")
print(diff)

local negC = -C
print("Negação de C:")
print(negC)

-- 4. Multiplicação
print("4. MULTIPLICAÇÃO")
print("----------------")

local scalar_mult = 3 * C
print("3 * C (multiplicação escalar):")
print(scalar_mult)

-- Multiplicação de matrizes
local E = Matriz.new(3, 2, function(i, j) return i + j end)
print("Matriz E (3x2):")
print(E)

local matrix_mult = C * E
print("C * E (multiplicação de matrizes):")
print(matrix_mult)

-- 5. Multiplicação de inversos inteiros
print("5. MULTIPLICAÇÃO DE INVERSOS INTEIROS")
print("------------------------------------")

local F = Matriz.new(2, 2, 10)
print("Matriz F (2x2 preenchida com 10):")
print(F)

local div_result = F // 3
print("F // 3 (multiplicação de inversos inteiros por escalar):")
print(div_result)

-- 6. Acesso e modificação
print("6. ACESSO E MODIFICAÇÃO")
print("-----------------------")

local G = Matriz.new(3, 3, 0)
print("Matriz G inicial (3x3 de zeros):")
print(G)

-- Modificar elementos individuais
G:set(1, 1, 10)
G:set(2, 2, 20)
G:set(3, 3, 30)
print("G após modificar diagonal principal:")
print(G)

-- Obter valores específicos
print("Valor em G(1,1):", G:get(1, 1))
print("Valor em G(2,2):", G:get(2, 2))

-- Modificar toda a matriz com função
G:modify(function(i, j, val) 
    return val + i + j 
end)
print("G após aplicar função (val + i + j):")
print(G)

-- 7. Transposição
print("7. TRANSPOSIÇÃO")
print("---------------")

local H = Matriz.new(2, 4, function(i, j) return i * 10 + j end)
print("Matriz H (2x4):")
print(H)

local H_T = H:transpose()
print("Transposta de H (4x2):")
print(H_T)

-- 8. Informações da matriz
print("8. INFORMAÇÕES DA MATRIZ")
print("------------------------")

local rows, cols = H:size()
print("Dimensões de H:", rows .. "x" .. cols)
print("H é quadrada?", H:isSquare() and "Sim" or "Não")

local I3 = Matriz.identity(3)
local i_rows, i_cols = I3:size()
print("Dimensões da identidade:", i_rows .. "x" .. i_cols)
print("Identidade é quadrada?", I3:isSquare() and "Sim" or "Não")

-- 9. Comparação de matrizes
print("9. COMPARAÇÃO DE MATRIZES")
print("-------------------------")

local M1 = Matriz.new(2, 2, 5)
local M2 = Matriz.new(2, 2, 5)
local M3 = Matriz.new(2, 2, 3)

print("M1 == M2?", M1 == M2 and "Sim" or "Não")
print("M1 == M3?", M1 == M3 and "Sim" or "Não")

-- 10. Tratamento de erros
print("10. TRATAMENTO DE ERROS")
print("-----------------------")

print("Demonstrando validação de dimensões para soma...")
local err_A = Matriz.new(2, 3, 1)
local err_B = Matriz.new(3, 2, 1)

local success, error_msg = pcall(function()
    return err_A + err_B  -- Isso causará erro
end)

if not success then
    print("Erro capturado:", error_msg)
end

print("Demonstrando validação de índices...")
success, error_msg = pcall(function()
    return err_A:get(5, 5)  -- Índice fora dos limites
end)

if not success then
    print("Erro capturado:", error_msg)
end

