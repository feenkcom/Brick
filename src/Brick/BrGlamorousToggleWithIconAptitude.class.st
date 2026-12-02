Class {
	#name : #BrGlamorousToggleWithIconAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Toggle - Look'
}

{ #category : #initialization }
BrGlamorousToggleWithIconAptitude >> initialize [
	super initialize.

	self add: BrGlamorousButtonIconAptitude new.
	self add: (BrGlamorousToggleRectangularAptitude new cornerRadius: 0).
	self add: BrGlamorousToggleBackgroundAptitude new.
	self add: BrGlamorousButtonWithLabelTooltipAptitude2 new
]
