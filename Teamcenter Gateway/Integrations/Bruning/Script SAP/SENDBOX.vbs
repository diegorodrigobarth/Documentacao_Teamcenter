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
Set Connection = Appl.Openconnection("S/4HANA 1610 FPS02 - Homologação", True)
	
Set session = Connection.Children(0)
session.findById("wnd[0]/usr/txtRSYST-MANDT").text = "500"
session.findById("wnd[0]/usr/txtRSYST-BNAME").Text = "18667"
session.findById("wnd[0]/usr/pwdRSYST-BCODE").Text = "Ilovecamila@06"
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
