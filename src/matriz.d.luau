-- area de definições

export type modMatriz = (i: number, j: number) -> matrizProps

export type matrizProps = {
    Quadrad: boolean?,
    nrows: number,
    ncols: number,
    data: { [number]: { [number]: number } }
}

return {}