"
I convert between offsets of a paragraph and positions in its source. A paragraph element adds my pieces in the order in which it builds its paragraph.
"
Class {
	#name : #BrTextEditorSourceMap,
	#superclass : #Object,
	#instVars : [
		'pieces'
	],
	#category : #'Brick-Editor-UI'
}

{ #category : #adding }
BrTextEditorSourceMap >> addParagraphLength: aParagraphLength sourceLength: aSourceLength isPreview: aBoolean [
	pieces
		add: (BrTextEditorSourceMapPiece
				paragraphStart: self paragraphLength
				length: aParagraphLength
				sourceStart: self sourceLength
				length: aSourceLength
				isPreview: aBoolean)
]

{ #category : #adding }
BrTextEditorSourceMap >> addPlaceholder: aSourceLength [
	"A paragraph counts a placeholder with as many characters as it has in the source"

	self addText: aSourceLength
]

{ #category : #adding }
BrTextEditorSourceMap >> addPreview: aLength replacing: aSourceLength [
	self
		addParagraphLength: aLength
		sourceLength: aSourceLength
		isPreview: true
]

{ #category : #adding }
BrTextEditorSourceMap >> addText: aLength [
	self
		addParagraphLength: aLength
		sourceLength: aLength
		isPreview: false
]

{ #category : #initialization }
BrTextEditorSourceMap >> initialize [
	super initialize.
	pieces := OrderedCollection new
]

{ #category : #accessing }
BrTextEditorSourceMap >> paragraphLength [
	^ pieces ifEmpty: [ 0 ] ifNotEmpty: [ pieces last paragraphEnd ]
]

{ #category : #converting }
BrTextEditorSourceMap >> paragraphOffsetAt: aSourceOffset [
	^ pieces
		detect: [ :each | each includesSourceOffset: aSourceOffset ]
		ifFound: [ :aPiece | aPiece paragraphOffsetAt: aSourceOffset ]
		ifNone: [ self paragraphLength + (aSourceOffset - self sourceLength max: 0) ]
]

{ #category : #accessing }
BrTextEditorSourceMap >> pieces [
	^ pieces
]

{ #category : #accessing }
BrTextEditorSourceMap >> sourceLength [
	^ pieces ifEmpty: [ 0 ] ifNotEmpty: [ pieces last sourceEnd ]
]

{ #category : #converting }
BrTextEditorSourceMap >> sourceOffsetAt: aParagraphOffset [
	^ (self sourcePositionAt: aParagraphOffset) sourceOffset
]

{ #category : #converting }
BrTextEditorSourceMap >> sourcePositionAt: aParagraphOffset [
	^ pieces
		detect: [ :each | each includesParagraphOffset: aParagraphOffset ]
		ifFound: [ :aPiece | aPiece sourcePositionAt: aParagraphOffset ]
		ifNone: [ BrTextEditorSourcePosition
				sourceOffset: self sourceLength + (aParagraphOffset - self paragraphLength max: 0) ]
]
