-- Demonstração do novo modo de importação da biblioteca MatrizLuna
-- Agora é possível importar simplesmente como: matriz = require('matriz')

print("🌙 MatrizLuna - Nova Sintaxe de Importação")
print("==========================================\n")

-- Importação simples e intuitiva
local matriz = require('matriz')

print("1. Importação realizada com: local matriz = require('matriz')")
print("2. Agora todas as funções estão disponíveis através do objeto 'matriz'")
print()

-- Criando matrizes com a nova sintaxe
print("Criando matrizes:")
local A = matriz.new(2, 2, 5)
local B = matriz.identity(2)

print("Matriz A (2x2 preenchida com 5):")
print(A)

print("Matriz identidade B:")
print(B)

-- Operações
local soma = A + B
local produto = A * B

print("A + B:")
print(soma)

print("A * B:")
print(produto)

-- Informações
local rows, cols = A:size()
print("Dimensões de A:", rows .. "x" .. cols)
print("A é quadrada?", A:isSquare() and "Sim" or "Não")

-- Matrizes especiais
local zeros = matriz.zeros(2, 3)
local ones = matriz.ones(3, 2)

print("Matriz de zeros 2x3:")
print(zeros)

print("Matriz de ones 3x2:")
print(ones)

