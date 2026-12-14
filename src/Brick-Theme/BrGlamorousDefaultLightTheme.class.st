Class {
	#name : #BrGlamorousDefaultLightTheme,
	#superclass : #BrGlamorousDefaultTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousDefaultLightTheme >> initializeConstants [
	super initializeConstants.

	self constantAt: #appBackground put: BrAntColors gray3.
	self constantAt: #backdropBackground put: Color white.
	self constantAt: #contentBackground put: Color white.

	self constantAt: #shadowColor put: BrAntColors gray5.
	self constantAt: #defaultShadowColor put: BrAntColors gray5.
	self constantAt: #focusedShadowColor put: BrGlamorousColors primaryBorderColor.

	self constantAt: #primaryBorderColor put: BrGlamorousColors primaryBorderColor.
	self constantAt: #strongBorderColor put: BrGlamorousColors darkBorderColor.
	self constantAt: #subtleBorderColor put: BrAntColors gray3.

	self
		constantAt: #newsBackgroundColor
		put: BrGlamorousColors newsBackgroundColor.
	self
		constantAt: #expandCollapseTriangleBackgroundColor
		put: BrGlamorousColors expandCollapseTriangleBackgroundColor.

	self
		constantAt: #distinctTenStrongColors
		put: BrGlamorousColors distinctTenStrongColors.
	self
		constantAt: #distinctTenLightColors
		put: BrGlamorousColors distinctTenLightColors.
	self
		constantAt: #backdropEmphasisBackground
		put: (Color fromHexString: '#D9D9D9').

	self constantAt: #navigationBackground put: BrAntColors gray2.

	self constantAt: #smallCornerRadius put: 2.
	self constantAt: #defaultCornerRadius put: 4.
	self constantAt: #largeCornerRadius put: 8
]
