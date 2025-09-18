## Guia rápido para montar o .pbix

Este guia monta um relatório no estilo do exemplo informado, usando a aba 1 do arquivo `dataset.xlsx` com as colunas: `Data` (date), `Valor` (number), `Categoria` (text), `Regiao` (text).

### 1) Importar a tabela Fato (Power Query M)
No Power BI Desktop:
- Página Inicial > Obter dados > Consulta nula
- Página Inicial > Avançado (Editor Avançado) > cole o conteúdo de `Queries-Fato.pq`
- Renomeie a consulta para `Fato`

### 2) Criar Tabela Calendário (DAX)
Modelagem > Nova tabela e cole a DAX de `DAX-Calendario.dax`.
Relacione `Calendario[Date]` com `Fato[Data]` (1:*). Defina a direção padrão.

### 3) Criar Medidas (DAX)
Modelagem > Nova medida e cole as medidas de `DAX-Measures.dax` (uma por vez ou todas juntas). Ajuste formato:
- `Total Valor`: Moeda
- `Ticket Médio`: Moeda
- `Var% vs LY`: Percentual com 1 casa

### 4) Aplicar Tema (opcional)
Exibir > Tema > Procurar temas > selecione `Theme.json`.

### 5) Montar os visuais (layout de 1 página)
- Título (texto): Nome do relatório + período atual
- Cards (4): `Total Valor`, `Qtd Registros`, `Ticket Médio`, `Var% vs LY`
  - Formatação: Fonte 18, negrito; casas decimais 0; `Var% vs LY` em % com 1 casa
  - Mostrar rótulo e categoria. Cor do valor: #222222
- Linha (tendência):
  - Visual: Linha
  - Eixo: `Calendario[MesAno]` (Classificar por `Calendario[MesNum]`)
  - Valores: `Total Valor` e opcional `Total Valor YTD`
  - Formatação: linhas com espessura 2, marcadores desligados, rótulos de dados desligados
- Barras por Categoria:
  - Visual: Colunas agrupadas
  - Eixo: `Fato[Categoria]`
  - Valor: `Total Valor`
  - Ordenar: `Total Valor` decrescente; mostrar rótulos; eixo Y com separador de milhar
- Barras por Região:
  - Visual: Colunas agrupadas (ou mapa preenchido se houver UF)
  - Eixo: `Fato[Regiao]`
  - Valor: `Total Valor`
  - Ordenar: `Total Valor` decrescente
- Slicers:
  - Data: `Calendario[Date]` em modo "Data relativa" (últimos 12 meses) ou intervalo
  - Categoria: Dropdown
  - Regiao: Dropdown
  - Interações: garantir que todos afetem todos os visuais (Formato > Editar interações)

### 6) Publicar
Arquivo > Publicar. No serviço, use Compartilhar > Publicar na web para obter link de visualização.

Observações:
- O script de consulta assume que a primeira aba do Excel contém os dados. Se não for o caso, ajuste o índice da aba.
- Tipos de dados já vêm definidos no M, mas revise no Modelo.


