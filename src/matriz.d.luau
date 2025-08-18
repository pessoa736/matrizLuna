-- area de definições

export type modMatriz = (i: number, j: number) -> matrizProps

export type matrizProps = {
    Quadrad: boolean?,
    nrows: number,
    ncols: number,
    data: { [number]: { [number]: number } }
}

export type TMatriz = {
    __index: TMatriz?,
    __tostring: ((m: matrizProps) -> string)?,
    __add: ((a: matrizProps, b: matrizProps) -> matrizProps)?,
    __sub: ((a: matrizProps, b: matrizProps) -> matrizProps)?,
    __mul: ((a: matrizProps | number, b: matrizProps | number) -> matrizProps)?,
    __div: ((a: matrizProps & number, b: matrizProps | number) -> matrizProps)?,
    __idiv: ((a: matrizProps & number, b: matrizProps & number) -> matrizProps)?,
    __unm: ((m: matrizProps) -> matrizProps)?,
    __eq: ((a: matrizProps, b: matrizProps) -> boolean)?,
    new: ((cols: number, rows: number, initial: modMatriz | number) -> matrizProps)?,
    get: ((m: matrizProps, i: number, j: number) -> number)?,
    set: ((m: matrizProps, i: number, j: number, v: number) -> matrizProps)?,
    modify: ((m: matrizProps, v: number | ((i: number, j: number, value: number) -> number)) -> matrizProps)?,
    transpose: ((m: matrizProps) -> matrizProps)?,
    identity: ((n: number) -> matrizProps)?,
    zeros: ((rows: number, cols: number) -> matrizProps)?,
    ones: ((rows: number, cols: number) -> matrizProps)?,
    size: ((m: matrizProps) -> (number, number))?,
    isSquare: ((m: matrizProps) -> boolean)?
}

return {}