Class {
	#name : #BrGlamorousSummaryLabelAptitude,
	#superclass : #BrGlamorousLabelAptitude,
	#category : #'Brick-Label - Look'
}

{ #category : #initialization }
BrGlamorousSummaryLabelAptitude >> initialize [
	super initialize.
	
	self foreground: self theme label summaryTextForeground
]
