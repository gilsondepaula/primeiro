# Mapa de Layouts

Este documento descreve os layouts operacionais gerados pelos módulos VBA. As regras foram mantidas de forma parametrizada e centralizada para evitar duplicidade.

## Regras comuns

- Fonte de dados: aba `BASE_IMPORTADA`.
- Cabeçalho: linha 1.
- Saída: pasta definida no parâmetro `PASTA_SAIDA`.
- Nome de arquivo: parâmetro `ARQUIVO_<LAYOUT>` quando preenchido; caso contrário, `<LAYOUT>_aaaammdd_hhmmss.txt`.
- Texto: campos alfanuméricos são ajustados à esquerda e completados com espaços.
- Número: campos numéricos usam somente dígitos e são completados com zeros à esquerda.
- Contrato: usa o cabeçalho `CONTRATO`; se não existir, usa a coluna P como fallback.

## CONSIGFACIL1

Macro de geração direta: `Gerar_Layout_CONSIGFACIL1`.

Arquivo padrão: `CONSIGFACIL1_aaaammdd_hhmmss.txt`.

| Ordem | Campo | Origem | Tamanho | Regra |
| --- | --- | --- | --- | --- |
| 1 | CPF | `BASE_IMPORTADA[CPF]` | 11 | Numérico, zeros à esquerda. |
| 2 | Nome | `BASE_IMPORTADA[NOME]` | 40 | Texto, espaços à direita. |
| 3 | Contrato | `BASE_IMPORTADA[CONTRATO]` ou coluna P | 20 | Texto, espaços à direita. |
| 4 | Valor parcela | `BASE_IMPORTADA[VALOR_PARCELA]` | 10 | Numérico, zeros à esquerda. |

## ZETRASOFT1

Macro de geração direta: `Gerar_Layout_ZETRASOFT1`.

Arquivo padrão: `ZETRASOFT1_aaaammdd_hhmmss.txt`.

| Ordem | Campo | Origem | Tamanho | Regra |
| --- | --- | --- | --- | --- |
| 1 | Matrícula | `BASE_IMPORTADA[MATRICULA]` | 15 | Texto, espaços à direita. |
| 2 | CPF | `BASE_IMPORTADA[CPF]` | 11 | Numérico, zeros à esquerda. |
| 3 | Contrato | `BASE_IMPORTADA[CONTRATO]` ou coluna P | 20 | Texto, espaços à direita. |
| 4 | Prazo | `BASE_IMPORTADA[PRAZO]` | 3 | Numérico, zeros à esquerda. |
| 5 | Valor parcela | `BASE_IMPORTADA[VALOR_PARCELA]` | 10 | Numérico, zeros à esquerda. |

## GOV_SC_PROPRIO

Macro de geração direta: `Gerar_Layout_GOV_SC_PROPRIO`.

Arquivo padrão: `GOV_SC_PROPRIO_aaaammdd_hhmmss.txt`.

| Ordem | Campo | Origem | Tamanho | Regra |
| --- | --- | --- | --- | --- |
| 1 | Órgão | `BASE_IMPORTADA[ORGAO]` | 10 | Texto, espaços à direita. |
| 2 | Matrícula | `BASE_IMPORTADA[MATRICULA]` | 15 | Texto, espaços à direita. |
| 3 | CPF | `BASE_IMPORTADA[CPF]` | 11 | Numérico, zeros à esquerda. |
| 4 | Contrato | `BASE_IMPORTADA[CONTRATO]` ou coluna P | 20 | Texto, espaços à direita. |
| 5 | Valor parcela | `BASE_IMPORTADA[VALOR_PARCELA]` | 10 | Numérico, zeros à esquerda. |
