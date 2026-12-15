Class {
	#name : #BrGlamorousEditorSpacingAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Editor - Look'
}

{ #category : #'focus handlers' }
BrGlamorousEditorSpacingAptitude >> blurEvent: anEvent [
	self widgetContent
		border: (BlBorder paint: self theme editor borderColor width: 1)
]

{ #category : #'focus handlers' }
BrGlamorousEditorSpacingAptitude >> focusEvent: anEvent [
	self widgetContent
		border: (BlBorder paint: self theme editor focusedBorderColor width: 1)
]

{ #category : #accessing }
BrGlamorousEditorSpacingAptitude >> initialize [
	super initialize.
	self
		addChangeProperty: #(widgetContent background)
		with: [ self theme default contentBackground ].
	self
		addChangeProperty: #(widgetContent border)
		with: [ BlBorder paint: self theme editor borderColor width: 1 ]
]

{ #category : #initialization }
BrGlamorousEditorSpacingAptitude >> initializeListeners [
	super initializeListeners.
	
	self when: BlFocusOutEvent do: [ :anEvent | self blurEvent: anEvent ].
	self when: BlFocusInEvent do: [ :anEvent | self focusEvent: anEvent ]
]
