Class {
	#name : #BrSelectionRevealExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-List'
}

{ #category : #private }
BrSelectionRevealExamples >> assertAnimatedClippedSelectionIn: aScripter [
	| aViewport aRow someOffsets anInitialOffset aFinalOffset |
	aScripter element selectOne: 2.
	aViewport := self viewportIn: aScripter.
	aRow := aViewport layout childAtPosition: 3.
	self assert: aRow isNotNil.
	self assert: (self isRow: aRow fullyVisibleIn: aViewport) not.
	someOffsets := self
			sampleRevealOf: 3
			with: BlKeyCombination arrowDown
			in: aScripter
			frameLengths: (Array new: 12 withAll: 16 milliSeconds).
	anInitialOffset := someOffsets first.
	aFinalOffset := someOffsets last.
	self
		assert: (someOffsets asSet
				count: [ :each | each > anInitialOffset and: [ each < aFinalOffset ] ]) >= 2.
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> assertMinimumRevealIn: aList [
	| aScripter aViewport aVisiblePosition |
	aList
		stencil: [ :anItem | 
			BrLabel new
				aptitude: BrGlamorousLabelAptitude;
				text: anItem asString;
				hExact: 36;
				vExact: 30 ];
		items: (1 to: 14).
	aScripter := self scripterOn: aList extent: 100 @ 75.
	aViewport := self viewportIn: aScripter.
	aList selectOne: 4.
	self
		assert: (self isRow: (aViewport scrolledElement childAt: 5) fullyVisibleIn: aViewport)
				not.
	aScripter
		shortcutStep: [ :aStep | aStep combination: BlKeyCombination arrowDown ].
	self assert: aList selectedIndices equals: #(5).
	self
		assert: (self isRow: (aViewport scrolledElement childAt: 5) fullyVisibleIn: aViewport).
	self assert: (aViewport scrollPosition y + 15) abs <= 0.5.

	aVisiblePosition := aViewport scrollPosition.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Reveal an already visible item';
				block: [ aList revealIndex: 3 smooth: true ] ].
	self assert: aViewport scrollPosition equals: aVisiblePosition.

	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Reveal a clipped item without selecting it';
				block: [ aList revealIndex: 7 smooth: false ] ].
	self
		assert: (self isRow: (aViewport scrolledElement childAt: 7) fullyVisibleIn: aViewport).
	self assert: (aViewport scrollPosition y + 45) abs <= 0.5.
	self assert: aList selectedIndices equals: #(5).
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> expandedTreeScripter [
	| aTree |
	aTree := BrSimpleTree new
			nodeStencil: [ BrLabel new
					aptitude: BrGlamorousLabelAptitude;
					vExact: 30 ];
			nodeDataBinder: [ :aLabel :anItem | aLabel text: anItem asString ];
			rowStencil: BrGlamorousSimpleTreeSelectableRowElementStencilBuilder new;
			items: {#branch} , (21 to: 40) asArray
				lazy: [ :anItem | anItem = #branch ifTrue: [ 1 to: 20 ] ifFalse: [ #() ] ].
	(aTree nodeAt: 1) expand.
	^ self scripterOn: aTree extent: 160 @ 90
]

{ #category : #examples }
BrSelectionRevealExamples >> flowListRevealsWithMinimumScroll [
	<gtExample>
	<return: #BlScripter>
	^ self assertMinimumRevealIn: BrFlowList new
]

{ #category : #examples }
BrSelectionRevealExamples >> gridListRevealsWithMinimumScroll [
	<gtExample>
	<return: #BlScripter>
	^ self assertMinimumRevealIn: BrGridList new
]

{ #category : #private }
BrSelectionRevealExamples >> holdArrow: aKey visiting: someIndices in: aScripter clock: aClock [
	| aSpace aTree aViewport |
	aSpace := aScripter space.
	aTree := aScripter element.
	aViewport := self viewportIn: aScripter.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: ('Hold {1} and check each selected row' format: {aKey name});
				block: [ self
						withFrameClock: aClock
						in: aScripter
						do: [ :aFrameClock | 
							| aRepeatCount |
							aRepeatCount := self repeatedShortcutCountIn: aScripter.
							[ aSpace dispatchEvent: (BlKeyDownEvent new key: aKey).
							aScripter pulse.
							aFrameClock wait: BlKeyboardProcessor shortcutRepeatDelay.
							someIndices
								do: [ :anIndex | 
									| aRow |
									aScripter pulse.
									self assert: aTree selectedIndices equals: {anIndex}.
									aRow := aViewport layout childAtPosition: anIndex.
									self assert: (self isRow: aRow fullyVisibleIn: aViewport).
									self assert: aRow states isSelected.
									aFrameClock wait: BlKeyboardProcessor shortcutRepeatInterval ].
							self
								assert: (self repeatedShortcutCountIn: aScripter) - aRepeatCount
								equals: someIndices size ]
								ensure: [ aSpace dispatchEvent: (BlKeyUpEvent new key: aKey) ] ] ] ]
]

{ #category : #examples }
BrSelectionRevealExamples >> horizontalListAnimatesClippedSelection [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertAnimatedClippedSelectionIn: (self scripterOn: (self numberedList: BrSimpleList horizontal) extent: 100 @ 80)
]

{ #category : #private }
BrSelectionRevealExamples >> isRow: aRow fullyVisibleIn: aViewport [
	aRow ifNil: [ ^ false ].
	^ aRow isVisibleInSpace
		and: [ (aViewport bounds inSpace bounds asRectangle expandBy: 0.5)
				containsRect: aRow bounds inSpace bounds asRectangle ]
]

{ #category : #examples }
BrSelectionRevealExamples >> listRevealsSelectionRequestedBeforeFirstLayout [
	<gtExample>
	<return: #BlScripter>
	| aList aViewport aScripter aRow |
	aList := self numberedList: BrSimpleList vertical.
	aList
		items: (1 to: 60);
		selectOne: 40.
	aViewport := aList childNamed: #scrollable.
	self assert: aList isAttachedToSceneGraph not.
	self assert: aViewport isFirstLayoutComplete not.
	aList revealIndex: 40 smooth: true.

	aScripter := self scripterOn: aList extent: 160 @ 75.
	aRow := aViewport layout childAtPosition: 40.
	self assert: aList selectedIndices equals: #(40).
	self assert: (self isRow: aRow fullyVisibleIn: aViewport).
	self assert: aRow states isSelected.
	self assert: aRow text asString equals: '40'.
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> numberedList: aList [
	^ aList
		itemStencil: [ BrLabel new
				aptitude: BrGlamorousLabelAptitude + BrGlamorousListItemAptitude;
				hExact: 40;
				vExact: 30 ];
		itemDataBinder: [ :aLabel :anItem | aLabel text: anItem asString ];
		items: (1 to: 18)
]

{ #category : #private }
BrSelectionRevealExamples >> offsetOf: aViewport [
	^ aViewport canScrollHorizontally
		ifTrue: [ aViewport computeHorizontalScrollOffset ]
		ifFalse: [ aViewport computeVerticalScrollOffset ]
]

{ #category : #private }
BrSelectionRevealExamples >> repeatedShortcutCountIn: aScripter [
	^ (aScripter events
		select: [ :anEvent | anEvent class = BlShortcutEvent and: [ anEvent isRepeated ] ])
		size
]

{ #category : #private }
BrSelectionRevealExamples >> sampleRevealOf: anIndex with: aCombination in: aScripter frameLengths: someFrameLengths [
	| aWidget aViewport someOffsets hasBeenVisible recordFrame |
	aWidget := aScripter element.
	aViewport := self viewportIn: aScripter.
	someOffsets := OrderedCollection with: (self offsetOf: aViewport).
	hasBeenVisible := false.
	recordFrame := [ | aRow isVisible |
		self assert: aWidget selectedIndices equals: {anIndex}.
		aRow := aViewport layout childAtPosition: anIndex.
		isVisible := self isRow: aRow fullyVisibleIn: aViewport.
		aRow ifNotNil: [ self assert: aRow states isSelected ].
		hasBeenVisible ifTrue: [ self assert: isVisible ].
		hasBeenVisible := isVisible.
		someOffsets add: (self offsetOf: aViewport) ].
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Sample the animation after moving selection';
				block: [ self
						withFrameClock: BlTime simulated
						in: aScripter
						do: [ :aClock | 
							BlSpace simulateShortcut: aCombination on: aWidget.
							aScripter pulse.
							recordFrame value.
							someFrameLengths
								do: [ :aLength | 
									aClock wait: aLength.
									aScripter pulse.
									recordFrame value ].
							self assert: hasBeenVisible.
							self assert: aViewport scrollState equals: #idle ] ] ].
	^ someOffsets
]

{ #category : #private }
BrSelectionRevealExamples >> scripterOn: aWidget extent: anExtent [
	| aScripter |
	aScripter := BlScripter new.
	aScripter extent: anExtent.
	aWidget requestFocus.
	aScripter element: aWidget.
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> treeCancelsRevealWhenSelectedBranchCollapses [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTree aViewport aBranch |
	aScripter := self expandedTreeScripter.
	aTree := aScripter element.
	aViewport := self viewportIn: aScripter.
	aBranch := aTree nodeAt: 1.
	aTree selectOne: 7.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Collapse the branch during keyboard reveal';
				block: [ self
						withFrameClock: BlTime simulated
						in: aScripter
						do: [ :aClock | 
							BlSpace simulateShortcut: BlKeyCombination arrowDown on: aTree.
							aScripter pulse.
							self assert: aTree selectedItems equals: #(7).
							self assert: aViewport smoothScroller isNotNil.
							aBranch collapse.
							aClock wait: 80 milliSeconds.
							aScripter pulse.
							self assert: aTree selectedIndices isEmpty.
							self assert: aViewport smoothScroller isNil.
							self assert: aViewport computeVerticalScrollOffset equals: 0.
							aBranch expand.
							aScripter pulse.
							self assert: aTree selectedItems equals: #(7).
							self assert: aViewport computeVerticalScrollOffset equals: 0 ] ] ].
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> treeKeepsSelectionVisibleWhileArrowsRepeat [
	<gtExample>
	<return: #BlScripter>
	| aScripter aClock |
	aScripter := self expandedTreeScripter.
	aScripter element selectOne: 1.
	aClock := BlTime simulated.
	self
		holdArrow: BlKeyboardKey arrowDown
		visiting: (3 to: 12)
		in: aScripter
		clock: aClock.
	self
		holdArrow: BlKeyboardKey arrowUp
		visiting: (10 to: 1 by: -1)
		in: aScripter
		clock: aClock.
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> treeRevealsUnrealizedSelectionsAfterDelayedFrames [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTree aViewport someFrameLengths someOffsets |
	aScripter := self expandedTreeScripter.
	aTree := aScripter element.
	aViewport := self viewportIn: aScripter.
	aTree selectOne: 7.
	self assert: (aViewport layout childAtPosition: 8) isNil.
	someFrameLengths := {80 milliSeconds}
			, (Array new: 32 withAll: 16 milliSeconds).
	someOffsets := self
			sampleRevealOf: 8
			with: BlKeyCombination arrowDown
			in: aScripter
			frameLengths: someFrameLengths.
	self assert: someOffsets last > someOffsets first.
	someOffsets allButFirst
		with: someOffsets allButLast
		do: [ :each :previous | self assert: each >= previous ].

	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Scroll past the selection';
				block: [ aTree scrollToIndex: 14 ] ].
	self assert: (aViewport layout childAtPosition: 7) isNil.
	someOffsets := self
			sampleRevealOf: 7
			with: BlKeyCombination arrowUp
			in: aScripter
			frameLengths: someFrameLengths.
	self assert: someOffsets last < someOffsets first.
	someOffsets allButFirst
		with: someOffsets allButLast
		do: [ :each :previous | self assert: each <= previous ].
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> verticalListAnimatesClippedSelection [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertAnimatedClippedSelectionIn: (self scripterOn: (self numberedList: BrSimpleList vertical) extent: 160 @ 75)
]

{ #category : #private }
BrSelectionRevealExamples >> viewportIn: aScripter [
	^ aScripter element childNamed: #scrollable
]

{ #category : #private }
BrSelectionRevealExamples >> withFrameClock: aClock in: aScripter do: aBlock [
	| aSpace aViewport aPreviousClock |
	aSpace := aScripter space.
	aViewport := self viewportIn: aScripter.
	aPreviousClock := aSpace time.
	aSpace time: aClock.
	aViewport scrollFlinger scroller time: aClock.
	[ aBlock value: aClock ]
		ensure: [ aSpace time: aPreviousClock.
			aViewport scrollFlinger scroller time: aPreviousClock ]
]
