// MARK:- Actions to be executed only in interpreted mode

If (Not:C34(Is compiled mode:C492))
	
	Try
		
		// Installing quickOpen
		EXECUTE METHOD:C1007("quickOpenInit"; *; Formula:C1597(MODIFIERS); Formula:C1597(KEYCODE))
		ON EVENT CALL:C190("quickOpenEventHandler"; "$quickOpenListener")
		
		// Define embedded quickOpen actions
		Try(EXECUTE METHOD:C1007("INSTALL ACTIONS"))
		
	Catch
		
		ALERT:C41("4DPop QuickOpen is not loaded")
		
	End try
	
	UPDATE BUILD SETTINGS
	
End if 