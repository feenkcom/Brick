Class {
	#name : #BrTreeDataSource,
	#superclass : #BlInfiniteDataSource,
	#instVars : [
		'rootNode',
		'treeElement',
		'supportsSelection',
		'selection',
		'nodeTypeStencil',
		'clickToSelectHandler',
		'nodeIdStencil'
	],
	#category : #'Brick-Tree - Support'
}

{ #category : #private }
BrTreeDataSource >> getRowIndex: anElementHolder [
	^ anElementHolder dataSourcePosition
]

{ #category : #initialization }
BrTreeDataSource >> initialize [
	super initialize.
	
	supportsSelection := true.
	selection := BlCompositeSelection new.
	clickToSelectHandler := BrTreeClickToSelectHandler new
]

{ #category : #accessing }
BrTreeDataSource >> itemCount [
	"Return the total number of items in the data set"
	<return: #Number>

	^ rootNode size
]

{ #category : #accessing }
BrTreeDataSource >> itemIdAt: anItemPosition [
	| anItemNode anItemId |

	nodeIdStencil
		ifNil: [ ^ NoId ].

	anItemNode := rootNode at: anItemPosition.

	anItemId := nodeIdStencil
		itemPosition: anItemPosition;
		itemNode: anItemNode;
		build.

	^ anItemId
]

{ #category : #accessing }
BrTreeDataSource >> itemTypeAt: anItemPosition [
	| anItemNode anItemType |
	
	anItemNode := rootNode at: anItemPosition.

	anItemType := nodeTypeStencil
		itemPosition: anItemPosition;
		itemNode: anItemNode;
		build.

	nodeTypeStencil reset.

	^ anItemType
]

{ #category : #'accessing - stencils' }
BrTreeDataSource >> nodeIdStencil: aBrTreeNodeIdStencilBuilder [
	nodeIdStencil := aBrTreeNodeIdStencilBuilder asStencilBuilder: BrTreeNodeIdStencilBuilder.
	hasStableIds := aBrTreeNodeIdStencilBuilder notNil.
	self notifyChanged
]

{ #category : #'accessing - stencils' }
BrTreeDataSource >> nodeTypeStencil: aBrTreeNodeTypeStencilBuilder [
	nodeTypeStencil := aBrTreeNodeTypeStencilBuilder asStencilBuilder: BrTreeNodeTypeStencilBuilder.
	self notifyChanged
]

{ #category : #hooks }
BrTreeDataSource >> onChanged: anAnnouncement [
	treeElement ifNotNil: [ treeElement pruneHiddenSelectionIn: rootNode ].
	anAnnouncement payload
		ifNil: [ self notifyItemsChanged: (anAnnouncement index to: anAnnouncement index) ]
		ifNotNil: [ :aPayload | 
			self
				notifyItemsChanged: (anAnnouncement index to: anAnnouncement index)
				payload: aPayload ]
]

{ #category : #hooks }
BrTreeDataSource >> onCollapsed: anAnnouncement [
	| anInterval |
	anInterval := anAnnouncement from to: anAnnouncement to.
	treeElement
		ifNotNil: [ treeElement rememberSelectionIn: anAnnouncement node at: anInterval ].
	self rowsRemoved: anInterval
]

{ #category : #hooks }
BrTreeDataSource >> onExpanded: anAnnouncement [
	| anInterval theRestoredIndices |
	anInterval := anAnnouncement from to: anAnnouncement to.
	theRestoredIndices := treeElement
			ifNil: [ #() ]
			ifNotNil: [ treeElement restoreSelectionIn: anInterval from: rootNode ].
	self rowsInserted: anInterval restoring: theRestoredIndices
]

{ #category : #hooks }
BrTreeDataSource >> onInserted: anAnnouncement [
	self rowsInserted: (anAnnouncement from to: anAnnouncement to) restoring: #()
]

{ #category : #hooks }
BrTreeDataSource >> onRemoved: anAnnouncement [
	self rowsRemoved: (anAnnouncement from to: anAnnouncement to)
]

{ #category : #private }
BrTreeDataSource >> remapSelectionIndices: anIndexMapping restoring: someIndices before: aStructuralChange [
	treeElement ifNil: [ ^ aStructuralChange value ].
	clickToSelectHandler remapSelectionIndices: anIndexMapping.
	treeElement
		remapSelectionIndices: anIndexMapping
		restoring: someIndices
		beforeNotifying: [ :aSelection | 
			supportsSelection ifTrue: [ selection := aSelection copy ].
			aStructuralChange value ]
]

{ #category : #accessing }
BrTreeDataSource >> rootNode: aTreeNode [
	rootNode
		ifNotNil: [ :aPreviousRoot | aPreviousRoot announcer unsubscribe: self ].
	rootNode := aTreeNode.
	treeElement ifNotNil: [ treeElement pruneHiddenSelectionIn: rootNode ].
	rootNode announcer
		when: BrTreeNodeChanged
		send: #onChanged:
		to: self.
	rootNode announcer
		when: BrTreeNodeExpanded
		send: #onExpanded:
		to: self.
	rootNode announcer
		when: BrTreeNodeCollapsed
		send: #onCollapsed:
		to: self.
	rootNode announcer
		when: BrTreeNodeInserted
		send: #onInserted:
		to: self.
	rootNode announcer
		when: BrTreeNodeRemoved
		send: #onRemoved:
		to: self.

	self notifyChanged
]

{ #category : #private }
BrTreeDataSource >> rowsInserted: anInterval restoring: someIndices [
	anInterval isEmpty ifTrue: [ ^ self ].
	self
		remapSelectionIndices: [ :anIndex | 
			anIndex < anInterval first
				ifTrue: [ anIndex ]
				ifFalse: [ anIndex + anInterval size ] ]
		restoring: someIndices
		before: [ self notifyItemsInserted: anInterval ]
]

{ #category : #private }
BrTreeDataSource >> rowsRemoved: anInterval [
	anInterval isEmpty ifTrue: [ ^ self ].
	self
		remapSelectionIndices: [ :anIndex | 
			anIndex < anInterval first
				ifTrue: [ anIndex ]
				ifFalse: [ anIndex > anInterval last ifTrue: [ anIndex - anInterval size ] ] ]
		restoring: #()
		before: [ self notifyItemsRemoved: anInterval ]
]

{ #category : #accessing }
BrTreeDataSource >> selection [
	<return: #BlSelection>
	
	^ selection
]

{ #category : #accessing }
BrTreeDataSource >> selection: aBlSelection [
	supportsSelection ifFalse: [ ^ self ].

	selection = aBlSelection ifTrue: [ ^ self ].
	selection
		do: [ :eachMonotoneSelection | self notifyItemsChanged: eachMonotoneSelection indices ].
	selection := aBlSelection.
	selection
		do: [ :eachMonotoneSelection | self notifyItemsChanged: eachMonotoneSelection indices ]
]

{ #category : #accessing }
BrTreeDataSource >> supportsSelection: aBoolean [
	supportsSelection := aBoolean
]

{ #category : #accessing }
BrTreeDataSource >> treeElement [
	^ treeElement
]

{ #category : #accessing }
BrTreeDataSource >> treeElement: anObject [
	treeElement := anObject.
	clickToSelectHandler treeWidget: treeElement.
	(treeElement isNotNil and: [ rootNode isNotNil ])
		ifTrue: [ treeElement pruneHiddenSelectionIn: rootNode ]
]

{ #category : #selection }
BrTreeDataSource >> updateSelectionStateOf: aRowElement at: aPosition [
	supportsSelection ifFalse: [ ^ self ].
	(self selection containsIndex: aPosition)
		ifTrue: [ aRowElement states addState: BlElementSelectedState uniqueInstance ]
		ifFalse: [ aRowElement states removeState: BlElementSelectedState uniqueInstance ]
]
