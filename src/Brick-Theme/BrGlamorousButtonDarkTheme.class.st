Class {
	#name : #BrGlamorousButtonDarkTheme,
	#superclass : #BrGlamorousButtonTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousButtonDarkTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #defaultTextFont
		put: (BlFont new
				familyName: 'Source Sans Pro';
				fontSize: 14;
				yourself).

	self constantAt: #disabledBackgroundColor put: BrAntColors gray8.
	self constantAt: #disabledTextColor put: BrAntColors gray5.
	self constantAt: #disabledBorderColor put: BrAntColors gray8.
	self constantAt: #defaultBackground put: BrAntColors gray10.
	self constantAt: #defaultBorderColor put: BrAntColors gray8.
	self constantAt: #defaultTextColor put: BrAntColors gray3.
	self constantAt: #hoveredBorderColor put: BrAntColors blue4.
	self constantAt: #hoveredTextColor put: BrAntColors blue4.
	self constantAt: #pressedBorderColor put: BrAntColors blue3.
	self constantAt: #pressedTextColor put: BrAntColors blue3.
	self constantAt: #textHighlightColor put: BrAntColors gold7.	"	self constantAt: #fadedBackgroundColor put: BrAntColors gray4.
	self constantAt: #hoveredFadedBackgroundColor put: BrAntColors gray5.
	self constantAt: #pressedFadedBackgroundColor put: BrAntColors blue4.
	self constantAt: #focusedFadedBackgroundColor put: BrAntColors blue3
	"
	self constantAt: #fadedBackgroundColor put: BrAntColors gray8.
	self constantAt: #hoveredFadedBackgroundColor put: BrAntColors gray7.
	self constantAt: #pressedFadedBackgroundColor put: BrAntColors blue3.
	self constantAt: #focusedFadedBackgroundColor put: BrAntColors blue6.
	self constantAt: #expanderWidth put: 6
]
