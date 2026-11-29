Class {
	#name : #GtBrickThemePreviewSubThemeModel,
	#superclass : #GtBlocSubThemeModel,
	#instVars : [
		'subThemeLookup',
		'constantEdits'
	],
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #editing }
GtBrickThemePreviewSubThemeModel >> applyConstantEditsToTheme: aTheme [
	| aSubTheme |
	constantEdits ifEmpty: [ ^ false ].
	subThemeLookup ifNil: [ ^ false ].
	aSubTheme := subThemeLookup value: aTheme.
	aSubTheme ifNil: [ ^ false ].
	constantEdits
		keysAndValuesDo: [ :aName :aValue | aSubTheme constantAt: aName put: aValue ].
	^ true
]

{ #category : #editing }
GtBrickThemePreviewSubThemeModel >> changeConstantNamed: aConstantName to: anObject [
	super changeConstantNamed: aConstantName to: anObject.
	constantEdits at: aConstantName put: anObject
]

{ #category : #initialization }
GtBrickThemePreviewSubThemeModel >> initialize [
	super initialize.
	constantEdits := Dictionary new
]

{ #category : #copying }
GtBrickThemePreviewSubThemeModel >> postCopy [
	super postCopy.
	constantEdits := constantEdits copy
]

{ #category : #accessing }
GtBrickThemePreviewSubThemeModel >> subThemeLookup: aBlock [
	subThemeLookup := aBlock
]
