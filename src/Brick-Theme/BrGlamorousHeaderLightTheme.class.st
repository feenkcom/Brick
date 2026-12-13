Class {
	#name : #BrGlamorousHeaderLightTheme,
	#superclass : #BrGlamorousHeaderTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousHeaderLightTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #titleFont
		put: (BlFont new
				familyName: 'Source Sans Pro';
				fontSize: 19;
				weightBold;
				yourself).
				
	self constantAt: #textMarkupColor put: BrGlamorousColors textMarkupColor.
	self
		constantAt: #defaultBackgroundColor
		put: BrAntColors gray3.
	self
		constantAt: #disabledTextColor
		put: BrGlamorousColors disabledHeaderTextColor.
	self
		constantAt: #defaultTextColor
		put: BrAntColors gray12.
	self
		constantAt: #secondaryBackgroundColor
		put: BrGlamorousColors secondaryHeaderBackgroundColor
]
