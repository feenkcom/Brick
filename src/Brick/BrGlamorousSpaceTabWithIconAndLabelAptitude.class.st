Class {
	#name : #BrGlamorousSpaceTabWithIconAndLabelAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Tabs - Look'
}

{ #category : #initialization }
BrGlamorousSpaceTabWithIconAndLabelAptitude >> initialize [
	super initialize.

	self add: BrGlamorousSpaceTabIconAptitude new.
	self
		add: (BrGlamorousTextLabelAptitude new
				foreground: self theme label defaultTextForeground).
	self add: BrGlamorousSpaceTabBasicAptitude new
]
