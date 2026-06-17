Attribute VB_Name = "modLayoutZetrasoft"
Option Explicit

Public Sub GerarLayout_ZETRASOFT1()
    GerarLayoutParametrizado "ZETRASOFT1"
End Sub

Public Function MontarLinhaZetrasoft1(ByVal ws As Worksheet, ByVal linha As Long) As String
    Dim matricula As String
    Dim cpf As String
    Dim contrato As String
    Dim prazo As String
    Dim valorParcela As String

    matricula = FormatarCampoTexto(ValorCampo(ws, linha, "MATRICULA"), 15)
    cpf = FormatarCampoNumerico(ValorCampo(ws, linha, "CPF"), 11)
    contrato = FormatarCampoTexto(ValorCampo(ws, linha, "CONTRATO", 16), 20)
    prazo = FormatarCampoNumerico(ValorCampo(ws, linha, "PRAZO"), 3)
    valorParcela = FormatarCampoNumerico(ValorCampo(ws, linha, "VALOR_PARCELA"), 10)

    MontarLinhaZetrasoft1 = matricula & cpf & contrato & prazo & valorParcela
End Function
