# LAYOUTADOR DE REMESSAS

Entrega operacional em VBA para uso no Excel por meio do arquivo `LAYOUTADOR.xlsm`.

## Objetivo

O sistema importa uma base de remessa, executa tratamentos mínimos e gera arquivos de layout parametrizados para:

- `CONSIGFACIL1`
- `ZETRASOFT1`
- `GOV_SC_PROPRIO`

Os módulos ficam na pasta `vba_modules/` e devem ser importados no Editor VBA do Excel.

## Como criar o arquivo LAYOUTADOR.xlsm

1. Abra o Microsoft Excel.
2. Crie uma pasta de trabalho em branco.
3. Salve o arquivo como **Pasta de Trabalho Habilitada para Macro do Excel (*.xlsm)**.
4. Use o nome `LAYOUTADOR.xlsm`.
5. Salve o arquivo em uma pasta local; o sistema usa `ThisWorkbook.Path` para localizar a pasta de saída.

## Como importar os módulos .bas pelo Editor VBA

1. Abra o arquivo `LAYOUTADOR.xlsm`.
2. Pressione `ALT + F11` para abrir o Editor VBA.
3. No menu, clique em `File > Import File...`.
4. Importe todos os arquivos `.bas` da pasta `vba_modules/`.
5. Salve o projeto VBA.
6. Volte ao Excel e ative macros, se solicitado.

## Módulos VBA que devem ser importados

- `vba_modules/modPrincipal.bas`
- `vba_modules/modUtilitarios.bas`
- `vba_modules/modImportacao.bas`
- `vba_modules/modTratamento.bas`
- `vba_modules/modLayoutsUtil.bas`
- `vba_modules/modLayoutConsigfacil.bas`
- `vba_modules/modLayoutZetrasoft.bas`
- `vba_modules/modLayoutGovScProprio.bas`

## Abas obrigatórias no Excel

Crie manualmente ou execute primeiro a macro `Criar_Estrutura_Abas_Basica`:

- `BASE_IMPORTADA`
- `parametros`
- `LOG_GERACAO`
- `ERROS_VALIDACAO`

## Colunas obrigatórias por aba

### BASE_IMPORTADA

Cabeçalhos mínimos na linha 1:

- `CPF`
- `NOME`
- `MATRICULA`
- `ORGAO`
- `VALOR_PARCELA`
- `PRAZO`
- `CONTRATO`

Observação: a macro `Corrigir_Numero_Contrato_Coluna_P` também trata a coluna P como número de contrato quando houver dados nessa posição.

### parametros

Cabeçalhos na linha 1:

- Coluna A: `CHAVE`
- Coluna B: `VALOR`
- Coluna C: `DESCRICAO`

### LOG_GERACAO

Cabeçalhos na linha 1:

- `DATA_HORA`
- `ETAPA`
- `STATUS`
- `MENSAGEM`

### ERROS_VALIDACAO

Cabeçalhos na linha 1:

- `DATA_HORA`
- `ETAPA`
- `LINHA`
- `CAMPO`
- `MENSAGEM`

## Como configurar a aba parametros

A macro `Criar_Estrutura_Abas_Basica` cria os parâmetros padrão sem apagar dados existentes.

Parâmetros principais:

| CHAVE | VALOR esperado | Descrição |
| --- | --- | --- |
| `ARQUIVO_IMPORTACAO` | Caminho completo do CSV | Arquivo a importar para `BASE_IMPORTADA`. |
| `DELIMITADOR_IMPORTACAO` | `;` | Delimitador do arquivo de entrada. |
| `PASTA_SAIDA` | Caminho de pasta | Pasta onde os arquivos de layout serão gravados. |
| `LAYOUT_CONSIGFACIL1_ATIVO` | `SIM` ou `NAO` | Controla geração no fluxo completo. |
| `LAYOUT_ZETRASOFT1_ATIVO` | `SIM` ou `NAO` | Controla geração no fluxo completo. |
| `LAYOUT_GOV_SC_PROPRIO_ATIVO` | `SIM` ou `NAO` | Controla geração no fluxo completo. |
| `ARQUIVO_CONSIGFACIL1` | Nome opcional | Nome fixo opcional do arquivo. |
| `ARQUIVO_ZETRASOFT1` | Nome opcional | Nome fixo opcional do arquivo. |
| `ARQUIVO_GOV_SC_PROPRIO` | Nome opcional | Nome fixo opcional do arquivo. |

## Como executar a macro principal

1. No Excel, pressione `ALT + F8`.
2. Execute primeiro `Criar_Estrutura_Abas_Basica`.
3. Preencha ou revise a aba `parametros`.
4. Execute `Validar_Estrutura_Sistema`.
5. Execute `Executar_Fluxo_Completo`.

## Como testar cada etapa

- `Executar_Apenas_Importacao`: testa somente a importação do arquivo configurado em `ARQUIVO_IMPORTACAO`.
- `Executar_Apenas_Tratamento`: testa a correção da coluna P e normalização básica de CPF/NOME.
- `Executar_Apenas_Layouts`: testa geração dos layouts ativos usando os dados já existentes em `BASE_IMPORTADA`.
- `Gerar_Layout_CONSIGFACIL1`: testa somente o layout `CONSIGFACIL1`.
- `Gerar_Layout_ZETRASOFT1`: testa somente o layout `ZETRASOFT1`.
- `Gerar_Layout_GOV_SC_PROPRIO`: testa somente o layout `GOV_SC_PROPRIO`.

## Macro que executa o sistema completo

Use `Executar_Fluxo_Completo` para executar, nesta ordem:

1. `Importar_Base_Remessa`
2. `Corrigir_Numero_Contrato_Coluna_P`
3. `Tratar_Buscar_Dados_Remessa`
4. Geração de todos os layouts parametrizados ativos
