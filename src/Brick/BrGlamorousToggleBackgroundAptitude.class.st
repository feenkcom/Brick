Class {
	#name : #BrGlamorousToggleBackgroundAptitude,
	#superclass : #BrToggleAptitude,
	#category : #'Brick-Toggle - UI'
}

{ #category : #initialization }
BrGlamorousToggleBackgroundAptitude >> initialize [
	super initialize.
	self
		activated: [ :aStyle | 
			aStyle background:
				self theme button defaultBorderColor lighter ]
]
