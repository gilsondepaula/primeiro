Attribute VB_Name = "modTratamento"
Option Explicit

Public Sub Corrigir_Numero_Contrato_Coluna_P()
    Dim ws As Worksheet
    Dim ultima As Long
    Dim linha As Long
    Dim valorOriginal As String
    Dim valorTratado As String

    Set ws = ObterAba(ABA_BASE_IMPORTADA)
    If ws Is Nothing Then
        RegistrarErroValidacao "Tratamento", 0, ABA_BASE_IMPORTADA, "Aba BASE_IMPORTADA nao encontrada."
        Exit Sub
    End If

    ultima = UltimaLinha(ws, 16)
    For linha = 2 To ultima
        valorOriginal = CStr(ws.Cells(linha, 16).Value)
        valorTratado = SomenteDigitos(valorOriginal)
        If Len(valorTratado) > 0 Then ws.Cells(linha, 16).Value = valorTratado
    Next linha

    RegistrarLog "Tratamento", "Coluna P tratada ate a linha " & CStr(ultima) & ".", "OK"
End Sub

Public Sub Tratar_Buscar_Dados_Remessa()
    Dim ws As Worksheet
    Dim ultima As Long
    Dim linha As Long
    Dim colunaCpf As Long
    Dim colunaNome As Long

    Set ws = ObterAba(ABA_BASE_IMPORTADA)
    If ws Is Nothing Then
        RegistrarErroValidacao "Tratamento", 0, ABA_BASE_IMPORTADA, "Aba BASE_IMPORTADA nao encontrada."
        Exit Sub
    End If

    colunaCpf = LocalizarColuna(ws, "CPF")
    colunaNome = LocalizarColuna(ws, "NOME")
    ultima = UltimaLinha(ws, 1)

    If colunaCpf = 0 Then RegistrarErroValidacao "Tratamento", 1, "CPF", "Cabecalho CPF nao encontrado."
    If colunaNome = 0 Then RegistrarErroValidacao "Tratamento", 1, "NOME", "Cabecalho NOME nao encontrado."

    For linha = 2 To ultima
        If colunaCpf > 0 Then ws.Cells(linha, colunaCpf).Value = FormatarCampoNumerico(CStr(ws.Cells(linha, colunaCpf).Value), 11)
        If colunaNome > 0 Then ws.Cells(linha, colunaNome).Value = NormalizarTexto(CStr(ws.Cells(linha, colunaNome).Value))
    Next linha

    RegistrarLog "Tratamento", "Tratamento de dados da remessa concluido ate a linha " & CStr(ultima) & ".", "OK"
End Sub
