Class {
	#name : #BrGlamorousMetadataLabelAptitude,
	#superclass : #BrGlamorousLabelAptitude,
	#category : #'Brick-Label - Look'
}

{ #category : #initialization }
BrGlamorousMetadataLabelAptitude >> initialize [
	super initialize.
	
	self foreground: self theme label metadataTextForeground
]
