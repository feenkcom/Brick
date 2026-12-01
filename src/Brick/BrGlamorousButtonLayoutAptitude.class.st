Class {
	#name : #BrGlamorousButtonLayoutAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Button - Support'
}

{ #category : #initialization }
BrGlamorousButtonLayoutAptitude >> initialize [
	super initialize.
	
	self add: BrLayoutAlignmentAptitude new.
	self
		addChangeProperty: #(widget layout)
		with: [ BlLinearLayout horizontal ]
]
