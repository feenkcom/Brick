"
I am one piece of a paragraph. I keep the range that the piece takes in the paragraph and the range that it takes in the source. The two differ for a preview text.
"
Class {
	#name : #BrTextEditorSourceMapPiece,
	#superclass : #Object,
	#instVars : [
		'paragraphStart',
		'paragraphLength',
		'sourceStart',
		'sourceLength',
		'isPreview'
	],
	#category : #'Brick-Editor-UI'
}

{ #category : #'instance creation' }
BrTextEditorSourceMapPiece class >> paragraphStart: aParagraphStart length: aParagraphLength sourceStart: aSourceStart length: aSourceLength isPreview: aBoolean [
	^ self new
		initializeParagraphStart: aParagraphStart
		length: aParagraphLength
		sourceStart: aSourceStart
		length: aSourceLength
		isPreview: aBoolean
]

{ #category : #testing }
BrTextEditorSourceMapPiece >> includesParagraphOffset: anOffset [
	^ anOffset >= paragraphStart and: [ anOffset < self paragraphEnd ]
]

{ #category : #testing }
BrTextEditorSourceMapPiece >> includesSourceOffset: anOffset [
	^ anOffset >= sourceStart and: [ anOffset < self sourceEnd ]
]

{ #category : #initialization }
BrTextEditorSourceMapPiece >> initializeParagraphStart: aParagraphStart length: aParagraphLength sourceStart: aSourceStart length: aSourceLength isPreview: aBoolean [
	paragraphStart := aParagraphStart.
	paragraphLength := aParagraphLength.
	sourceStart := aSourceStart.
	sourceLength := aSourceLength.
	isPreview := aBoolean
]

{ #category : #accessing }
BrTextEditorSourceMapPiece >> paragraphEnd [
	^ paragraphStart + paragraphLength
]

{ #category : #converting }
BrTextEditorSourceMapPiece >> paragraphOffsetAt: aSourceOffset [
	^ isPreview
		ifTrue: [ paragraphStart ]
		ifFalse: [ paragraphStart + (aSourceOffset - sourceStart) ]
]

{ #category : #accessing }
BrTextEditorSourceMapPiece >> paragraphStart [
	^ paragraphStart
]

{ #category : #accessing }
BrTextEditorSourceMapPiece >> sourceEnd [
	^ sourceStart + sourceLength
]

{ #category : #converting }
BrTextEditorSourceMapPiece >> sourcePositionAt: aParagraphOffset [
	| localOffset |
	localOffset := aParagraphOffset - paragraphStart.
	^ isPreview
		ifTrue: [ BrTextEditorSourcePosition
				sourceOffset: sourceStart
				previewOffset: localOffset ]
		ifFalse: [ BrTextEditorSourcePosition sourceOffset: sourceStart + localOffset ]
]
