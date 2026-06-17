# Estrutura de Abas do LAYOUTADOR DE REMESSAS

## BASE_IMPORTADA

Aba de entrada e trabalho da remessa.

### Cabeçalhos mínimos

| Coluna | Cabeçalho | Uso |
| --- | --- | --- |
| A | `CPF` | CPF do servidor/cliente. |
| B | `NOME` | Nome do servidor/cliente. |
| C | `MATRICULA` | Matrícula funcional. |
| D | `ORGAO` | Órgão/convênio de origem. |
| E | `VALOR_PARCELA` | Valor de parcela em formato numérico. |
| F | `PRAZO` | Quantidade de parcelas. |
| G | `CONTRATO` | Número do contrato. |
| P | contrato alternativo | Tratado por `Corrigir_Numero_Contrato_Coluna_P` quando aplicável. |

## parametros

Aba de configuração do sistema.

| Coluna | Cabeçalho | Uso |
| --- | --- | --- |
| A | `CHAVE` | Nome do parâmetro. |
| B | `VALOR` | Valor configurado. |
| C | `DESCRICAO` | Explicação do parâmetro. |

Parâmetros criados automaticamente por `Criar_Estrutura_Abas_Basica`:

- `ARQUIVO_IMPORTACAO`
- `DELIMITADOR_IMPORTACAO`
- `PASTA_SAIDA`
- `LAYOUT_CONSIGFACIL1_ATIVO`
- `LAYOUT_ZETRASOFT1_ATIVO`
- `LAYOUT_GOV_SC_PROPRIO_ATIVO`
- `ARQUIVO_CONSIGFACIL1`
- `ARQUIVO_ZETRASOFT1`
- `ARQUIVO_GOV_SC_PROPRIO`

## LOG_GERACAO

Aba de auditoria de execução.

| Coluna | Cabeçalho | Uso |
| --- | --- | --- |
| A | `DATA_HORA` | Data e hora do evento. |
| B | `ETAPA` | Etapa executada. |
| C | `STATUS` | `INFO`, `OK`, `AVISO` ou outro status. |
| D | `MENSAGEM` | Detalhe da execução. |

## ERROS_VALIDACAO

Aba de pendências e erros encontrados.

| Coluna | Cabeçalho | Uso |
| --- | --- | --- |
| A | `DATA_HORA` | Data e hora do erro. |
| B | `ETAPA` | Etapa que registrou a pendência. |
| C | `LINHA` | Linha de origem, quando aplicável. |
| D | `CAMPO` | Campo relacionado. |
| E | `MENSAGEM` | Descrição da pendência. |
