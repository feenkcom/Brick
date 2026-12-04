Class {
	#name : #BrGlamorousButtonLightTheme,
	#superclass : #BrGlamorousButtonTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousButtonLightTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #defaultTextFont
		put: (BlFont new
				familyName: 'Source Sans Pro';
				fontSize: 14;
				yourself).

	self constantAt: #disabledBackgroundColor put: BrAntColors gray2.
	self constantAt: #disabledTextColor put: BrAntColors gray5.
	self constantAt: #disabledBorderColor put: BrAntColors gray4.
	self constantAt: #defaultBackground put: Color white.
	self constantAt: #defaultBorderColor put: BrAntColors gray4.
	self constantAt: #defaultTextColor put: BrAntColors gray12.
	self constantAt: #pressedBorderColor put: BrAntColors blue6.
	self constantAt: #hoveredBorderColor put: BrAntColors blue4.
	self constantAt: #pressedTextColor put: BrAntColors blue6.
	self constantAt: #hoveredTextColor put: BrAntColors blue4.
	self constantAt: #textHighlightColor put: BrGlamorousColors textHighlightColor.

	self constantAt: #fadedBackgroundColor put: BrAntColors gray4.
	self constantAt: #hoveredFadedBackgroundColor put: BrAntColors gray5.
	self constantAt: #pressedFadedBackgroundColor put: BrAntColors blue4.
	self constantAt: #focusedFadedBackgroundColor put: BrAntColors blue3.
	self constantAt: #expanderWidth put: 8
]
