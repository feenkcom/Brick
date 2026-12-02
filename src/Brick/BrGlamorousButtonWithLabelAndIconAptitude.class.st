Class {
	#name : #BrGlamorousButtonWithLabelAndIconAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Button - Aptitude'
}

{ #category : #initialization }
BrGlamorousButtonWithLabelAndIconAptitude >> initialize [
	super initialize.
	
	self addAll: {
		BrGlamorousButtonExteriorAptitude new.
		BrGlamorousButtonRectangularAptitude new.
		BrGlamorousButtonLabelAptitude new.
		BrGlamorousButtonIconAptitude new.
	}
]
