Class {
	#name : #BrGlamorousToggleLayoutAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Toggle - UI'
}

{ #category : #initialization }
BrGlamorousToggleLayoutAptitude >> initialize [
	super initialize.
	
	self add: BrLayoutAlignmentAptitude new.
	self
		addChangeProperty: #(widget layout)
		with: [ BlLinearLayout horizontal ].
]
