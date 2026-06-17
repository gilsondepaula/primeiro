Attribute VB_Name = "modLayoutConsigfacil"
Option Explicit

Public Sub GerarLayout_CONSIGFACIL1()
    GerarLayoutParametrizado "CONSIGFACIL1"
End Sub

Public Function MontarLinhaConsigfacil1(ByVal ws As Worksheet, ByVal linha As Long) As String
    Dim cpf As String
    Dim nome As String
    Dim contrato As String
    Dim valorParcela As String

    cpf = FormatarCampoNumerico(ValorCampo(ws, linha, "CPF"), 11)
    nome = FormatarCampoTexto(ValorCampo(ws, linha, "NOME"), 40)
    contrato = FormatarCampoTexto(ValorCampo(ws, linha, "CONTRATO", 16), 20)
    valorParcela = FormatarCampoNumerico(ValorCampo(ws, linha, "VALOR_PARCELA"), 10)

    MontarLinhaConsigfacil1 = cpf & nome & contrato & valorParcela
End Function
