Class {
	#name : #BrTextEditorSourceMapExamples,
	#superclass : #Object,
	#category : #'Brick-Editor-Examples'
}

{ #category : #examples }
BrTextEditorSourceMapExamples >> offsetsAroundPreview [
	<gtExample>
	<return: #BrTextEditorSourceMap>
	| map |
	map := self replacedTextWithPreview.
	self assert: (map sourceOffsetAt: 3) equals: 3.
	self assert: (map sourceOffsetAt: 17) equals: 54.
	self assert: (map sourceOffsetAt: 25) equals: 62.
	self assert: (map paragraphOffsetAt: 20) equals: 4.
	self assert: (map paragraphOffsetAt: 54) equals: 17.
	self assert: (map paragraphOffsetAt: 62) equals: 25.
	^ map
]

{ #category : #examples }
BrTextEditorSourceMapExamples >> positionInsidePreview [
	<gtExample>
	<return: #BrTextEditorSourcePosition>
	| position |
	position := self replacedTextWithPreview sourcePositionAt: 6.
	self assert: position sourceOffset equals: 45.
	self assert: position previewOffset equals: 2.
	^ position
]

{ #category : #examples }
BrTextEditorSourceMapExamples >> replacedTextWithPreview [
	"The map of 'and [name](https://very-long-domain-name.org) something else. ' shown as 'and name something else. '"

	<gtExample>
	<return: #BrTextEditorSourceMap>
	| map |
	map := BrTextEditorSourceMap new.
	map
		addText: 4;
		addPreview: 0 replacing: 41;
		addPreview: 4 replacing: 0;
		addText: 17.
	self assert: map paragraphLength equals: 25.
	self assert: map sourceLength equals: 62.
	^ map
]
