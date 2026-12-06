Class {
	#name : #BrGlamorousDefaultLightTheme,
	#superclass : #BrGlamorousDefaultTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousDefaultLightTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #shadowColor put: BrGlamorousColors shadowColor.
	self constantAt: #defaultShadowColor put: BrGlamorousColors defaultShadowColor.
	self constantAt: #focusedShadowColor put: BrGlamorousColors primaryBorderColor.

	self constantAt: #primaryBorderColor put: BrGlamorousColors primaryBorderColor.
	self constantAt: #strongBorderColor put: BrGlamorousColors darkBorderColor.
	self constantAt: #subtleBorderColor put: BrGlamorousColors lightBorderColor.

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
		constantAt: #appBackground
		put: BrGlamorousColors defaultHeaderBackgroundColor.
	self constantAt: #contentBackground put: Color white.
	self constantAt: #backdropBackground put: BrGlamorousColors backdropColor.
	self
		constantAt: #backdropEmphasisBackground
		put: (Color fromHexString: '#D9D9D9').

	self
		constantAt: #navigationBackground
		put: BrGlamorousColors neutralBackgroundColor
]
