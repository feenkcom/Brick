Class {
	#name : #BrGlamorousItemLightTheme,
	#superclass : #BrGlamorousItemTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousItemLightTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #defaultColor put: Color transparent.
	self constantAt: #selectedColor put: BrAntColors blue2.
	self constantAt: #deselectedColor put: Color transparent.
	self constantAt: #hoveredColor put: (BrAntColors gray4 alpha: 0.5).
	self constantAt: #pressedColor put: (BrAntColors gray5 alpha: 0.5).
	self constantAt: #focusedBorderColor put: BrAntColors blue3
]
