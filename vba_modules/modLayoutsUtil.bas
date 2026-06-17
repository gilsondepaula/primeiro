Attribute VB_Name = "modLayoutsUtil"
Option Explicit

Public Sub GerarLayoutParametrizado(ByVal codigoLayout As String)
    Dim ws As Worksheet
    Dim ultima As Long
    Dim linha As Long
    Dim conteudo As String
    Dim caminhoArquivo As String
    Dim nomeArquivo As String

    Set ws = ObterAba(ABA_BASE_IMPORTADA)
    If ws Is Nothing Then
        RegistrarErroValidacao codigoLayout, 0, ABA_BASE_IMPORTADA, "Aba BASE_IMPORTADA nao encontrada."
        Exit Sub
    End If

    ultima = UltimaLinha(ws, 1)
    If ultima < 2 Then
        RegistrarErroValidacao codigoLayout, 1, ABA_BASE_IMPORTADA, "Nao existem dados para geracao do layout."
        Exit Sub
    End If

    For linha = 2 To ultima
        conteudo = conteudo & MontarLinhaLayout(codigoLayout, ws, linha) & vbCrLf
    Next linha

    nomeArquivo = NomeArquivoLayout(codigoLayout)
    caminhoArquivo = CaminhoSaidaLayouts() & Application.PathSeparator & nomeArquivo
    EscreverArquivoTexto caminhoArquivo, conteudo
    RegistrarLog codigoLayout, "Arquivo gerado: " & caminhoArquivo, "OK"
End Sub

Public Sub GerarTodosLayoutsParametrizados()
    If LayoutAtivo("CONSIGFACIL1") Then GerarLayout_CONSIGFACIL1
    If LayoutAtivo("ZETRASOFT1") Then GerarLayout_ZETRASOFT1
    If LayoutAtivo("GOV_SC_PROPRIO") Then GerarLayout_GOV_SC_PROPRIO
End Sub

Public Function LayoutAtivo(ByVal codigoLayout As String) As Boolean
    LayoutAtivo = (UCase$(ValorParametro("LAYOUT_" & codigoLayout & "_ATIVO", "SIM")) <> "NAO")
End Function

Public Function NomeArquivoLayout(ByVal codigoLayout As String) As String
    Dim nomeParametrizado As String

    nomeParametrizado = ValorParametro("ARQUIVO_" & codigoLayout, "")
    If Len(Trim$(nomeParametrizado)) > 0 Then
        NomeArquivoLayout = nomeParametrizado
    Else
        NomeArquivoLayout = NomeArquivoComData(codigoLayout, ".txt")
    End If
End Function

Public Function MontarLinhaLayout(ByVal codigoLayout As String, ByVal ws As Worksheet, ByVal linha As Long) As String
    Dim codigoNormalizado As String

    codigoNormalizado = UCase$(codigoLayout)

    If codigoNormalizado = "CONSIGFACIL1" Then
        MontarLinhaLayout = MontarLinhaConsigfacil1(ws, linha)
    ElseIf codigoNormalizado = "ZETRASOFT1" Then
        MontarLinhaLayout = MontarLinhaZetrasoft1(ws, linha)
    ElseIf codigoNormalizado = "GOV_SC_PROPRIO" Then
        MontarLinhaLayout = MontarLinhaGovScProprio(ws, linha)
    Else
        RegistrarErroValidacao codigoLayout, linha, "LAYOUT", "Layout nao reconhecido."
        MontarLinhaLayout = vbNullString
    End If
End Function

Public Function ValorCampo(ByVal ws As Worksheet, ByVal linha As Long, ByVal cabecalho As String, Optional ByVal colunaFallback As Long = 0) As String
    Dim coluna As Long

    coluna = LocalizarColuna(ws, cabecalho)
    If coluna = 0 Then coluna = colunaFallback

    If coluna = 0 Then
        ValorCampo = vbNullString
    Else
        ValorCampo = CStr(ws.Cells(linha, coluna).Value)
    End If
End Function
