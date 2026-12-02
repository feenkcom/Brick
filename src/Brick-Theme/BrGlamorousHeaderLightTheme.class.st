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
				fontSize: 20;
				weightSemiBold;
				yourself)
]
