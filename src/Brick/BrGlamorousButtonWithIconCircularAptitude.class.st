Class {
	#name : #BrGlamorousButtonWithIconCircularAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Button - Aptitude'
}

{ #category : #initialization }
BrGlamorousButtonWithIconCircularAptitude >> initialize [
	super initialize.
	self
		addAll: {BrGlamorousButtonExteriorAptitude new.
				BrGlamorousButtonCircularAptitude new.
				BrGlamorousButtonIconAptitude new.
				BrGlamorousButtonWithLabelTooltipAptitude2 new}
]
