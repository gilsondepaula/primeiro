# Como importar os módulos VBA no Excel

## Passo a passo

1. Abra o Microsoft Excel.
2. Crie uma pasta de trabalho em branco ou abra `LAYOUTADOR.xlsm`.
3. Salve como `LAYOUTADOR.xlsm` usando o tipo **Pasta de Trabalho Habilitada para Macro do Excel (*.xlsm)**.
4. Pressione `ALT + F11` para abrir o Editor VBA.
5. No Editor VBA, clique no projeto do arquivo `LAYOUTADOR.xlsm`.
6. Acesse `File > Import File...`.
7. Selecione um arquivo `.bas` da pasta `vba_modules/` e confirme.
8. Repita `File > Import File...` até importar todos os módulos:
   - `modPrincipal.bas`
   - `modUtilitarios.bas`
   - `modImportacao.bas`
   - `modTratamento.bas`
   - `modLayoutsUtil.bas`
   - `modLayoutConsigfacil.bas`
   - `modLayoutZetrasoft.bas`
   - `modLayoutGovScProprio.bas`
9. No menu do Editor VBA, use `Debug > Compile VBAProject` para validar compilação.
10. Salve o arquivo.
11. Feche e reabra o Excel se necessário.
12. Ative macros quando o Excel solicitar.
13. Execute `ALT + F8 > Criar_Estrutura_Abas_Basica`.
14. Execute `ALT + F8 > Executar_Fluxo_Completo` quando a base e os parâmetros estiverem preenchidos.
