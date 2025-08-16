# MatrizLuna 🌙

Uma biblioteca completa de operações matriciais para Lua.

## Funcionalidades

- ✅ Criação de matrizes com dimensões personalizadas
- ✅ Operações matemáticas básicas (+, -, *, multiplicação (int ou float) de inversos)
- ✅ Multiplicação escalar e multiplicação de matrizes
- ✅ Transposição de matrizes
- ✅ Matrizes especiais (identidade, zeros, ones)
- ✅ Modificação de elementos com funções
- ✅ Validação robusta de parâmetros
- ✅ Formatação bonita para impressão

## Como usar

### Importação

```lua
local matriz = require("matriz")
```

### Criação de matrizes

```lua
-- Matriz 3x3 preenchida com zeros
local A = matriz.new(3, 3, 0)

-- Matriz 2x4 preenchida com valor específico
local B = matriz.new(2, 4, 5)

-- Matriz usando função inicializadora
local C = matriz.new(2, 3, function(i, j) 
    return i + j 
end)

-- Matrizes especiais
local I = matriz.identity(3)  -- Matriz identidade 3x3
local Z = matriz.zeros(2, 4)  -- Matriz 2x4 de zeros  
local O = matriz.ones(3, 3)   -- Matriz 3x3 de uns
```

### Operações básicas

```lua
local A = matriz.new(2, 2, 1)
local B = matriz.new(2, 2, 2)

-- Adição e subtração
local sum = A + B
local diff = A - B

-- Multiplicação escalar
local scaled = 3 * A

-- Multiplicação de matrizes
local product = A * B

-- Negação
local neg = -A
```

### Acesso e modificação

```lua
local M = matriz.new(3, 3, 0)

-- Definir valor em posição específica
M:set(1, 1, 10)

-- Obter valor de posição específica
local val = M:get(1, 1)  -- Retorna 10

-- Modificar toda a matriz
M:modify(function(i, j, currentValue)
    return currentValue * 2
end)

-- Ou definir valor constante para toda matriz
M:modify(5)
```

### Informações da matriz

```lua
local M = matriz.new(3, 4, 1)

-- Obter dimensões
local rows, cols = M:size()  -- rows = 3, cols = 4

-- Verificar se é quadrada
local isSquare = M:isSquare()  -- false

-- Transposição
local T = M:transpose()
```

### Impressão

```lua
local M = matriz.new(2, 3, function(i, j) return i * j end)
print(M)
-- Saída:
-- | 1.00  2.00    3.00    |
-- | 2.00  4.00    6.00    |
```

## Exemplos

### Exemplo básico
```lua
local matriz = require("matriz")

-- Criar duas matrizes
local A = matriz.new(2, 2, 1)
local B = matriz.new(2, 2, 2)

-- Operações
local sum = A + B
local product = A * B

print("A + B:")
print(sum)
print("A * B:")
print(product)
```

### Exemplo avançado
```lua
local matriz = require("matriz")

-- Criar matriz com função personalizada
local M = matriz.new(3, 3, function(i, j)
    if i == j then
        return 1  -- Diagonal principal
    else
        return 0  -- Outros elementos
    end
end)

-- Modificar alguns elementos
M:set(1, 2, 5)
M:set(2, 3, -2)

-- Calcular transposta
local T = M:transpose()

print("Matriz original:")
print(M)
print("Transposta:")
print(T)
```

## Tratamento de erros

A biblioteca inclui validação robusta:

- Verifica dimensões compatíveis para operações
- Valida índices de acesso à matriz
- Detecta multiplicação de inversos por zero
- Valida parâmetros de entrada

```lua
-- Exemplo de erro capturado
local A = matriz.new(2, 3, 1)
local B = matriz.new(3, 2, 1)

-- Isto gerará erro por dimensões incompatíveis para soma:
-- local sum = A + B  -- Erro!

-- Mas isto funcionará (multiplicação):
local product = A * B  -- OK!
```

## Licença

Veja o arquivo LICENSE para detalhes.
