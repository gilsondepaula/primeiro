# Checklist de Testes no Excel

## 1. Preparação

- [ ] Criar ou abrir `LAYOUTADOR.xlsm`.
- [ ] Importar todos os módulos `.bas` da pasta `vba_modules/`.
- [ ] Executar `Debug > Compile VBAProject` no Editor VBA.
- [ ] Salvar o arquivo como `.xlsm`.
- [ ] Ativar macros ao abrir o arquivo.

## 2. Estrutura das abas

- [ ] Executar `Criar_Estrutura_Abas_Basica`.
- [ ] Confirmar existência das abas:
  - [ ] `BASE_IMPORTADA`
  - [ ] `parametros`
  - [ ] `LOG_GERACAO`
  - [ ] `ERROS_VALIDACAO`
- [ ] Confirmar cabeçalhos na linha 1 de cada aba.
- [ ] Confirmar parâmetros padrão criados na aba `parametros`.

## 3. Validação inicial

- [ ] Salvar o arquivo antes de validar.
- [ ] Executar `Validar_Estrutura_Sistema`.
- [ ] Confirmar mensagem de sucesso ou corrigir pendências exibidas.

## 4. Teste de importação

- [ ] Preencher `ARQUIVO_IMPORTACAO` com o caminho completo de um CSV de teste.
- [ ] Preencher `DELIMITADOR_IMPORTACAO` com `;` ou o delimitador correto.
- [ ] Executar `Executar_Apenas_Importacao`.
- [ ] Confirmar dados carregados em `BASE_IMPORTADA`.
- [ ] Confirmar registro em `LOG_GERACAO`.

## 5. Teste de tratamento

- [ ] Garantir que `BASE_IMPORTADA` possui cabeçalhos e dados.
- [ ] Executar `Executar_Apenas_Tratamento`.
- [ ] Confirmar CPF com 11 dígitos quando existir coluna `CPF`.
- [ ] Confirmar limpeza da coluna P para número de contrato, quando aplicável.
- [ ] Confirmar logs e eventuais erros em `ERROS_VALIDACAO`.

## 6. Teste dos layouts individualmente

- [ ] Executar `Gerar_Layout_CONSIGFACIL1`.
- [ ] Executar `Gerar_Layout_ZETRASOFT1`.
- [ ] Executar `Gerar_Layout_GOV_SC_PROPRIO`.
- [ ] Confirmar arquivos gerados na pasta configurada em `PASTA_SAIDA`.
- [ ] Conferir tamanho e conteúdo das primeiras linhas conforme `MAPA_LAYOUTS.md`.

## 7. Teste do fluxo completo

- [ ] Conferir parâmetros `LAYOUT_*_ATIVO` como `SIM` ou `NAO`.
- [ ] Executar `Executar_Fluxo_Completo`.
- [ ] Confirmar ordem esperada:
  - [ ] `Importar_Base_Remessa`
  - [ ] `Corrigir_Numero_Contrato_Coluna_P`
  - [ ] `Tratar_Buscar_Dados_Remessa`
  - [ ] Geração de layouts ativos
- [ ] Confirmar logs finais em `LOG_GERACAO`.
- [ ] Confirmar ausência de pendências críticas em `ERROS_VALIDACAO`.
