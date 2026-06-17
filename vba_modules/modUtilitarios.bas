Attribute VB_Name = "modUtilitarios"
Option Explicit

Public Const ABA_BASE_IMPORTADA As String = "BASE_IMPORTADA"
Public Const ABA_PARAMETROS As String = "parametros"
Public Const ABA_LOG_GERACAO As String = "LOG_GERACAO"
Public Const ABA_ERROS_VALIDACAO As String = "ERROS_VALIDACAO"

Public Function ObterOuCriarAba(ByVal nomeAba As String) As Worksheet
    Dim ws As Worksheet
    Set ws = ObterAba(nomeAba)

    If ws Is Nothing Then
        Set ws = ThisWorkbook.Worksheets.Add(After:=ThisWorkbook.Worksheets(ThisWorkbook.Worksheets.Count))
        ws.Name = nomeAba
    End If

    Set ObterOuCriarAba = ws
End Function

Public Function ObterAba(ByVal nomeAba As String) As Worksheet
    Dim ws As Worksheet

    For Each ws In ThisWorkbook.Worksheets
        If StrComp(ws.Name, nomeAba, vbTextCompare) = 0 Then
            Set ObterAba = ws
            Exit Function
        End If
    Next ws

    Set ObterAba = Nothing
End Function

Public Function AbaExiste(ByVal nomeAba As String) As Boolean
    AbaExiste = Not ObterAba(nomeAba) Is Nothing
End Function

Public Sub GarantirCabecalho(ByVal ws As Worksheet, ByVal cabecalhos As Variant)
    Dim indice As Long

    For indice = LBound(cabecalhos) To UBound(cabecalhos)
        If Len(Trim$(CStr(ws.Cells(1, indice + 1).Value))) = 0 Then
            ws.Cells(1, indice + 1).Value = cabecalhos(indice)
        End If
    Next indice
End Sub

Public Function UltimaLinha(ByVal ws As Worksheet, Optional ByVal coluna As Long = 1) As Long
    Dim linha As Long

    linha = ws.Cells(ws.Rows.Count, coluna).End(xlUp).Row
    If linha < 1 Then linha = 1
    UltimaLinha = linha
End Function

Public Function UltimaColuna(ByVal ws As Worksheet, Optional ByVal linha As Long = 1) As Long
    Dim coluna As Long

    coluna = ws.Cells(linha, ws.Columns.Count).End(xlToLeft).Column
    If coluna < 1 Then coluna = 1
    UltimaColuna = coluna
End Function

Public Function ProximaLinhaLivre(ByVal ws As Worksheet, Optional ByVal coluna As Long = 1) As Long
    ProximaLinhaLivre = UltimaLinha(ws, coluna) + 1
End Function

Public Function LocalizarColuna(ByVal ws As Worksheet, ByVal nomeCabecalho As String, Optional ByVal linhaCabecalho As Long = 1) As Long
    Dim ultimaCol As Long
    Dim coluna As Long

    ultimaCol = UltimaColuna(ws, linhaCabecalho)
    For coluna = 1 To ultimaCol
        If StrComp(Trim$(CStr(ws.Cells(linhaCabecalho, coluna).Value)), nomeCabecalho, vbTextCompare) = 0 Then
            LocalizarColuna = coluna
            Exit Function
        End If
    Next coluna

    LocalizarColuna = 0
End Function

Public Function ValorParametro(ByVal chave As String, Optional ByVal valorPadrao As String = "") As String
    Dim ws As Worksheet
    Dim ultima As Long
    Dim linha As Long

    Set ws = ObterAba(ABA_PARAMETROS)
    If ws Is Nothing Then
        ValorParametro = valorPadrao
        Exit Function
    End If

    ultima = UltimaLinha(ws, 1)
    For linha = 2 To ultima
        If StrComp(Trim$(CStr(ws.Cells(linha, 1).Value)), chave, vbTextCompare) = 0 Then
            ValorParametro = CStr(ws.Cells(linha, 2).Value)
            Exit Function
        End If
    Next linha

    ValorParametro = valorPadrao
End Function

Public Sub DefinirParametroSeVazio(ByVal chave As String, ByVal valor As String, ByVal descricao As String)
    Dim ws As Worksheet
    Dim ultima As Long
    Dim linha As Long

    Set ws = ObterOuCriarAba(ABA_PARAMETROS)
    ultima = UltimaLinha(ws, 1)

    For linha = 2 To ultima
        If StrComp(Trim$(CStr(ws.Cells(linha, 1).Value)), chave, vbTextCompare) = 0 Then
            If Len(Trim$(CStr(ws.Cells(linha, 2).Value))) = 0 Then ws.Cells(linha, 2).Value = valor
            If Len(Trim$(CStr(ws.Cells(linha, 3).Value))) = 0 Then ws.Cells(linha, 3).Value = descricao
            Exit Sub
        End If
    Next linha

    linha = ProximaLinhaLivre(ws, 1)
    ws.Cells(linha, 1).Value = chave
    ws.Cells(linha, 2).Value = valor
    ws.Cells(linha, 3).Value = descricao
End Sub

Public Sub RegistrarLog(ByVal etapa As String, ByVal mensagem As String, Optional ByVal status As String = "INFO")
    Dim ws As Worksheet
    Dim linha As Long

    Set ws = ObterOuCriarAba(ABA_LOG_GERACAO)
    linha = ProximaLinhaLivre(ws, 1)
    ws.Cells(linha, 1).Value = Now
    ws.Cells(linha, 2).Value = etapa
    ws.Cells(linha, 3).Value = status
    ws.Cells(linha, 4).Value = mensagem
End Sub

Public Sub RegistrarErroValidacao(ByVal etapa As String, ByVal linhaOrigem As Long, ByVal campo As String, ByVal mensagem As String)
    Dim ws As Worksheet
    Dim linha As Long

    Set ws = ObterOuCriarAba(ABA_ERROS_VALIDACAO)
    linha = ProximaLinhaLivre(ws, 1)
    ws.Cells(linha, 1).Value = Now
    ws.Cells(linha, 2).Value = etapa
    ws.Cells(linha, 3).Value = linhaOrigem
    ws.Cells(linha, 4).Value = campo
    ws.Cells(linha, 5).Value = mensagem
End Sub

Public Function SomenteDigitos(ByVal valor As String) As String
    Dim indice As Long
    Dim caractere As String
    Dim resultado As String

    For indice = 1 To Len(valor)
        caractere = Mid$(valor, indice, 1)
        If caractere >= "0" And caractere <= "9" Then resultado = resultado & caractere
    Next indice

    SomenteDigitos = resultado
End Function

Public Function RemoverQuebrasLinha(ByVal valor As String) As String
    valor = Replace(valor, vbCrLf, " ")
    valor = Replace(valor, vbCr, " ")
    valor = Replace(valor, vbLf, " ")
    RemoverQuebrasLinha = valor
End Function

Public Function NormalizarTexto(ByVal valor As String) As String
    NormalizarTexto = Trim$(RemoverQuebrasLinha(valor))
End Function

Public Function FormatarCampoTexto(ByVal valor As String, ByVal tamanho As Long) As String
    valor = NormalizarTexto(valor)
    If Len(valor) > tamanho Then
        FormatarCampoTexto = Left$(valor, tamanho)
    Else
        FormatarCampoTexto = valor & String$(tamanho - Len(valor), " ")
    End If
End Function

Public Function FormatarCampoNumerico(ByVal valor As String, ByVal tamanho As Long) As String
    valor = SomenteDigitos(valor)
    If Len(valor) > tamanho Then
        FormatarCampoNumerico = Right$(valor, tamanho)
    Else
        FormatarCampoNumerico = String$(tamanho - Len(valor), "0") & valor
    End If
End Function

Public Function CaminhoSaidaLayouts() As String
    Dim caminho As String

    caminho = ValorParametro("PASTA_SAIDA", ThisWorkbook.Path & Application.PathSeparator & "saida")
    If Right$(caminho, 1) = Application.PathSeparator Then caminho = Left$(caminho, Len(caminho) - 1)
    GarantirPasta caminho
    CaminhoSaidaLayouts = caminho
End Function

Public Sub GarantirPasta(ByVal caminho As String)
    Dim fso As Object

    If Len(Trim$(caminho)) = 0 Then Exit Sub
    Set fso = CreateObject("Scripting.FileSystemObject")
    If Not fso.FolderExists(caminho) Then fso.CreateFolder caminho
End Sub

Public Sub EscreverArquivoTexto(ByVal caminhoArquivo As String, ByVal conteudo As String)
    Dim fso As Object
    Dim arquivo As Object

    Set fso = CreateObject("Scripting.FileSystemObject")
    Set arquivo = fso.CreateTextFile(caminhoArquivo, True, False)
    arquivo.Write conteudo
    arquivo.Close
End Sub

Public Function NomeArquivoComData(ByVal prefixo As String, ByVal extensao As String) As String
    NomeArquivoComData = prefixo & "_" & Format$(Now, "yyyymmdd_hhnnss") & extensao
End Function
