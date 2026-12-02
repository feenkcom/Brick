Class {
	#name : #BrGlamorousCodeEditorAptitude,
	#superclass : #BrGlamorousEditorAptitude,
	#category : #'Brick-Editor - Look'
}

{ #category : #initialization }
BrGlamorousCodeEditorAptitude >> initialize [
	super initialize.
	self defaultFont: self theme editor defaultCodeFont
]
