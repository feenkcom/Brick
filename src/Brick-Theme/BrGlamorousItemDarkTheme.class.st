Class {
	#name : #BrGlamorousItemDarkTheme,
	#superclass : #BrGlamorousItemTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousItemDarkTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #selectedColor put: BrAntColors blue6.
	self constantAt: #deselectedColor put: Color transparent.
	self constantAt: #hoveredColor put: BrAntColors gray8.
	self constantAt: #pressedColor put: BrAntColors gray7.
	self constantAt: #defaultColor put: Color transparent.
	self constantAt: #focusedBorderColor put: BrAntColors blue5.
]
