local checkType = require("checkType")


-- Definição da "classe" Matrix
local Matrix = {}
Matrix.__index = Matrix

-- function apenas para definir a ordem da matriz
local createMatriz = function(...) 
    local args={...}
    local rows = args[1]
    local cols = args[2]
    
    -- Validação de entrada
    if not rows or type(rows) ~= "number" or rows <= 0 then
        error("Número de linhas deve ser um número positivo")
    end
    
    local isNotSquareMatriz = cols ~= rows and checkType(cols, "or", "number", "string")
    
    return {
        nrows = math.floor(rows), 
        ncols = isNotSquareMatriz and math.floor(cols) or math.floor(rows), 
        data = {}
    } 
end



function Matrix.new(...)
    local args = {...}
    local m = createMatriz(...)
    local initial = type(args[2]) == "function" and args[2] or (args[3] or 0)

    for i = 1, m.nrows do
        m.data[i] = {}
        for j = 1, m.ncols do
          if type(initial) == "function" then
            m.data[i][j] = initial(i, j)
          else
            m.data[i][j] = initial or 0
          end
        end
    end
    setmetatable(m, Matrix)
    return m
end

function Matrix.get(m, i, j)
    if i < 1 or i > m.nrows or j < 1 or j > m.ncols then
        error("Índices fora dos limites da matriz")
    end
    return m.data[i][j]
end

function Matrix.set(m, i, j, v)
    if i < 1 or i > m.nrows or j < 1 or j > m.ncols then
        error("Índices fora dos limites da matriz")
    end
    m.data[i][j] = v or 0
    return m
end

function Matrix.__tostring(m)
    local s = ""
    for i = 1, m.nrows do
        s = s .. "| "
        for j = 1, m.ncols do
            s = s .. string.format("%.2f", m.data[i][j]) .. "\t"
        end
        s = s .. "|\n"
    end
    return s
end

function Matrix.modify(m, v)
  for i = 1, m.nrows do
    for j = 1, m.ncols do
      if type(v) == "function" then
        m.data[i][j] = v(i, j, m.data[i][j])
      else
        m.data[i][j] = v
      end
    end
  end
  return m
end

function Matrix.__add(a, b)
    if a.nrows ~= b.nrows or a.ncols ~= b.ncols then
        error("As matrizes devem ter as mesmas dimensões para adição.")
    end
    local result = Matrix.new(a.nrows, a.ncols)
    for i = 1, a.nrows do
        for j = 1, a.ncols do
            result.data[i][j] = a.data[i][j] + b.data[i][j]
        end
    end
    return result
end

function Matrix.__sub(a, b)
    if a.nrows ~= b.nrows or a.ncols ~= b.ncols then
        error("As matrizes devem ter as mesmas dimensões para subtração.")
    end
    local result = Matrix.new(a.nrows, a.ncols)
    for i = 1, a.nrows do
        for j = 1, a.ncols do
            result.data[i][j] = a.data[i][j] - b.data[i][j]
        end
    end
    return result
end

function Matrix.__mul(a, b)
    if type(a) == "number" then
        -- Multiplicação escalar: número * matriz
        local result = Matrix.new(b.nrows, b.ncols)
        for i = 1, b.nrows do
            for j = 1, b.ncols do
                result.data[i][j] = a * b.data[i][j]
            end
        end
        return result
    elseif type(b) == "number" then
        -- Multiplicação escalar: matriz * número
        local result = Matrix.new(a.nrows, a.ncols)
        for i = 1, a.nrows do
            for j = 1, a.ncols do
                result.data[i][j] = a.data[i][j] * b
            end
        end
        return result
    else
        -- Multiplicação de matrizes
        if a.ncols ~= b.nrows then
            error("Dimensões incompatíveis para multiplicação de matrizes. Matriz A tem " .. a.ncols .. " colunas, mas matriz B tem " .. b.nrows .. " linhas.")
        end
        local result = Matrix.new(a.nrows, b.ncols)
        for i = 1, a.nrows do
            for j = 1, b.ncols do
                local sum = 0
                for k = 1, a.ncols do
                    sum = sum + a.data[i][k] * b.data[k][j]
                end
                result.data[i][j] = sum
            end
        end
        return result
    end
end


function Matrix.__idiv(a, b)
    if type(a) == "number" then
        local result = Matrix.new(b.nrows, b.ncols)
        for i = 1, b.nrows do
            for j = 1, b.ncols do
                if b.data[i][j] == 0 then
                    error("Multiplicação de inversos por zero na posição (" .. i .. ", " .. j .. ")")
                end
                result.data[i][j] = math.floor(a / b.data[i][j])
            end
        end
        return result
    elseif type(b) == "number" then
        if b == 0 then
            error("Multiplicação de inversos por zero")
        end
        local result = Matrix.new(a.nrows, a.ncols)
        for i = 1, a.nrows do
            for j = 1, a.ncols do
                result.data[i][j] = math.floor(a.data[i][j] / b)
            end
        end
        return result
    else
        error("Operação de multiplicação de inversos inteiros entre duas matrizes não suportada")
    end
end


function Matrix.__unm(m)
    local result = Matrix.new(m.nrows, m.ncols)
    for i = 1, m.nrows do
        for j = 1, m.ncols do
            result.data[i][j] = -m.data[i][j]
        end
    end
    return result
end

function Matrix.__eq(a, b)
    if a.nrows ~= b.nrows or a.ncols ~= b.ncols then
        return false
    end
    for i = 1, a.nrows do
        for j = 1, a.ncols do
            if a.data[i][j] ~= b.data[i][j] then
                return false
            end
        end
    end
    return true
end

function Matrix.transpose(self)
    local result = Matrix.new(self.ncols, self.nrows)
    for i = 1, self.nrows do
        for j = 1, self.ncols do
            result.data[j][i] = self.data[i][j]
        end
    end
    return result
end

-- Adicionar métodos estáticos para criação especial
function Matrix.identity(n)
    local m = Matrix.new(n, n)
    for i = 1, n do
        m.data[i][i] = 1
    end
    return m
end

function Matrix.zeros(rows, cols)
    return Matrix.new(rows, cols or rows, 0)
end

function Matrix.ones(rows, cols)
    return Matrix.new(rows, cols or rows, 1)
end

-- Método para obter dimensões
function Matrix.size(m)
    return m.nrows, m.ncols
end

-- Verificação se a matriz é quadrada
function Matrix.isSquare(m)
    return m.nrows == m.ncols
end

-- Fazer a biblioteca retornar a classe Matrix
return Matrix