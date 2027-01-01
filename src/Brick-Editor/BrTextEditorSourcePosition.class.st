"
I am a position in the source of a text editor paragraph.

When the position is inside a preview text, which is not part of the source, ==sourceOffset== is where the preview is anchored in the source and ==previewOffset== is the position inside the preview. Otherwise ==previewOffset== is nil.
"
Class {
	#name : #BrTextEditorSourcePosition,
	#superclass : #Object,
	#instVars : [
		'sourceOffset',
		'previewOffset'
	],
	#category : #'Brick-Editor-UI'
}

{ #category : #'instance creation' }
BrTextEditorSourcePosition class >> sourceOffset: aSourceOffset [
	^ self sourceOffset: aSourceOffset previewOffset: nil
]

{ #category : #'instance creation' }
BrTextEditorSourcePosition class >> sourceOffset: aSourceOffset previewOffset: aPreviewOffset [
	^ self new initializeSourceOffset: aSourceOffset previewOffset: aPreviewOffset
]

{ #category : #initialization }
BrTextEditorSourcePosition >> initializeSourceOffset: aSourceOffset previewOffset: aPreviewOffset [
	sourceOffset := aSourceOffset.
	previewOffset := aPreviewOffset
]

{ #category : #testing }
BrTextEditorSourcePosition >> isInPreview [
	^ previewOffset isNotNil
]

{ #category : #accessing }
BrTextEditorSourcePosition >> previewOffset [
	^ previewOffset
]

{ #category : #printing }
BrTextEditorSourcePosition >> printOn: aStream [
	super printOn: aStream.
	aStream
		nextPut: $(;
		print: sourceOffset.
	self isInPreview
		ifTrue: [ aStream
				nextPutAll: ', preview ';
				print: previewOffset ].
	aStream nextPut: $)
]

{ #category : #accessing }
BrTextEditorSourcePosition >> sourceOffset [
	^ sourceOffset
]
