//%attributes = {"invisible":true,"preemptive":"incapable"}
/*
• Make sure the “BUILD” folder exists
• Make sure the “Settings” folder exists
• Update the buildApp.4DSettings
*/
var $template:=File:C1566("/PACKAGE/buildApp.xml")
var $signature:=Folder:C1567(fk user preferences folder:K87:10).file("buildAppSignature.txt")

If ($template.exists)\
 && ($signature.exists)
	
	var $project:=Folder:C1567("/PACKAGE/")
	
	// MARK: Make sure the “BUILD” folder exists
	Folder:C1567($project.platformPath; fk platform path:K87:2).folder("BUILD").create()
	
	// MARK: Make sure the “Settings” folder exists
	var $Settings:=$project.folder("Settings")
	$Settings.create()
	
	// MARK: Update the buildApp.4DSettings
	var $t:=$template.getText()
	PROCESS 4D TAGS:C816($t; $t; $project.name; $signature.getText())
	$Settings.file($template.name+".4DSettings").setText($t)
	
End if 