Class {
	#name : #BrGlamorousLinkSquaredButtonWithLabelAndIconAptitude,
	#superclass : #BrGlamorousLinkSquaredButtonWithLabelAptitude,
	#category : #'Brick-Button - Aptitude'
}

{ #category : #initialization }
BrGlamorousLinkSquaredButtonWithLabelAndIconAptitude >> initialize [

	super initialize.
	self addAll: { BrGlamorousButtonIconAptitude new. }.
]
