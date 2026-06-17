Attribute VB_Name = "modPrincipal"
Option Explicit

Public Sub Executar_Fluxo_Completo()
    If Not Validar_Estrutura_Sistema() Then Exit Sub

    RegistrarLog "Fluxo Completo", "Inicio do fluxo completo.", "INFO"
    Importar_Base_Remessa
    Corrigir_Numero_Contrato_Coluna_P
    Tratar_Buscar_Dados_Remessa
    GerarTodosLayoutsParametrizados
    RegistrarLog "Fluxo Completo", "Fim do fluxo completo.", "OK"

    MsgBox "Fluxo completo finalizado. Consulte a aba LOG_GERACAO.", vbInformation
End Sub

Public Sub Executar_Apenas_Importacao()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    Importar_Base_Remessa
    MsgBox "Importacao finalizada. Consulte a aba LOG_GERACAO.", vbInformation
End Sub

Public Sub Executar_Apenas_Tratamento()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    Corrigir_Numero_Contrato_Coluna_P
    Tratar_Buscar_Dados_Remessa
    MsgBox "Tratamento finalizado. Consulte a aba LOG_GERACAO.", vbInformation
End Sub

Public Sub Executar_Apenas_Layouts()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    GerarTodosLayoutsParametrizados
    MsgBox "Layouts finalizados. Consulte a pasta de saida e a aba LOG_GERACAO.", vbInformation
End Sub

Public Sub Gerar_Layout_CONSIGFACIL1()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    GerarLayout_CONSIGFACIL1
End Sub

Public Sub Gerar_Layout_ZETRASOFT1()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    GerarLayout_ZETRASOFT1
End Sub

Public Sub Gerar_Layout_GOV_SC_PROPRIO()
    If Not Validar_Estrutura_Sistema() Then Exit Sub
    GerarLayout_GOV_SC_PROPRIO
End Sub

Public Sub Criar_Estrutura_Abas_Basica()
    Dim wsBase As Worksheet
    Dim wsParametros As Worksheet
    Dim wsLog As Worksheet
    Dim wsErros As Worksheet

    Set wsBase = ObterOuCriarAba(ABA_BASE_IMPORTADA)
    Set wsParametros = ObterOuCriarAba(ABA_PARAMETROS)
    Set wsLog = ObterOuCriarAba(ABA_LOG_GERACAO)
    Set wsErros = ObterOuCriarAba(ABA_ERROS_VALIDACAO)

    GarantirCabecalho wsBase, Array("CPF", "NOME", "MATRICULA", "ORGAO", "VALOR_PARCELA", "PRAZO", "CONTRATO")
    GarantirCabecalho wsParametros, Array("CHAVE", "VALOR", "DESCRICAO")
    GarantirCabecalho wsLog, Array("DATA_HORA", "ETAPA", "STATUS", "MENSAGEM")
    GarantirCabecalho wsErros, Array("DATA_HORA", "ETAPA", "LINHA", "CAMPO", "MENSAGEM")

    DefinirParametrosPadrao
    RegistrarLog "Estrutura", "Estrutura basica validada/criada sem apagar dados existentes.", "OK"
    MsgBox "Estrutura basica criada ou validada. Nenhum dado existente foi apagado.", vbInformation
End Sub

Public Function Validar_Estrutura_Sistema() As Boolean
    Dim pendencias As Collection
    Dim item As Variant
    Dim mensagem As String
    Dim wsParametros As Worksheet
    Dim wsBase As Worksheet

    Set pendencias = New Collection

    If Len(Trim$(ThisWorkbook.Path)) = 0 Then pendencias.Add "Salve o arquivo LAYOUTADOR.xlsm antes de executar o sistema."
    If Not AbaExiste(ABA_BASE_IMPORTADA) Then pendencias.Add "Aba obrigatoria ausente: " & ABA_BASE_IMPORTADA
    If Not AbaExiste(ABA_PARAMETROS) Then pendencias.Add "Aba obrigatoria ausente: " & ABA_PARAMETROS
    If Not AbaExiste(ABA_LOG_GERACAO) Then pendencias.Add "Aba obrigatoria ausente: " & ABA_LOG_GERACAO
    If Not AbaExiste(ABA_ERROS_VALIDACAO) Then pendencias.Add "Aba obrigatoria ausente: " & ABA_ERROS_VALIDACAO

    Set wsParametros = ObterAba(ABA_PARAMETROS)
    If Not wsParametros Is Nothing Then
        If Len(Trim$(CStr(wsParametros.Cells(1, 1).Value))) = 0 Then pendencias.Add "Aba parametros sem cabecalho na coluna A."
        If Len(Trim$(CStr(wsParametros.Cells(1, 2).Value))) = 0 Then pendencias.Add "Aba parametros sem cabecalho na coluna B."
        If Len(Trim$(CStr(wsParametros.Cells(1, 3).Value))) = 0 Then pendencias.Add "Aba parametros sem cabecalho na coluna C."
    End If

    Set wsBase = ObterAba(ABA_BASE_IMPORTADA)
    If Not wsBase Is Nothing Then
        If UltimaColuna(wsBase, 1) = 1 And Len(Trim$(CStr(wsBase.Cells(1, 1).Value))) = 0 Then pendencias.Add "BASE_IMPORTADA precisa ter cabecalhos na linha 1."
    End If

    If pendencias.Count = 0 Then
        Validar_Estrutura_Sistema = True
        MsgBox "Estrutura validada com sucesso.", vbInformation
        Exit Function
    End If

    mensagem = "Pendencias encontradas:" & vbCrLf & vbCrLf
    For Each item In pendencias
        mensagem = mensagem & "- " & CStr(item) & vbCrLf
    Next item

    MsgBox mensagem, vbExclamation
    Validar_Estrutura_Sistema = False
End Function

Private Sub DefinirParametrosPadrao()
    DefinirParametroSeVazio "ARQUIVO_IMPORTACAO", "", "Caminho completo do arquivo CSV de entrada."
    DefinirParametroSeVazio "DELIMITADOR_IMPORTACAO", ";", "Delimitador do arquivo de importacao."
    DefinirParametroSeVazio "PASTA_SAIDA", ThisWorkbook.Path & Application.PathSeparator & "saida", "Pasta de saida dos arquivos de layout."
    DefinirParametroSeVazio "LAYOUT_CONSIGFACIL1_ATIVO", "SIM", "SIM/NAO para gerar o layout CONSIGFACIL1 no fluxo completo."
    DefinirParametroSeVazio "LAYOUT_ZETRASOFT1_ATIVO", "SIM", "SIM/NAO para gerar o layout ZETRASOFT1 no fluxo completo."
    DefinirParametroSeVazio "LAYOUT_GOV_SC_PROPRIO_ATIVO", "SIM", "SIM/NAO para gerar o layout GOV_SC_PROPRIO no fluxo completo."
    DefinirParametroSeVazio "ARQUIVO_CONSIGFACIL1", "", "Nome fixo opcional do arquivo CONSIGFACIL1. Se vazio, usa data/hora."
    DefinirParametroSeVazio "ARQUIVO_ZETRASOFT1", "", "Nome fixo opcional do arquivo ZETRASOFT1. Se vazio, usa data/hora."
    DefinirParametroSeVazio "ARQUIVO_GOV_SC_PROPRIO", "", "Nome fixo opcional do arquivo GOV_SC_PROPRIO. Se vazio, usa data/hora."
End Sub
