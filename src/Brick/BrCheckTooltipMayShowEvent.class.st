Class {
	#name : #BrCheckTooltipMayShowEvent,
	#superclass : #BlEvent,
	#instVars : [
		'allowsShowing'
	],
	#category : #'Brick-Menu - Events'
}

{ #category : #testing }
BrCheckTooltipMayShowEvent >> allowsShowing [
	^ allowsShowing
]

{ #category : #initialization }
BrCheckTooltipMayShowEvent >> initialize [
	super initialize.
	allowsShowing := true
]

{ #category : #accessing }
BrCheckTooltipMayShowEvent >> preventShowing [
	allowsShowing := false
]
