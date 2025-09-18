let
    Fonte = Excel.Workbook(File.Contents("..\\dataset.xlsx"), null, true),
    PrimeiraAba = Fonte{0}[Data],
    Promovidas = Table.PromoteHeaders(PrimeiraAba, [PromoteAllScalars=true]),
    Tipos = Table.TransformColumnTypes(Promovidas,{
        {"Data", type date},
        {"Valor", type number},
        {"Categoria", type text},
        {"Regiao", type text}
    }),
    ColunasNecessarias = Table.SelectColumns(Tipos,{"Data","Valor","Categoria","Regiao"}, MissingField.Ignore)
in
    ColunasNecessarias

