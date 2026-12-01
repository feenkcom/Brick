Class {
	#name : #BrGlamorousTooltipAptitude,
	#superclass : #BrTooltipAptitude,
	#category : #'Brick-Tooltip - Look'
}

{ #category : #initialization }
BrGlamorousTooltipAptitude >> initialize [
	super initialize.
	self add: BrGlamorousAnchoredAptitude
]
