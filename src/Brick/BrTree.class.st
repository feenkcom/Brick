Class {
	#name : #BrTree,
	#superclass : #BlElement,
	#traits : 'TBrLayoutResizable + TBrSelectable + TBrScrollable + TBrSelectionReveal',
	#classTraits : 'TBrLayoutResizable classTrait + TBrSelectable classTrait + TBrScrollable classTrait + TBrSelectionReveal classTrait',
	#instVars : [
		'selectionCallback',
		'selectionModel',
		'hiddenSelectedNodes'
	],
	#category : #'Brick-Tree - UI'
}

{ #category : #'instance  creation' }
BrTree class >> multiSelection [
	^ self basicNew
		initialize;
		initializeAptitude: self newMultiSelectionAptitude
]

{ #category : #'instance  creation' }
BrTree class >> new [
	^ self singleSelection
]

{ #category : #'instance  creation' }
BrTree class >> newMultiSelectionAptitude [
	^ self subclassResponsibility
]

{ #category : #'instance  creation' }
BrTree class >> newSingleSelectionAptitude [
	^ self subclassResponsibility
]

{ #category : #'instance  creation' }
BrTree class >> singleSelection [
	^ self basicNew
		initialize;
		initializeAptitude: self newSingleSelectionAptitude
]

{ #category : #'api - tree' }
BrTree >> collapseAll [
	self viewModel collapseAll
]

{ #category : #'api - tree' }
BrTree >> collapseAt: aLevelIndex [
	self viewModel collapseAt: aLevelIndex
]

{ #category : #initialization }
BrTree >> defaultListModel [
	^ BrAbstractTreeModel new
]

{ #category : #accessing }
BrTree >> defaultSelectionCallback [
	^ [ :indices | 
	indices size = 1
		ifTrue: [ self viewModel itemAt: indices first ]
		ifFalse: [ indices collect: [ :anIndex | self viewModel itemAt: anIndex ] ] ]
]

{ #category : #selection }
BrTree >> deselectAll [
	self forgetHiddenSelection.
	selectionModel deselectAll
]

{ #category : #'api - tree' }
BrTree >> expandAll [
	"Expand all items in the receiver.
	Only items that currently have children will be expanded.  Others will remain collapsed, even if they have children added at a later time"

	self viewModel expandAll
]

{ #category : #'api - tree' }
BrTree >> expandOneLevel [
	self expandUpTo: 1
]

{ #category : #'api - tree' }
BrTree >> expandSuchThat: anOneArgBlock [
	"It stops expanding children if a parent node does not satisfy the condition."
	self viewModel expandSuchThat: anOneArgBlock
]

{ #category : #'api - tree' }
BrTree >> expandUpTo: aLevelIndex [
	self viewModel expandUpTo: aLevelIndex
]

{ #category : #private }
BrTree >> forgetHiddenSelection [
	hiddenSelectedNodes := nil
]

{ #category : #initialization }
BrTree >> initialize [
	super initialize.

	self viewModel: (self defaultListModel
		add: (selectionModel := BrSelectionModel new)).
	
	self matchParent.
	
	self selectionCallback: self defaultSelectionCallback.
	
	self beFocusable.
	self initializeEventHandlers
]

{ #category : #initialization }
BrTree >> initializeAptitude: aGroupedListAptitude [
	self addAptitude: aGroupedListAptitude
]

{ #category : #initialization }
BrTree >> initializeEventHandlers [
	"shortcuts only work when tree has focus.
	click handler must not be added as a filter"

	self
		when: BlClickEvent do: [ :anEvent | anEvent currentTarget requestFocus ];
		addShortcut: (BlShortcutWithAction new
				combination: BlKeyCombination arrowDown;
				action: [ :anEvent | self selectAndRevealUsing: [ :aTree | aTree selectNext ] dueTo: anEvent ]);
		addShortcut: (BlShortcutWithAction new
				combination: BlKeyCombination arrowUp;
				action: [ :anEvent | self selectAndRevealUsing: [ :aTree | aTree selectPrevious ] dueTo: anEvent ]);
		addShortcut: (BlShortcutWithAction new
				combination: BlKeyCombination arrowLeft;
				action: [ self selectedNodeDo: #collapse ]);
		addShortcut: (BlShortcutWithAction new
				combination: BlKeyCombination arrowRight;
				action: [ self selectedNodeDo: #expand ])
]

{ #category : #accessing }
BrTree >> items: aCollectionOfItems children: aBlockOrValuable [
	self
		deprecated: 'Use #items:lazy: instead'
		transformWith: '`@receiver items: `@statements1 children: `@statements2' -> '`@receiver items: `@statements1 lazy: `@statements2'.

	self viewModel items: aCollectionOfItems children: aBlockOrValuable
]

{ #category : #'api - tree' }
BrTree >> items: aCollectionOfItems immediate: aBlockOrValuable [
	"Set the root items and an immediate computation block applied on each child recursively
	at the moment of assigning items, as opposed to the lazy version #items:children:"

	self viewModel items: aCollectionOfItems immediate: aBlockOrValuable
]

{ #category : #'api - tree' }
BrTree >> items: aCollectionOfItems lazy: aBlockOrValuable [
	"Set the root items and a lazy computation block that will be applied on each child recursively
	when a corresponding node is expanded, as opposed to an immediate version #items:immediate:"

	self viewModel items: aCollectionOfItems children: aBlockOrValuable
]

{ #category : #'api - selection' }
BrTree >> maxSelectionIndex [
	<return: #Number>

	^ self viewModel root size
]

{ #category : #'api - tree' }
BrTree >> nodeAt: aTreeIndex [
	<return: #BrTreeNode>

	^ self viewModel itemAt: aTreeIndex
]

{ #category : #private }
BrTree >> pruneHiddenSelectionIn: aRootNode [
	hiddenSelectedNodes ifNil: [ ^ self ].
	hiddenSelectedNodes
		removeAllSuchThat: [ :aNode | (aNode isInTreeRootedAt: aRootNode) not ].
	hiddenSelectedNodes ifEmpty: [ self forgetHiddenSelection ]
]

{ #category : #private }
BrTree >> remapSelectionIndices: anIndexMapping restoring: someIndices beforeNotifying: aBlock [
	selectionModel
		remapIndices: anIndexMapping
		restoring: someIndices
		beforeNotifying: aBlock
]

{ #category : #private }
BrTree >> rememberSelectionIn: aBranch at: anInterval [
	self selectedIndices
		do: [ :anIndex | 
			(anInterval includes: anIndex)
				ifTrue: [ hiddenSelectedNodes ifNil: [ hiddenSelectedNodes := IdentitySet new ].
					hiddenSelectedNodes add: (aBranch childAtBeforeCollapse: anIndex) ] ]
]

{ #category : #private }
BrTree >> restoreSelectionIn: anInterval from: aRootNode [
	| theVisibleNodes |
	hiddenSelectedNodes ifNil: [ ^ #() ].
	theVisibleNodes := hiddenSelectedNodes
			select: [ :aNode | 
				(anInterval includes: aNode indexInTree)
					and: [ (aRootNode at: aNode indexInTree) == aNode ] ].
	hiddenSelectedNodes removeAll: theVisibleNodes.
	hiddenSelectedNodes ifEmpty: [ self forgetHiddenSelection ].
	^ theVisibleNodes collect: #indexInTree
]

{ #category : #scripting }
BrTree >> scrollTo: anIndex [
	self
		deprecated: 'Use scrollToIndex: instead'
		transformWith: '`@receiver scrollTo: `@arg' -> '`@receiver scrollToIndex: `@arg'.
		
	self scrollToIndex: anIndex
]

{ #category : #'api - scrolling' }
BrTree >> scrollToItem: anObject [
	"Request a scrollable widget to scroll to a given item and return true if the item was found
	and scrolling request registered, false otherwise"
	<return: #Boolean>
	
	self viewModel root
		allChildrenNodesBreadthFirstDo: [ :treeNode | 
			treeNode ensureChildrenNodes.
			anObject = treeNode value
				ifTrue: [
					self scrollToIndex: treeNode indexInTree.
					^ true ] ].
			
	^ false
]

{ #category : #'api - scrolling' }
BrTree >> scrollToItemSuchThat: aBlock [
	"Request a scrollable widget to scroll to a given item that satisfies aBlock condition.
	Return true if the item was found and scrolling request registered, false otherwise"
	<return: #Boolean>
	
	self viewModel root
		allChildrenNodesBreadthFirstDo: [ :treeNode | 
			treeNode ensureChildrenNodes.
			(aBlock value: treeNode value)
				ifTrue: [
					self scrollToIndex: treeNode indexInTree.
					^ true ] ].
			
	^ false
]

{ #category : #'api - selection' }
BrTree >> selectAndRevealNode: aTreeNode [
	(aTreeNode hasParent and: [ aTreeNode isInTreeRootedAt: self viewModel root ])
		ifFalse: [ ^ self ].
	self forgetHiddenSelection.
	aTreeNode
		withAllParentNodesDo: [ :aNode | 
			(aTreeNode isInTreeRootedAt: self viewModel root) ifFalse: [ ^ self ].
			aNode expand ].
	(self visibleIndexOfNode: aTreeNode)
		ifNotNil: [ :anIndex | 
			(self isSelectedAt: anIndex) ifFalse: [ self selectOne: anIndex ].
			(self visibleIndexOfNode: aTreeNode)
				ifNotNil: [ :aCurrentIndex | self revealIndex: aCurrentIndex smooth: false ] ]
]

{ #category : #'api - selection' }
BrTree >> selectAndScrollTo: anObject [
	self viewModel root
		allChildrenNodesBreadthFirstDo: [ :treeNode | 
			treeNode ensureChildrenNodes.
			anObject = treeNode value ifTrue: [ self selectAndRevealNode: treeNode ] ]
]

{ #category : #selection }
BrTree >> selectOne: anIndex [
	self selectOne: anIndex dueTo: nil
]

{ #category : #selection }
BrTree >> selectOne: anIndex dueTo: aSourceEvent [
	self forgetHiddenSelection.
	selectionModel selectOne: anIndex dueTo: aSourceEvent
]

{ #category : #selection }
BrTree >> selectSeveral: someIndices [
	self selectSeveral: someIndices dueTo: nil
]

{ #category : #selection }
BrTree >> selectSeveral: someIndices dueTo: aSourceEvent [
	self forgetHiddenSelection.
	selectionModel selectSeveral: someIndices dueTo: aSourceEvent
]

{ #category : #'api - selection' }
BrTree >> selectedItems [
	^ self selectedNodes collect: #value
]

{ #category : #'api - selection' }
BrTree >> selectedNodeDo: aBlock [
	"Evaluate aBlock with the currently selected node"
	
	self selectedIndices
		ifNotEmpty: [ :theIndices |
			(theIndices first between: 1 and: self viewModel itemCount)
				ifTrue: [ aBlock cull: (self viewModel itemAt: theIndices first) cull: theIndices first ] ]
]

{ #category : #'api - selection' }
BrTree >> selectedNodes [
	<return: #Array of: #BrTreeNode>
	^ Array
		new: self selectedIndices size
		streamContents: [ :aStream | 
			self selectedIndices
				do: [ :anIndex | 
					(anIndex between: 1 and: self viewModel itemCount)
						ifTrue: [ aStream nextPut: (self viewModel itemAt: anIndex) ] ] ]
]

{ #category : #accessing }
BrTree >> selectionCallback [
	^ selectionCallback
]

{ #category : #accessing }
BrTree >> selectionCallback: aBlock [
	selectionCallback := aBlock
]

{ #category : #private }
BrTree >> visibleIndexOfNode: aNode [
	| anIndex |
	anIndex := aNode indexInTree.
	((anIndex between: 1 and: self maxSelectionIndex)
		and: [ (self nodeAt: anIndex) == aNode ]) ifTrue: [ ^ anIndex ].
	^ nil
]
