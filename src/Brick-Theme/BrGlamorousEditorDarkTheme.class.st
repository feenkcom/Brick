Class {
	#name : #BrGlamorousEditorDarkTheme,
	#superclass : #BrGlamorousEditorTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousEditorDarkTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #defaultTextFont
		put: (BlFont new
				familyName: 'Source Sans Pro';
				fontSize: 14;
				yourself).
	self
		constantAt: #defaultCodeFont
		put: (BlFont new
				familyName: 'Source Code Pro';
				fontSize: 13;
				yourself).

	self constantAt: #sourceReferenceHighlight put: BrAntColors orange4.
	self constantAt: #programCounterHighlight put: (BrAntColors gold7).

	self constantAt: #occurrenceHighlight put: BrAntColors gray8.
	self constantAt: #completionPreviewBackground put: BrAntColors gray8.

	self constantAt: #borderColor put: BrAntColors gray8.
	self constantAt: #focusedBorderColor put: BrAntColors blue3.

	self constantAt: #pharoDeclaredVariableForeground put: BrAntColors geekblue2.
	self constantAt: #pharoUndeclaredVariableForeground put: BrAntColors geekblue3.
	self constantAt: #pharoSelfVariableForeground put: BrAntColors cyan2.
	self constantAt: #pharoSuperVariableForeground put: BrAntColors cyan2.
	self constantAt: #pharoThisContextVariableForeground put: BrAntColors cyan2.
	self constantAt: #pharoPragmaForeground put: BrAntColors lime2.
	self constantAt: #pharoReturnArrowForeground put: BrAntColors cyan3.
	self constantAt: #pharoStringLiteralForeground put: BrAntColors magenta1.
	self constantAt: #pharoSymbolLiteralForeground put: BrAntColors magenta1.
	self constantAt: #pharoCharacterLiteralForeground put: BrAntColors magenta2.
	self constantAt: #pharoNumberLiteralForeground put: BrAntColors red2.
	self constantAt: #pharoNilLiteralForeground put: BrAntColors red2.
	self constantAt: #pharoBooleanLiteralForeground put: BrAntColors red2.
	self constantAt: #pharoCommentForeground put: BrAntColors gray6.
	self constantAt: #pharoErrorTokenForeground put: BrAntColors red4.

	self constantAt: #enabledBreakpointForeground put: BrAntColors gray2.
	self constantAt: #enabledBreakpointBackground put: BrAntColors red6.
	self constantAt: #disabledBreakpointBackground put: BrAntColors gray7.
	self constantAt: #disabledBreakpointForeground put: BrAntColors gray5.

	self constantAt: #focusedReadOnlyTextForeground put: BrAntColors gray8
]
