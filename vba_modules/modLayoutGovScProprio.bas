Attribute VB_Name = "modLayoutGovScProprio"
Option Explicit

Public Sub GerarLayout_GOV_SC_PROPRIO()
    GerarLayoutParametrizado "GOV_SC_PROPRIO"
End Sub

Public Function MontarLinhaGovScProprio(ByVal ws As Worksheet, ByVal linha As Long) As String
    Dim orgao As String
    Dim matricula As String
    Dim cpf As String
    Dim contrato As String
    Dim valorParcela As String

    orgao = FormatarCampoTexto(ValorCampo(ws, linha, "ORGAO"), 10)
    matricula = FormatarCampoTexto(ValorCampo(ws, linha, "MATRICULA"), 15)
    cpf = FormatarCampoNumerico(ValorCampo(ws, linha, "CPF"), 11)
    contrato = FormatarCampoTexto(ValorCampo(ws, linha, "CONTRATO", 16), 20)
    valorParcela = FormatarCampoNumerico(ValorCampo(ws, linha, "VALOR_PARCELA"), 10)

    MontarLinhaGovScProprio = orgao & matricula & cpf & contrato & valorParcela
End Function
