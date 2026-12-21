Class {
	#name : #BrSimpleTreeExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Tree'
}

{ #category : #private }
BrSimpleTreeExamples >> assertExpandedBranchMultiSelectionIn: aScripter [
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Set, Dictionary, and CharacterSet are selected';
				satisfies: [ :aTree | 
					aTree selectedItems
						= {Set.
								Dictionary.
								CharacterSet} ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'All three selected rows are highlighted';
				id: #scrollable;
				satisfies: [ :aScrollable | 
					(2 to: 4)
						allSatisfy: [ :anIndex | 
							| aRow |
							aRow := aScrollable children at: anIndex.
							aRow states isSelected
								and: [ aRow background paint color = aRow theme item selectedColor ] ] ] ]
]

{ #category : #private }
BrSimpleTreeExamples >> assertSelectedItem: anItem at: anIndex in: aScripter [
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The tree selects only ' , anItem name;
				satisfies: [ :aTree | aTree selectedItems = {anItem} ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'The selected row is highlighted';
				id: #scrollable;
				onChildAt: anIndex;
				satisfies: [ :aRow | 
					aRow states isSelected
						and: [ aRow background paint color = aRow theme item selectedColor ] ] ]
]

{ #category : #private }
BrSimpleTreeExamples >> assertSelectionClearedAt: anIndex in: aScripter [
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The moved row loses its selection highlight';
				id: #scrollable;
				onChildAt: anIndex;
				satisfies: [ :aRow | 
					aRow states isSelected not
						and: [ aRow background paint color ~= aRow theme item selectedColor ] ] ]
]

{ #category : #private }
BrSimpleTreeExamples >> scripterOnCollapsibleBranchIn: aTree [
	| aScripter |
	aTree
		items: {HashedCollection.
				CharacterSet.
				Heap.
				Bag}
		lazy: [ :aClass | 
			aClass == HashedCollection
				ifTrue: [ {Set.
						Dictionary} ]
				ifFalse: [ #() ] ].
	aScripter := BlScripter new element: aTree fitContent.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The tree starts collapsed with no selection';
				satisfies: [ :theTree | (theTree nodeAt: 1) isCollapsed and: [ theTree selectedItems isEmpty ] ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnExplicitlyClearedSelectionAfterReexpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionClearedAfterCollapsingBranch.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Deselect all while Set is hidden';
				block: [ :aTree | aTree deselectAll ] ];
		clickStep: [ :aStep | 
			aStep
				label: 'Re-expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'Set is visible and the selection is empty';
				satisfies: [ :aTree | 
					(aTree nodeAt: 1) isExpanded
						and: [ (aTree nodeAt: 2) value == Set and: [ aTree selectedIndices isEmpty ] ] ] ].
	self assertSelectionClearedAt: 2 in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnMultiSelectionAfterCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnMultiSelectionBeforeCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Collapse HashedCollection to hide Set and Dictionary';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'HashedCollection is collapsed and only root rows are visible';
				satisfies: [ :aTree | (aTree nodeAt: 1) isCollapsed and: [ aTree viewModel itemCount = 4 ] ] ].
	self
		assertSelectedItem: CharacterSet
		at: 2
		in: aScripter.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'CharacterSet has the only visible selection highlight';
				id: #scrollable;
				satisfies: [ :aScrollable | 
					(aScrollable children asArray
						select: [ :aRow | 
							aRow states isSelected
								or: [ aRow background paint color = aRow theme item selectedColor ] ])
						= {aScrollable children at: 2} ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnMultiSelectionAfterReexpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnMultiSelectionAfterCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Re-expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ].
	self assertExpandedBranchMultiSelectionIn: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnMultiSelectionBeforeCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			scripterOnCollapsibleBranchIn: self subclassesOfCollectionMultiSelect.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		clickStep: [ :aStep | 
			aStep
				label: 'Select Dictionary';
				id: #scrollable;
				onChildAt: 3 ];
		clickStep: [ :aStep | 
			aStep
				label: 'Add Set to the selection';
				id: #scrollable;
				onChildAt: 2;
				modifiers: BlKeyModifiers primary ];
		clickStep: [ :aStep | 
			aStep
				label: 'Add CharacterSet to the selection';
				id: #scrollable;
				onChildAt: 4;
				modifiers: BlKeyModifiers primary ].
	self assertExpandedBranchMultiSelectionIn: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnReplacementSelectionAfterReexpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionClearedAfterCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select CharacterSet while Set is hidden';
				id: #scrollable;
				onChildAt: 2 ].
	self
		assertSelectedItem: CharacterSet
		at: 2
		in: aScripter.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Re-expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'Set is visible again';
				satisfies: [ :aTree | (aTree nodeAt: 1) isExpanded and: [ (aTree nodeAt: 2) value == Set ] ] ].
	self
		assertSelectedItem: CharacterSet
		at: 4
		in: aScripter.
	self assertSelectionClearedAt: 2 in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionAfterCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionBeforeCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Collapse the branch above CharacterSet';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The branch collapses and CharacterSet moves';
				satisfies: [ :aTree | (aTree nodeAt: 1) isCollapsed and: [ (aTree nodeAt: 2) value == CharacterSet ] ] ].
	self
		assertSelectedItem: CharacterSet
		at: 2
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionAfterExpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionBeforeExpandingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Expand the branch above CharacterSet';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The branch expands and CharacterSet moves';
				satisfies: [ :aTree | (aTree nodeAt: 1) isExpanded and: [ (aTree nodeAt: 4) value == CharacterSet ] ] ].
	self
		assertSelectedItem: CharacterSet
		at: 4
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionAfterTogglingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionAfterCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select Heap';
				id: #scrollable;
				onChildAt: 3 ].
	self
		assertSelectedItem: Heap
		at: 3
		in: aScripter.
	self assertSelectionClearedAt: 2 in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionBeforeCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionChangedAfterExpandingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Reselect CharacterSet';
				id: #scrollable;
				onChildAt: 4 ].
	self
		assertSelectedItem: CharacterSet
		at: 4
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionBeforeExpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnTreeWithCollapsibleBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select CharacterSet';
				id: #scrollable;
				onChildAt: 2 ].
	self
		assertSelectedItem: CharacterSet
		at: 2
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionChangedAfterExpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionAfterExpandingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select Dictionary';
				id: #scrollable;
				onChildAt: 3 ].
	self
		assertSelectedItem: Dictionary
		at: 3
		in: aScripter.
	self assertSelectionClearedAt: 4 in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionClearedAfterCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSetSelectedBeforeCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Collapse HashedCollection and hide Set';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'The branch is collapsed and the selection is empty';
				satisfies: [ :aTree | (aTree nodeAt: 1) isCollapsed and: [ aTree selectedIndices isEmpty ] ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'All four visible rows have no selection highlight';
				id: #scrollable;
				satisfies: [ :aScrollable | 
					| theRows |
					theRows := aScrollable children asArray.
					theRows size = 4
						and: [ theRows
								allSatisfy: [ :aRow | 
									aRow states isSelected not
										and: [ aRow background paint color ~= aRow theme item selectedColor ] ] ] ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionRestoredAfterReexpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionClearedAfterCollapsingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Re-expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'The branch is expanded and Set is visible again';
				satisfies: [ :aTree | (aTree nodeAt: 1) isExpanded and: [ (aTree nodeAt: 2) value == Set ] ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'Set regains its selection highlight';
				id: #scrollable;
				onChildAt: 2;
				satisfies: [ :aRow | 
					aRow states isSelected
						and: [ aRow background paint color = aRow theme item selectedColor ] ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'The tree selects only Set again';
				satisfies: [ :aTree | aTree selectedItems = {Set} ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSelectionRestoredSilentlyAfterReexpandingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter aSelectionEventCount |
	aScripter := self scripterOnSelectionClearedAfterCollapsingBranch.
	aSelectionEventCount := (aScripter events
			select: [ :anEvent | anEvent isKindOf: BrSelectionChanged ]) size.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Re-expand HashedCollection';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ].
	self
		assertSelectedItem: Set
		at: 2
		in: aScripter.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Restoring Set emits no selection event';
				satisfies: [ :aTree | 
					(aScripter events select: [ :anEvent | anEvent isKindOf: BrSelectionChanged ])
						size = aSelectionEventCount ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSetSelectedBeforeCollapsingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSelectionAfterExpandingBranch.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select Set under HashedCollection';
				id: #scrollable;
				onChildAt: 2 ].
	self
		assertSelectedItem: Set
		at: 2
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnShiftSelectionAfterTogglingBranch [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			scripterOnCollapsibleBranchIn: self subclassesOfCollectionMultiSelect.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Select CharacterSet as the range anchor';
				id: #scrollable;
				onChildAt: 2 ];
		clickStep: [ :aStep | 
			aStep
				label: 'Expand the branch above CharacterSet';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		clickStep: [ :aStep | 
			aStep
				label: 'Shift-click Heap after expansion';
				id: #scrollable;
				onChildAt: 5;
				modifiers: BlKeyModifiers shift ];
		assertStep: [ :aStep | 
			aStep
				label: 'The range starts at CharacterSet after expansion';
				satisfies: [ :aTree | 
					aTree selectedItems
						= {CharacterSet.
								Heap} ] ];
		clickStep: [ :aStep | 
			aStep
				label: 'Collapse the branch above CharacterSet';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		clickStep: [ :aStep | 
			aStep
				label: 'Shift-click Bag after collapse';
				id: #scrollable;
				onChildAt: 4;
				modifiers: BlKeyModifiers shift ];
		assertStep: [ :aStep | 
			aStep
				label: 'The range starts at CharacterSet after collapse';
				satisfies: [ :aTree | 
					aTree selectedItems
						= {CharacterSet.
								Heap.
								Bag} ] ];
		clickStep: [ :aStep | 
			aStep
				label: 'Expand the branch to reveal Set';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		clickStep: [ :aStep | 
			aStep
				label: 'Select Set as the range anchor';
				id: #scrollable;
				onChildAt: 2 ];
		assertStep: [ :aStep | 
			aStep
				label: 'Set is selected before its branch collapses';
				satisfies: [ :aTree | aTree selectedItems = {Set} ] ];
		clickStep: [ :aStep | 
			aStep
				label: 'Collapse the branch that contains Set';
				id: #scrollable;
				onChildAt: 1;
				id: #toggle ];
		assertStep: [ :aStep | 
			aStep
				label: 'The hidden selection is cleared';
				satisfies: [ :aTree | aTree selectedIndices isEmpty ] ];
		clickStep: [ :aStep | 
			aStep
				label: 'Shift-click Heap after the anchor is hidden';
				id: #scrollable;
				onChildAt: 3;
				modifiers: BlKeyModifiers shift ].
	self
		assertSelectedItem: Heap
		at: 3
		in: aScripter.
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSubclassesOfCollectionMultiSelect [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := BlScripter new
			element: self subclassesOfCollectionMultiSelect fitContent.

	aScripter
		checkStep: [ :s | 
			s
				label: 'Check that nothing is selected';
				satisfies: [ :anElement | anElement selectedIndices isEmpty ] ].

	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSubclassesOfCollectionMultiSelectExpanded [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSubclassesOfCollectionMultiSelect.

	aScripter
		clickStep: [ :s | 
			s
				label: 'Expand tree';
				onChildAt: 1;
				onChildAt: 1;
				id: #toggle ].

	aScripter
		checkStep: [ :s | 
			s
				label: 'Check that expansion works';
				satisfies: [ :anElement | anElement viewModel root isExpanded ] ].

	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSubclassesOfCollectionMultiSelectSelected [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSubclassesOfCollectionMultiSelectExpanded.

	aScripter
		clickStep: [ :s | 
			s
				label: 'Select items in tree';
				id: #scrollable;
				onChildAt: 2 ].


	aScripter
		clickStep: [ :s | 
			s
				label: 'Select items in tree';
				id: #scrollable;
				onChildAt: 5;
				modifiers: BlKeyModifiers shift ].

	aScripter
		checkStep: [ :s | 
			s
				label: 'Check that selection works';
				satisfies: [ :anElement | anElement selectedIndices size = 4 ] ].

	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnSubclassesOfCollectionMultiSelectSelectedDiscontinuous [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterOnSubclassesOfCollectionMultiSelectSelected.


	aScripter
		clickStep: [ :s | 
			s
				label: 'Select items in tree';
				id: #scrollable;
				onChildAt: 7;
				modifiers: BlKeyModifiers primary ].

	aScripter
		checkStep: [ :s | 
			s
				label: 'Check that selection works';
				satisfies: [ :anElement | anElement selectedIndices size = 5 ] ].

	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterOnTreeWithCollapsibleBranch [
	<gtExample>
	<return: #BlScripter>
	^ self
		scripterOnCollapsibleBranchIn: (self subclassesOfCollection
				rowStencil: BrGlamorousSimpleTreeSelectableRowElementStencilBuilder new)
]

{ #category : #examples }
BrSimpleTreeExamples >> scripterRevealsKnownNodeInCollapsedBranch [
	<gtExample>
	<return: #BlScripter>
	| aTree aBranch aTarget aScripter |
	aTree := BrSimpleTree new
			nodeStencil: [ BrLabel new aptitude: BrGlamorousLabelAptitude ];
			nodeDataBinder: [ :aLabel :anItem | aLabel text: anItem asString ];
			items: #(branch sibling)
				lazy: [ :anItem | 
					anItem == #branch
						ifTrue: [ 1 to: 25 ]
						ifFalse: [ anItem = 23 ifTrue: [ #(detail) ] ifFalse: [ #() ] ] ].
	aBranch := aTree nodeAt: 1.
	aBranch expand.
	aTarget := aTree nodeAt: 24.
	aBranch collapse.

	aScripter := BlScripter new.
	aScripter extent: 250 @ 120.
	aScripter element: aTree.
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'The known node is hidden by its collapsed parent';
				satisfies: [ :theTree | aBranch isCollapsed and: [ theTree selectedNodes isEmpty ] ] ];
		doStep: [ :aStep | 
			aStep
				label: 'Select and reveal the known node';
				block: [ :theTree | theTree selectAndRevealNode: aTarget ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'The branch and target expand and the same node is selected';
				satisfies: [ :theTree | 
					(aBranch isExpanded and: [ aTarget isExpanded ])
						and: [ theTree selectedNodes = {aTarget} ] ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'The selected row is fully visible';
				id: #scrollable;
				satisfies: [ :aViewport | 
					(aViewport layout childAtPosition: aTarget indexInTree)
						ifNil: [ false ]
						ifNotNil: [ :aRow | aRow isVisibleFullyInParent: aViewport ] ] ].
	^ aScripter
]

{ #category : #examples }
BrSimpleTreeExamples >> subclassesOfCollection [
	<gtExample>
	<return: #BrSimpleTree>
	| aTree |
	aTree := BrSimpleTree new
			nodeStencil: [ BrLabel new aptitude: BrGlamorousLabelAptitude ];
			nodeDataBinder: [ :aNodeElement :aClass | aNodeElement text: aClass name ];
			items: {Collection} lazy: [ :eachClass | eachClass subclasses ].
	^ aTree
]

{ #category : #examples }
BrSimpleTreeExamples >> subclassesOfCollectionMultiSelect [
	<gtExample>
	<return: #BrSimpleTree>
	^ self subclassesOfCollection
		rowStencil: BrGlamorousSimpleTreeSelectableRowElementStencilBuilder new;
		aptitude: BrMultiTreeAptitude
]

{ #category : #examples }
BrSimpleTreeExamples >> subclassesOfCollection_InefficientUse [
	<gtExample>
	<return: #BrSimpleTree>
	| aTree |
	aTree := BrSimpleTree new
			stencil: [ :eachClass :eachIndex | 
				BrLabel new
					aptitude: BrGlamorousLabelAptitude;
					text: eachClass name;
					fitContent ];
			items: {Collection} lazy: [ :eachClass | eachClass subclasses ].
	^ aTree
]

{ #category : #examples }
BrSimpleTreeExamples >> subclassesOfCollection_immediate [
	<gtExample>
	<return: #BrSimpleTree>
	| aTree |
	aTree := BrSimpleTree new.
	aTree
		nodeStencil: [ BrHorizontalPane new
				vFitContent;
				hMatchParent;
				alignCenterLeft;
				cellSpacing: 5;
				addChild: (BrLabel new aptitude: BrGlamorousLabelAptitude) as: #label;
				addChild: (BrButton new
							beTiny;
							aptitude: BrGlamorousButtonWithLabelAptitude new;
							label: 'Add child')
					as: #add;
				addChild: (BrButton new
							beTiny;
							aptitude: BrGlamorousButtonWithLabelAptitude new;
							label: 'Delete')
					as: #delete ];
		nodeDataBinder: [ :aNodeElement :aClass :aTreeNode | 
			(aNodeElement childNamed: #label) text: aClass printString.
			(aNodeElement childNamed: #delete) action: [ aTreeNode removeFromParent ].
			(aNodeElement childNamed: #add)
				action: [ aTreeNode insert: Smalltalk allClasses atRandom atChildIndex: 1.
					aTreeNode expand ] ];
		items: {Collection} immediate: [ :eachClass | eachClass subclasses ].

	^ aTree
]

{ #category : #examples }
BrSimpleTreeExamples >> subropesTree [
	<gtExample>
	<return: #BrSimpleTree>
	| aRope aTree |
	aRope := BlConcatenationRopeExamples new small_from_1_to_2.

	aTree := BrSimpleTree new
			nodeStencil: [ BrLabel new aptitude: BrGlamorousLabelAptitude ];
			nodeDataBinder: [ :aNodeElement :eachaRope | aNodeElement text: eachaRope ].

	aTree items: {aRope} lazy: [ :eachRope | eachRope children ].
	^ aTree
]
