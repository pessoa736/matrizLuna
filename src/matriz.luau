local types = require("matriz.d")

type matrizProps = types.matrizProps
type modMatriz = types.modMatriz


-- Definição da "classe" Matriz
local Matriz = {}
Matriz.__index = Matriz


-- function apenas para definir a o rdem da matriz
local createMatriz = function(rows: number, cols: number): matrizProps
    local isNotSquareMatriz = cols ~= rows and cols ~= nil
    local m : matrizProps = {
        nrows = rows, 
        ncols = isNotSquareMatriz and cols or rows, 
        data = {}
    } 

    return m
end


function Matriz.new(
        cols: number, 
        rows: number, 
        initial: modMatriz | number
    )
    : modMatriz
    

    local m = createMatriz(cols, rows)

    for i = 1, m.nrows do
        m.data[i] = {}
        for j = 1, m.ncols do
          
            if type(initial) == "function" then
                m.data[i][j] = initial(i, j)
            else
                m.data[i][j] = initial 
            end

        end
    end
    
    setmetatable(m, Matriz)
    
    return m
end


function Matriz.get(m: matrizProps, i: number, j: number)

    if i < 1 or i > m.nrows or j < 1 or j > m.ncols then
        error("Índices fora dos limites da matriz")
    end

    return m.data[i][j]
end


function Matriz.set(m: matrizProps, i: number, j: number, v: number)

    if i < 1 or i > m.nrows or j < 1 or j > m.ncols then
        error("Índices fora dos limites da matriz")
    end

    m.data[i][j] = v or 0
    return m
end



function Matriz.__tostring(m: matrizProps)
    local s = ""

    for i = 1, m.nrows do
        s ..= "| "
        for j = 1, m.ncols do
            s ..= string.format("%.2f", m.data[i][j]) .. "\t"
        end
        s ..= "|\n"
    end
    
    return s
end



function Matriz.modify(m: matrizProps, v: number | ((i: number, j: number, value: number) -> number))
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



function Matriz.__add(a: matrizProps, b: matrizProps)
    if a.nrows ~= b.nrows or a.ncols ~= b.ncols then
        error("As matrizes devem ter as mesmas dimensões para adição.")
    end

    local result = Matriz.new(a.nrows, a.ncols, 
        function(i, j)
            return a.data[i][j] + b.data[i][j]
        end
    )

    setmetatable(result, Matriz)
    return result
end



function Matriz.__sub(a: matrizProps, b: matrizProps)
    
    if a.nrows ~= b.nrows or a.ncols ~= b.ncols then
        error("As matrizes devem ter as mesmas dimensões para subtração.")
    end

    local result = Matriz.new(a.nrows, a.ncols, 
        function(i, j)
            return a.data[i][j] - b.data[i][j]
        end
    )

    setmetatable(result, Matriz)
    return result
end




function Matriz.__mul(a: matrizProps | number, b: matrizProps | number)

    if type(a) == "number" and type(b) == "table" and b.data then

        -- Multiplicação escalar: número * matriz
        local result = Matriz.new(b.nrows, b.ncols, 
            function(i, j)
                return a * b.data[i][j]
            end
        )
        setmetatable(result, Matriz)
        return result

    elseif type(b) == "number" and type(a) == "table" and a.data then

        -- Multiplicação escalar: matriz * número
        local result = Matriz.new(a.nrows, a.ncols, 
            function(i, j)
                return a.data[i][j] * b
            end
        )
        
        setmetatable(result, Matriz)
        return result

    elseif type(a) == "table" and type(b) == "table" and a.data and b.data then
        
        -- Multiplicação de matrizes
        if a.ncols ~= b.nrows then
            error("Dimensões incompatíveis para multiplicação de matrizes. Matriz A tem " .. a.ncols .. " colunas, mas matriz B tem " .. b.nrows .. " linhas.")
        end

        local result = Matriz.new(a.nrows, b.ncols,
            function(i, j)
                local sum = 0
                for k = 1, a.ncols do
                    sum = sum + a.data[i][k] * b.data[k][j]
                end
                return sum
            end
        )

        setmetatable(result, Matriz)
        return result
    else
        error("Operação de multiplicação não suportada entre os tipos fornecidos.")
    end
end


function Matriz.__div(a: matrizProps | number, b: matrizProps | number)

    if type(a) == "table" and type(b) == "number" then
        local _b = (1 / b)
        return a * _b
    else
        ---- daqui para baixo ainda em modificação
        local _b = Matriz.new(b.ncols, b.nrows, function(i, j)
            if b.data[i][j] == 0 then
                error("Divisão de inversos por zero na posição (" .. i .. ", " .. j .. ")")
            end
            return 1 / b.data[i][j]
        end)
        return _b * a
    end
end


function Matriz.__unm(m)
    local result = Matriz.new(m.nrows, m.ncols)
    for i = 1, m.nrows do
        for j = 1, m.ncols do
            result.data[i][j] = -m.data[i][j]
        end
    end
    return result
end

function Matriz.__eq(a, b)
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

function Matriz.transpose(self)
    local result = Matriz.new(self.ncols, self.nrows)
    for i = 1, self.nrows do
        for j = 1, self.ncols do
            result.data[j][i] = self.data[i][j]
        end
    end
    return result
end

-- Adicionar métodos estáticos para criação especial
function Matriz.identity(n)
    local m = Matriz.new(n, n)
    for i = 1, n do
        m.data[i][i] = 1
    end
    return m
end

function Matriz.zeros(rows, cols)
    return Matriz.new(rows, cols or rows, 0)
end

function Matriz.ones(rows, cols)
    return Matriz.new(rows, cols or rows, 1)
end

-- Método para obter dimensões
function Matriz.size(m)
    return m.nrows, m.ncols
end

-- Verificação se a matriz é quadrada
function Matriz.isSquare(m)
    return m.nrows == m.ncols
end

-- Fazer a biblioteca retornar a classe Matriz
return Matriz