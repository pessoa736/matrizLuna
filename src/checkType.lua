-- Módulo para verificação de tipos
local function checkTypes(var, operation, ...)
    local types = {...}
    
    -- Validação de parâmetros
    if not var or not operation or not types or #types == 0 then
        return false
    end
    
    local varType = type(var)

    if operation == "and" then
        -- Verifica se a variável satisfaz TODOS os tipos (normalmente não faz sentido)
        for _, expectedType in ipairs(types) do
            if varType ~= expectedType then
                return false
            end
        end
        return true

    elseif operation == "or" then
        -- Verifica se a variável satisfaz QUALQUER um dos tipos
        for _, expectedType in ipairs(types) do
            if varType == expectedType then
                return true
            end
        end
        return false
    else
        error("Operação inválida. Use 'and' ou 'or'")
    end
end

return checkTypes