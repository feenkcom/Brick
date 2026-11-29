Class {
	#name : #BrTreeItemHolder,
	#superclass : #BlInfiniteHolder,
	#instVars : [
		'rowValue',
		'rowNode'
	],
	#category : #'Brick-Tree - Support'
}

{ #category : #accessing }
BrTreeItemHolder >> itemElement: anElement [
	itemElement := anElement.
	itemElement compositingMode wantsCompositionLayer
		ifFalse: [ itemElement beInSeparateCompositionLayer ]
]

{ #category : #updating }
BrTreeItemHolder >> offsetPositionBy: anOffset applyToPreLayout: shouldApplyToPreLayout [
	super offsetPositionBy: anOffset applyToPreLayout: shouldApplyToPreLayout.
	(self isBound and: [ self isRemoved not ]) ifFalse: [ ^ self ].	"Use the holder position because dataSourcePosition also applies pending updates."
	self infiniteElement
		ifNotNil: [ :anInfiniteElement | 
			anInfiniteElement dataSource
				updateSelectionStateOf: self itemElement
				at: self position ]
]

{ #category : #accessing }
BrTreeItemHolder >> rowNode [
	<return: #BrTreeNode>

	^ rowNode
]

{ #category : #accessing }
BrTreeItemHolder >> rowNode: aBrTreeNode [
	rowNode := aBrTreeNode
]
