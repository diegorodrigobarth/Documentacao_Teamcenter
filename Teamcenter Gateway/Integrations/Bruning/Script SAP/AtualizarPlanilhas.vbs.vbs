set WshShell = CreateObject("WScript.Shell")
 Set proc = WshShell.Exec("C:\Program Files (x86)\SAP\FrontEnd\SAPgui\saplogon.exe")

Status = 0            
	Do While Status = 0
		If WshShell.AppActivate ("SAP Logon 750") Then
			Status = 1			
		End If
		WScript.Sleep 100	
      Loop


Set SapGui = GetObject("SAPGUI")
Set Appl = SapGui.GetScriptingEngine

Set Connection = Appl.Openconnection("S/4HANA 1610 FPS02 - Produção", True)
	
Set session = Connection.Children(0)
session.findById("wnd[0]/usr/txtRSYST-BNAME").Text = "18667"
session.findById("wnd[0]/usr/pwdRSYST-BCODE").Text = "Mypass#005"
session.findById("wnd[0]/usr/txtRSYST-LANGU").Text = "PT"
session.findById("wnd[0]").sendVKey 0


If Not IsObject(application) Then
   Set SapGuiAuto  = GetObject("SAPGUI")
   Set application = SapGuiAuto.GetScriptingEngine
End If
If Not IsObject(connection) Then
   Set connection = application.Children(0)
End If
If Not IsObject(session) Then
   Set session    = connection.Children(0)
End If
If IsObject(WScript) Then
   WScript.ConnectObject session,     "on"
   WScript.ConnectObject application, "on"
End If

If Not IsObject(application) Then
   Set SapGuiAuto  = GetObject("SAPGUI")
   Set application = SapGuiAuto.GetScriptingEngine
End If
If Not IsObject(connection) Then
   Set connection = application.Children(0)
End If
If Not IsObject(session) Then
   Set session    = connection.Children(0)
End If
If IsObject(WScript) Then
   WScript.ConnectObject session,     "on"
   WScript.ConnectObject application, "on"
End If

'-------------- Data que irá para o nome do arquivo --------------------
    Data = DateSerial(Year(Now), Month(Now), Day(Now))
    DatasemBarra = Replace(Data, "/", ".")

    hora = Time
    horasemDoisPontos = Replace(hora, ":", ".")
'-------------- Definição do período -----------------------------------

dia = Day(Now)
mes = Month(Now)
ano = Year(Now)

dia_mes_ano = "01." & mes & "." & ano
meses_futuros = DateAdd("m", 12, Date)
mes_futuro = Month(meses_futuros)
ano_futuro = Year(meses_futuros)
dia_mes_ano_futuro = "01." & mes_futuro & "." & ano_futuro 

' get report ZMM0024

session.findById("wnd[0]").maximize
session.findById("wnd[0]/tbar[0]/okcd").text = "/nzmm0024"
session.findById("wnd[0]").sendVKey 0
session.findById("wnd[0]/usr/ctxtSP$00004-LOW").setFocus
session.findById("wnd[0]/usr/ctxtSP$00004-LOW").caretPosition = 2
session.findById("wnd[0]/usr/btn%_SP$00004_%_APP_%-VALU_PUSH").press
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,0]").text = "ZRO1"
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,1]").text = "ZRO2"
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,2]").text = "ZHI1"
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,3]").text = "ZHA1"
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,4]").text = "ZHA2"
session.findById("wnd[1]/usr/tabsTAB_STRIP/tabpSIVA/ssubSCREEN_HEADER:SAPLALDB:3010/tblSAPLALDBSINGLE/ctxtRSCSEL_255-SLOW_I[1,5]").text = "ZVE1"
session.findById("wnd[1]/tbar[0]/btn[8]").press
session.findById("wnd[0]/usr/ctxt%LAYOUT").text = "/BDCOTACAO"
session.findById("wnd[0]/tbar[1]/btn[8]").press
session.findById("wnd[0]/usr/cntlCONTAINER/shellcont/shell").pressToolbarContextButton "&MB_EXPORT"
session.findById("wnd[0]/usr/cntlCONTAINER/shellcont/shell").selectContextMenuItem "&XXL"
session.findById("wnd[1]/usr/ctxtDY_PATH").text = "O:\EngIndustrial\Cotacao\4_ Formulário Cotação\Cotação 2019\Relatórios BD Cotação\"	
session.findById("wnd[1]/usr/ctxtDY_FILENAME").text = "BD_materia_prima.xlsx"
session.findById("wnd[1]/tbar[0]/btn[11]").press

'get report from zco0005

session.findById("wnd[0]").maximize
session.findById("wnd[0]/tbar[0]/okcd").text = "/nzco0005"
session.findById("wnd[0]").sendVKey 0
session.findById("wnd[0]/usr/ctxtSP$00007-LOW").setFocus
session.findById("wnd[0]/usr/ctxtSP$00007-LOW").caretPosition = 0
session.findById("wnd[0]").sendVKey 2
session.findById("wnd[1]/usr/cntlOPTION_CONTAINER/shellcont/shell").setCurrentCell 1,"TEXT"
session.findById("wnd[1]/usr/cntlOPTION_CONTAINER/shellcont/shell").selectedRows = "1"
session.findById("wnd[1]/usr/cntlOPTION_CONTAINER/shellcont/shell").doubleClickCurrentCell
session.findById("wnd[0]/usr/ctxtSP$00007-LOW").text = DatasemBarra
session.findById("wnd[0]/usr/txtSP$00002-LOW").text = Year(Now)
session.findById("wnd[0]/usr/txtSP$00002-HIGH").text = Year(Now)
session.findById("wnd[0]/usr/ctxtSP$00003-LOW").text = "1"
session.findById("wnd[0]/usr/ctxtSP$00003-HIGH").text = "2"
session.findById("wnd[0]/usr/ctxtSP$00004-LOW").text = "1"
session.findById("wnd[0]/usr/ctxtSP$00004-HIGH").text = "1"
session.findById("wnd[0]/usr/ctxt%LAYOUT").text = "/BDCOTACAO"
session.findById("wnd[0]/tbar[1]/btn[8]").press
session.findById("wnd[0]/usr/cntlCONTAINER/shellcont/shell").pressToolbarContextButton "&MB_EXPORT"
session.findById("wnd[0]/usr/cntlCONTAINER/shellcont/shell").selectContextMenuItem "&XXL"
session.findById("wnd[1]/usr/ctxtDY_PATH").text = "O:\EngIndustrial\Cotacao\4_ Formulário Cotação\Cotação 2019\Relatórios BD Cotação\"							
session.findById("wnd[1]/usr/ctxtDY_FILENAME").text = "BD_Centro_Custo.xlsx"
session.findById("wnd[1]/usr/ctxtDY_FILENAME").caretPosition = 21
session.findById("wnd[1]/tbar[0]/btn[11]").press

WScript.Sleep 10000


'****************************************************************************************

'abrir a planilha e atualizar os dados.

CaminhoArquivoExcel = "O:\EngIndustrial\Cotacao\4_ Formulário Cotação\Cotação 2019\Materiais.xlsx"
 
'Criamos uma instância do excel 
Set ExcelApp = CreateObject("Excel.Application") 
 
'Você deseja que essa instância fique visível? 
ExcelApp.Visible = True
 
'Previne que o Excel mostre alertas
ExcelApp.DisplayAlerts = False
 
'Abrimos o arquivo excel 
Set wb = ExcelApp.Workbooks.Open(CaminhoArquivoExcel) 

WScript.Sleep(30000)

wb.Refreshall

WScript.Sleep(100000)

 
'Salvamos o arquivo excel após a execução da macro 
wb.Save 
 
'Voltamos com o parâmetro de alertas para evitar problemas com outras planilhas 
ExcelApp.DisplayAlerts = True
  
'Fechamos o arquivo Excel 
wb.Close 
 
'Fechamos a instância do Excel 
ExcelApp.Quit 

MsgBox("Planilha atualizada!")


