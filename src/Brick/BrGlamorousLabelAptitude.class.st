Class {
	#name : #BrGlamorousLabelAptitude,
	#superclass : #BrGlamorousTextLabelAptitude,
	#category : #'Brick-Label - Look'
}

{ #category : #initialization }
BrGlamorousLabelAptitude >> initialize [
	super initialize.
	self label defaultTextForeground: self theme label defaultTextForeground.
	self add: BrLayoutAlignmentAptitude new.
	self addChangeProperty: #(widget layout) with: [ BlLinearLayout horizontal ]
]

{ #category : #initialization }
BrGlamorousLabelAptitude >> initializeDefaultFont [
	self defaultFont: self theme label defaultTextFont
]
