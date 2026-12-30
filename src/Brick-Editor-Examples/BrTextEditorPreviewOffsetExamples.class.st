Class {
	#name : #BrTextEditorPreviewOffsetExamples,
	#superclass : #Object,
	#category : #'Brick-Editor-Examples'
}

{ #category : #examples }
BrTextEditorPreviewOffsetExamples >> clickAfterPreviewFindsClickedCharacter [
	<gtExample>
	<return: #BrEditor>
	| editor point found |
	editor := self editorWithTextualPreview.
	point := self
			clickPointBefore: ('and name something else. ' indexOf: $g) - 1
			in: self editorWithPreviewedTextOnly.
	found := editor editor navigator
			findTextIndexAtScreenPosition: point
			ifAbsent: [ nil ].
	self assert: found equals: (self source indexOf: $g startingAt: 46) - 1.
	^ editor
]

{ #category : #examples }
BrTextEditorPreviewOffsetExamples >> clickInsidePreviewFindsPreviewAnchor [
	<gtExample>
	<return: #BrEditor>
	| editor point found |
	editor := self editorWithTextualPreview.
	point := self clickPointBefore: 6 in: self editorWithPreviewedTextOnly.
	found := editor editor navigator
			findTextIndexAtScreenPosition: point
			ifAbsent: [ nil ].
	self assert: found equals: 45.
	^ editor
]

{ #category : #accessing }
BrTextEditorPreviewOffsetExamples >> clickPointBefore: aCharacterOffset in: anEditor [
	| paragraph rectangle |
	paragraph := self paragraphOf: anEditor.
	rectangle := paragraph cursorRectangleForCharacter: aCharacterOffset.
	^ paragraph
		localPointToGlobal: rectangle center + paragraph padding topLeft + (1 @ 0)
]

{ #category : #examples }
BrTextEditorPreviewOffsetExamples >> cursorAfterPreviewIsDrawnAtItsCharacter [
	<gtExample>
	<return: #BrEditor>
	| editor actual expected |
	editor := self editorWithTextualPreview.
	actual := (self paragraphOf: editor)
			cursorRectangleForCharacter: (self source indexOf: $g startingAt: 46) - 1.
	expected := (self paragraphOf: self editorWithPreviewedTextOnly)
			cursorRectangleForCharacter: ('and name something else. ' indexOf: $g) - 1.
	self assert: (actual left closeTo: expected left precision: 0.01).
	^ editor
]

{ #category : #examples }
BrTextEditorPreviewOffsetExamples >> editorWithPreviewedTextOnly [
	<gtExample>
	<return: #BrEditor>
	^ self editorWithText: (self textWithFixedFont: 'and name something else. ')
]

{ #category : #accessing }
BrTextEditorPreviewOffsetExamples >> editorWithText: aText [
	| editor |
	editor := BrEditor new
			aptitude: BrGlamorousRegularEditorAptitude new;
			text: aText;
			size: 600 @ 100;
			yourself.
	editor forceLayout.
	^ editor
]

{ #category : #examples }
BrTextEditorPreviewOffsetExamples >> editorWithTextualPreview [
	<gtExample>
	<return: #BrEditor>
	| text editor |
	text := self textWithFixedFont: self source.
	(text from: 5 to: 45) previewAsText: (self textWithFixedFont: 'name').
	editor := self editorWithText: text.
	self assert: editor text asString equals: self source.
	^ editor
]

{ #category : #accessing }
BrTextEditorPreviewOffsetExamples >> paragraphOf: anEditor [
	^ (anEditor
		allChildrenBreadthFirstSelect: [ :each | each class = BrTextEditorParagraphElement ])
		first
]

{ #category : #accessing }
BrTextEditorPreviewOffsetExamples >> source [
	^ 'and [name](https://very-long-domain-name.org) something else. '
]

{ #category : #accessing }
BrTextEditorPreviewOffsetExamples >> textWithFixedFont: aString [
	"The preview and the text around it need the same font, else their widths differ between platforms"

	^ aString asRopedText
		fontName: 'Source Sans Pro';
		fontSize: 14
]
