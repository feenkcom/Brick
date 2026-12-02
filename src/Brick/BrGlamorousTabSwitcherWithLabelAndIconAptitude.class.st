Class {
	#name : #BrGlamorousTabSwitcherWithLabelAndIconAptitude,
	#superclass : #BrGlamorousTabSwitcherAptitude,
	#category : #'Brick-Tabs - Look'
}

{ #category : #initialization }
BrGlamorousTabSwitcherWithLabelAndIconAptitude >> initialize [
	super initialize.

	self add: (BrGlamorousButtonLabelAndIconAptitude new
		defaultColor: Color black;
		hoveredColor: Color black;
		pressedColor: Color black;
		selectedColor: Color black).
	
	self addChangeProperty: #(widget geometry) with: [ 
		BlStadiumGeometry new ].
]
