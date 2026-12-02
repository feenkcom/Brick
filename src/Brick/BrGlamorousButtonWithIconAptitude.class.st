Class {
	#name : #BrGlamorousButtonWithIconAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Button - Aptitude'
}

{ #category : #initialization }
BrGlamorousButtonWithIconAptitude >> initialize [
	super initialize.

	self
		addAll: {BrGlamorousButtonExteriorAptitude new.
				BrGlamorousButtonRectangularAptitude new.
				BrGlamorousButtonIconAptitude new.
				BrGlamorousButtonWithLabelTooltipAptitude2 new}
]
