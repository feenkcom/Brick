Class {
	#name : #BrGlamorousSpaceTabWithIconAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Tabs - Look'
}

{ #category : #initialization }
BrGlamorousSpaceTabWithIconAptitude >> initialize [
	super initialize.
	
	self add: BrIconAptitude new.
	self add: BrGlamorousSpaceTabBasicAptitude new.
]
