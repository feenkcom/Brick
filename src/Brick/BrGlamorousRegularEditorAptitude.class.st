Class {
	#name : #BrGlamorousRegularEditorAptitude,
	#superclass : #BrGlamorousEditorAptitude,
	#category : #'Brick-Editor - Look'
}

{ #category : #initialization }
BrGlamorousRegularEditorAptitude >> initialize [
	super initialize.
	self defaultFont: self theme editor defaultTextFont
]
