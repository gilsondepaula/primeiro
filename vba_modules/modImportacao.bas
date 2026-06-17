Attribute VB_Name = "modImportacao"
Option Explicit

Public Sub Importar_Base_Remessa()
    Dim ws As Worksheet
    Dim caminhoArquivo As String

    Set ws = ObterOuCriarAba(ABA_BASE_IMPORTADA)
    caminhoArquivo = ValorParametro("ARQUIVO_IMPORTACAO", "")

    If Len(Trim$(caminhoArquivo)) = 0 Then
        RegistrarLog "Importacao", "Parametro ARQUIVO_IMPORTACAO nao informado. A importacao foi ignorada.", "AVISO"
        MsgBox "Informe o parametro ARQUIVO_IMPORTACAO na aba parametros para importar automaticamente.", vbInformation
        Exit Sub
    End If

    If Dir$(caminhoArquivo) = "" Then
        RegistrarErroValidacao "Importacao", 0, "ARQUIVO_IMPORTACAO", "Arquivo nao encontrado: " & caminhoArquivo
        MsgBox "Arquivo de importacao nao encontrado: " & caminhoArquivo, vbExclamation
        Exit Sub
    End If

    ImportarCsvParaAba caminhoArquivo, ws
    RegistrarLog "Importacao", "Arquivo importado: " & caminhoArquivo, "OK"
End Sub

Private Sub ImportarCsvParaAba(ByVal caminhoArquivo As String, ByVal wsDestino As Worksheet)
    Dim fso As Object
    Dim arquivo As Object
    Dim linhaTexto As String
    Dim linhaDestino As Long
    Dim campos As Variant
    Dim coluna As Long
    Dim delimitador As String

    delimitador = ValorParametro("DELIMITADOR_IMPORTACAO", ";")
    Set fso = CreateObject("Scripting.FileSystemObject")
    Set arquivo = fso.OpenTextFile(caminhoArquivo, 1, False)
    linhaDestino = ProximaLinhaLivre(wsDestino, 1)

    Do While Not arquivo.AtEndOfStream
        linhaTexto = arquivo.ReadLine
        campos = Split(linhaTexto, delimitador)
        For coluna = LBound(campos) To UBound(campos)
            wsDestino.Cells(linhaDestino, coluna + 1).Value = campos(coluna)
        Next coluna
        linhaDestino = linhaDestino + 1
    Loop

    arquivo.Close
End Sub
