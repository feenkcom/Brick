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
		put: BrGlamorousColors defaultHeaderBackgroundColor.
	self
		constantAt: #disabledTextColor
		put: BrGlamorousColors disabledHeaderTextColor.
	self
		constantAt: #defaultTextColor
		put: BrGlamorousColors defaultHeaderTextColor.
	self
		constantAt: #secondaryBackgroundColor
		put: BrGlamorousColors secondaryHeaderBackgroundColor
]
