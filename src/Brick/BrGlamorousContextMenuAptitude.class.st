Class {
	#name : #BrGlamorousContextMenuAptitude,
	#superclass : #BrContextMenuAptitude,
	#category : #'Brick-Context Menu - Look'
}

{ #category : #'instance creation' }
BrGlamorousContextMenuAptitude >> initialize [
	super initialize.

	self add: BrGlamorousAnchoredAptitude
]
