
# MatrizLuna 🌙

Uma biblioteca completa de operações matriciais para **Luau**.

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
> **Nota:** Para projetos Luau, use arquivos `.luau` e configure seu ambiente para rodar Luau.

### Criação de matrizes

```lua
local A = matriz.new(3, 3, 0) -- Matriz 3x3 de zeros
local B = matriz.new(2, 4, 5) -- Matriz 2x4 de cincos
local C = matriz.new(2, 3, function(i, j) return i + j end) -- Função inicializadora

-- Matrizes especiais
local I = matriz.identity(3)  -- Identidade 3x3
local Z = matriz.zeros(2, 4)  -- 2x4 de zeros
local O = matriz.ones(3, 3)   -- 3x3 de uns
```

### Operações básicas

```lua
local A = matriz.new(2, 2, 1)
local B = matriz.new(2, 2, 2)

local sum = A + B
local diff = A - B
local scaled = 3 * A
local product = A * B
local neg = -A
```

### Acesso e modificação

```lua
local M = matriz.new(3, 3, 0)
M:set(1, 1, 10)
local val = M:get(1, 1)
M:modify(function(i, j, v) return v * 2 end)
M:modify(5)
```

### Informações da matriz

```lua
local M = matriz.new(3, 4, 1)
local rows, cols = M:size()
local isSquare = M:isSquare()
local T = M:transpose()
```

### Impressão

```lua
local M = matriz.new(2, 3, function(i, j) return i * j end)
print(M)
-- Saída:
-- | 0.00  0.00  0.00 |
-- | 0.00  1.00  2.00 |
```

## Exemplos

### Exemplo básico

```lua
local matriz = require("matriz")
local A = matriz.new(2, 2, 1)
local B = matriz.new(2, 2, 2)
local sum = A + B
local product = A * B
print("A + B:") print(sum)
print("A * B:") print(product)
```

### Exemplo avançado

```lua
local matriz = require("matriz")
local M = matriz.new(3, 3, function(i, j)
    if i == j then return 1 else return 0 end
end)
M:set(1, 2, 5)
M:set(2, 3, -2)
local T = M:transpose()
print("Matriz original:") print(M)
print("Transposta:") print(T)
```

## Tratamento de erros

A biblioteca valida:

- Dimensões compatíveis para operações
- Índices de acesso à matriz
- Multiplicação de inversos por zero
- Parâmetros de entrada

```lua
local A = matriz.new(2, 3, 1)
local B = matriz.new(3, 2, 1)
-- local sum = A + B  -- Erro!
local product = A * B  -- OK!
```

## Licença

Veja o arquivo LICENSE para detalhes.
