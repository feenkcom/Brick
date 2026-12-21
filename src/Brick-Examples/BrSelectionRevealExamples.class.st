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
BrSelectionRevealExamples >> assertConcreteAlignmentsIn: aScripter [
	| aViewport |
	aViewport := self viewportIn: aScripter.
	self
		checkAlignmentsOf: 9
		in: aScripter
		expectedStarts: #(0 22.5 45)
		verifying: [ :anExpectedStart | 
			self
				assertLeadingEdgeOf: (aViewport scrolledElement childAt: 9)
				in: aViewport
				using: [ :aRectangle | aRectangle top ]
				equals: anExpectedStart ].
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> assertLeadingEdgeOf: aRow in: aViewport using: aCoordinateBlock equals: anExpectedStart [
	| aRowStart aViewportStart |
	self assert: (self isRow: aRow fullyVisibleIn: aViewport).
	aRowStart := aCoordinateBlock value: aRow bounds inSpace bounds asRectangle.
	aViewportStart := aCoordinateBlock
			value: aViewport bounds inSpace bounds asRectangle.
	self assert: (aRowStart - aViewportStart - anExpectedStart) abs <= 0.5
]

{ #category : #private }
BrSelectionRevealExamples >> assertMinimumRevealIn: aList [
	| aScripter aViewport aVisiblePosition |
	aList
		stencil: [ :anItem | 
			BrLabel new
				aptitude: BrGlamorousLabelAptitude + BrGlamorousListItemAptitude;
				text: anItem asString;
				hExact: 36;
				vExact: 30 ];
		items: (1 to: 14).
	aScripter := self scripterOn: aList extent: 100 @ 75.
	aViewport := self viewportIn: aScripter.
	aList
		when: BrSelectionChanged
		do: [ :anEvent | 
			| theIndices |
			theIndices := anEvent indices.
			aViewport scrolledElement children
				withIndexDo: [ :aRow :anIndex | 
					(theIndices includes: anIndex)
						ifTrue: [ aRow states addState: BlElementState selected ]
						ifFalse: [ aRow states removeState: BlElementState selected ] ] ].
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
BrSelectionRevealExamples >> assertOrdinaryScrollPendingIn: aLayout [
	self assert: aLayout hasPendingScrollPosition.
	self assert: aLayout hasPendingScrollPositionOffset not.
	self assert: aLayout pendingSnapStrategy isNone
]

{ #category : #private }
BrSelectionRevealExamples >> assertReplacementStartsAtTopIn: aScripter [
	| aViewport aLayout |
	aViewport := self viewportIn: aScripter.
	aLayout := aViewport layout.
	aScripter wait
		forCondition: [ (aLayout childAtPosition: 1)
					ifNil: [ false ]
					ifNotNil: [ :aRow | aRow text asString = '101' ] ]
			pulseDuring: 2 seconds;
		play.
	self
		assertLeadingEdgeOf: (aLayout childAtPosition: 1)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 0.
	self assert: aLayout hasPendingScrollPosition not.
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> assertVirtualListAlignmentsIn: aScripter leadingEdge: aCoordinateBlock expectedStarts: somePositions [
	| aViewport aList verifyStart |
	aViewport := self viewportIn: aScripter.
	aList := aScripter element.
	aList selectOne: 1.
	verifyStart := [ :anExpectedStart | 
		self
			assertLeadingEdgeOf: (aViewport layout childAtPosition: 8)
			in: aViewport
			using: aCoordinateBlock
			equals: anExpectedStart ].
	self assert: (aViewport layout childAtPosition: 8) isNil.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Position the item using the original offset API';
				block: [ aList scrollToIndex: 8 offset: 13 ] ].
	verifyStart value: somePositions fourth.
	self assert: aList selectedIndices equals: #(1).

	self
		checkAlignmentsOf: 8
		in: aScripter
		expectedStarts: somePositions
		verifying: verifyStart.
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> checkAlignmentsOf: anIndex in: aScripter expectedStarts: somePositions verifying: aBlock [
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Select the item to align';
				block: [ aScripter element selectOne: anIndex ] ].
	self
		scrollItem: anIndex
		snap: BlInfiniteSnapStrategy start
		smooth: false
		in: aScripter.
	aBlock value: somePositions first.
	self
		scrollItem: anIndex
		snap: BlInfiniteSnapStrategy end
		smooth: false
		in: aScripter.
	aBlock value: somePositions third.
	self
		scrollItem: anIndex
		snap: BlInfiniteSnapStrategy center
		smooth: true
		in: aScripter.
	aBlock value: somePositions second.
	self assert: aScripter element selectedIndices equals: {anIndex}.
	self
		assert: (self itemElementAt: anIndex in: (self viewportIn: aScripter)) states isSelected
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
BrSelectionRevealExamples >> flowListAlignsItemsInItsViewport [
	<gtExample>
	<return: #BlScripter>
	^ self assertConcreteAlignmentsIn: self flowListRevealsWithMinimumScroll
]

{ #category : #examples }
BrSelectionRevealExamples >> flowListRevealsWithMinimumScroll [
	<gtExample>
	<return: #BlScripter>
	^ self assertMinimumRevealIn: BrFlowList new
]

{ #category : #examples }
BrSelectionRevealExamples >> gridListAlignsItemsInItsViewport [
	<gtExample>
	<return: #BlScripter>
	^ self assertConcreteAlignmentsIn: self gridListRevealsWithMinimumScroll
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
BrSelectionRevealExamples >> horizontalListAlignsItemsInItsPaddedViewport [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			scripterOn: (self numberedList: BrSimpleList horizontal)
			extent: 120 @ 70.
	(self viewportIn: aScripter)
		padding: (BlInsets
				top: 0
				left: 12
				bottom: 0
				right: 18).
	aScripter pulseUntilReady.
	^ self
		assertVirtualListAlignmentsIn: aScripter
		leadingEdge: [ :aRectangle | aRectangle left ]
		expectedStarts: #(12 37 62 25)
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

{ #category : #private }
BrSelectionRevealExamples >> itemElementAt: anIndex in: aViewport [
	(aViewport isKindOf: BlInfiniteElement)
		ifTrue: [ ^ aViewport layout childAtPosition: anIndex ].
	^ aViewport scrolledElement childAt: anIndex
]

{ #category : #examples }
BrSelectionRevealExamples >> listCancelsExplicitAnyWhenReusedStreamChanges [
	<gtExample>
	<return: #BlScripter>
	| aScripter aList aViewport aLayout aGate aProvider |
	aScripter := self scrolledStreamingList.
	aList := aScripter element.
	aViewport := self viewportIn: aScripter.
	aLayout := aViewport layout.
	aGate := Announcer new.
	aProvider := aList itemsProvider.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Replace the rows while an explicit Any request is pending';
				block: [ [ aList stream: (self replacementStreamOpeningOn: aGate).
					self assert: aList itemsProvider == aProvider.
					self assert: (aProvider itemAt: 1) equals: 1.
					aList
						scrollToIndex: 1
						snap: BlInfiniteSnapStrategy any
						smooth: false.
					self assert: aLayout hasPendingScrollPosition.
					self assert: aLayout pendingSnapStrategy == BlInfiniteSnapStrategy any ]
						ensure: [ aGate announce: Announcement new ].
					aProvider bufferLoadingPromise wait.
					self assert: (aProvider itemAt: 1) equals: 101 ] ].
	aScripter wait
		forCondition: [ (aLayout childAtPosition: 8)
					ifNil: [ false ]
					ifNotNil: [ :aRow | aRow text asString = '108' ] ]
			pulseDuring: 2 seconds;
		play.
	self assert: aLayout pendingSnapStrategy isNone.
	self assert: aLayout hasPendingScrollPosition not.
	self
		assertLeadingEdgeOf: (aLayout childAtPosition: 8)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 0.
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> listClearsPendingSnapStrategy [
	<gtExample>
	<return: #BlScripter>
	| aList aViewport aLayout aNoSnap aCenter aScripter |
	aList := self numberedList: BrSimpleList vertical.
	aViewport := aList childNamed: #scrollable.
	aLayout := aViewport layout.
	aNoSnap := BlInfiniteSnapStrategy none.
	aCenter := BlInfiniteSnapStrategy center.

	self assert: aNoSnap isNone.
	self assert: (aNoSnap deltaFor: 10 @ 130 in: 20 @ 120) equals: 0.
	self assert: aLayout pendingSnapStrategy == aNoSnap.
	self assert: aLayout hasPendingScrollPosition not.
	aList
		scrollToIndex: 8
		snap: aCenter
		smooth: false.
	self assert: aLayout pendingSnapStrategy == aCenter.
	self assert: aLayout hasPendingScrollPosition.
	self assert: aLayout hasPendingScrollPositionOffset not.

	aScripter := self scripterOn: aList extent: 160 @ 90.
	self assert: aLayout pendingSnapStrategy == aNoSnap.
	self assert: aLayout hasPendingScrollPosition not.
	self
		assertLeadingEdgeOf: (aLayout childAtPosition: 8)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 30.

	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Cancel a queued alignment and preserve the original offset request';
				block: [ aList
						scrollToIndex: 12
						snap: BlInfiniteSnapStrategy end
						smooth: false.
					self assert: aLayout pendingSnapStrategy == BlInfiniteSnapStrategy end.
					aViewport cancelPositionReveal.
					self assert: aLayout pendingSnapStrategy == aNoSnap.
					self assert: aLayout hasPendingScrollPosition not.

					aList scrollToIndex: 4 offset: 12.
					self assert: aLayout pendingSnapStrategy == aNoSnap.
					aViewport cancelPositionReveal.
					self assert: aLayout hasPendingScrollPositionOffset ] ].

	self assert: aLayout pendingSnapStrategy == aNoSnap.
	self assert: aLayout hasPendingScrollPosition not.
	self
		assertLeadingEdgeOf: (aLayout childAtPosition: 4)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 12.
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> listQueuesScrollWhileReplacementStreamIsEmpty [
	<gtExample>
	<return: #BlScripter>
	| aScripter aList aLayout aGate aProvider |
	aScripter := self scrolledStreamingList.
	aList := aScripter element.
	aLayout := (self viewportIn: aScripter) layout.
	aGate := Announcer new.
	aProvider := BrStreamItemsProvider
			forStream: (self replacementStreamOpeningOn: aGate).
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Queue a return to the first result while the new provider is empty';
				block: [ [ aList itemsProvider: aProvider.
					self assert: aProvider itemCount equals: 0.
					aList scrollToIndex: 1.
					self assertOrdinaryScrollPendingIn: aLayout.
					aScripter pulse ] ensure: [ aGate announce: Announcement new ] ] ].
	^ self assertReplacementStartsAtTopIn: aScripter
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

{ #category : #examples }
BrSelectionRevealExamples >> listScrollsToFirstItemOfReusedStream [
	<gtExample>
	<return: #BlScripter>
	| aScripter aList aLayout aGate aProvider |
	aScripter := self scrolledStreamingList.
	aList := aScripter element.
	aLayout := (self viewportIn: aScripter) layout.
	aGate := Announcer new.
	aProvider := aList itemsProvider.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Queue a return to the first result while the provider retains its old rows';
				block: [ [ aList stream: (self replacementStreamOpeningOn: aGate).
					self assert: aList itemsProvider == aProvider.
					self assert: (aProvider itemAt: 1) equals: 1.
					aList scrollToIndex: 1.
					self assertOrdinaryScrollPendingIn: aLayout ]
						ensure: [ aGate announce: Announcement new ].
					aProvider bufferLoadingPromise wait.
					self assert: (aProvider itemAt: 1) equals: 101.
					self assertOrdinaryScrollPendingIn: aLayout ] ].
	^ self assertReplacementStartsAtTopIn: aScripter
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

{ #category : #examples }
BrSelectionRevealExamples >> plainSmoothScrollRevealsOnlyAsFarAsNeeded [
	<gtExample>
	<return: #BlScripter>
	| aScripter aList aViewport anInitialOffset |
	aList := self numberedList: BrSimpleList vertical.
	aScripter := self scripterOn: aList extent: 160 @ 75.
	aViewport := self viewportIn: aScripter.
	aList selectOne: 2.
	anInitialOffset := aViewport computeVerticalScrollOffset.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Request smooth scrolling to an already visible item';
				block: [ aList
						dispatchEvent: (BrScrollToItemWish new
								index: 2;
								smooth: true) ] ].
	self assert: aViewport computeVerticalScrollOffset equals: anInitialOffset.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Request smooth scrolling to a clipped item';
				block: [ self
						withFrameClock: BlTime simulated
						in: aScripter
						do: [ :aClock | 
							aList
								dispatchEvent: (BrScrollToItemWish new
										index: 3;
										smooth: true).
							aScripter pulse.
							self assert: aViewport scrollState equals: #settling.
							aClock wait: 1 second.
							aScripter pulse ] ] ].
	self
		assertLeadingEdgeOf: (aViewport layout childAtPosition: 3)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 45.
	self assert: aList selectedIndices equals: #(2).
	^ aScripter
]

{ #category : #private }
BrSelectionRevealExamples >> repeatedShortcutCountIn: aScripter [
	^ (aScripter events
		select: [ :anEvent | anEvent class = BlShortcutEvent and: [ anEvent isRepeated ] ])
		size
]

{ #category : #private }
BrSelectionRevealExamples >> replacementStreamOpeningOn: anAnnouncer [
	^ ((AsyncAnnouncementStream forAnnouncer: anAnnouncer on: Announcement) take: 1)
		flatCollect: [ :anAnnouncement | (101 to: 118) asAsyncStream ]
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

{ #category : #private }
BrSelectionRevealExamples >> scrollItem: anIndex snap: aState smooth: shouldAnimate in: aScripter [
	| aWidget |
	aWidget := aScripter element.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Scroll the item to its requested alignment';
				block: [ shouldAnimate
						ifFalse: [ aWidget
								scrollToIndex: anIndex
								snap: aState
								smooth: false ]
						ifTrue: [ self
								withFrameClock: BlTime simulated
								in: aScripter
								do: [ :aClock | 
									aWidget
										scrollToIndex: anIndex
										snap: aState
										smooth: true.
									aScripter pulse.
									self assert: (self viewportIn: aScripter) scrollState equals: #settling.
									aClock wait: 40 milliSeconds.
									aScripter pulse.
									self
										assert: (self itemElementAt: anIndex in: (self viewportIn: aScripter)) states isSelected.
									aClock wait: 1 second.
									aScripter pulse ] ] ] ]
]

{ #category : #examples }
BrSelectionRevealExamples >> scrollToItemWishesUseDefaultAndExplicitStrategies [
	<gtExample>
	<return: #BrAlignedScrollToItemWish>
	| aPlainWish aSnapWish aCenter wasNilRejected |
	aPlainWish := BrScrollToItemWish new index: 12.
	self assert: aPlainWish class superclass equals: BrIndexedScrollWish.
	self assert: aPlainWish index equals: 12.
	self assert: aPlainWish snapStrategy == BlInfiniteSnapStrategy any.
	self assert: (aPlainWish respondsTo: #snapStrategy:) not.
	self assert: aPlainWish hasOffset not.
	aPlainWish offset: 17.
	self assert: aPlainWish hasOffset.
	self assert: aPlainWish offset equals: 17.
	self assert: aPlainWish snapStrategy == BlInfiniteSnapStrategy any.

	aSnapWish := BrAlignedScrollToItemWish new
			index: 24;
			snapStrategy: BlInfiniteSnapStrategy any.
	self assert: aSnapWish class superclass equals: BrIndexedScrollWish.
	self assert: aSnapWish index equals: 24.
	self assert: aSnapWish hasOffset not.
	self assert: aSnapWish snapStrategy == BlInfiniteSnapStrategy any.
	aCenter := BlInfiniteSnapStrategy center.
	aSnapWish
		offset: 19;
		snapStrategy: aCenter.
	self assert: aSnapWish snapStrategy == aCenter.
	wasNilRejected := [ aSnapWish snapStrategy: nil.
		false ] on: Error do: [ :anError | true ].
	self assert: wasNilRejected.
	self assert: aSnapWish snapStrategy == aCenter.
	aSnapWish snapStrategy: BlInfiniteSnapStrategy none.
	self assert: aSnapWish snapStrategy == BlInfiniteSnapStrategy none.
	self assert: aSnapWish hasOffset.
	self assert: aSnapWish offset equals: 19.
	^ aSnapWish
]

{ #category : #private }
BrSelectionRevealExamples >> scrolledStreamingList [
	| aScripter aList aViewport |
	aList := self numberedList: BrSimpleList vertical.
	aList stream: (1 to: 18) asAsyncStream.
	aScripter := self scripterOn: aList extent: 160 @ 75.
	aViewport := self viewportIn: aScripter.
	aScripter wait
		forCondition: [ aList maxSelectionIndex = 18 ] pulseDuring: 2 seconds;
		play.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Scroll away from the first result';
				block: [ aList scrollToIndex: 8 offset: 0 ] ].
	self assert: aViewport computeVerticalScrollOffset > 0.
	^ aScripter
]

{ #category : #examples }
BrSelectionRevealExamples >> treeAlignsItemsInItsViewport [
	<gtExample>
	<return: #BlScripter>
	| aScripter aViewport verifyStart |
	aScripter := self expandedTreeScripter.
	aViewport := self viewportIn: aScripter.
	aScripter element selectOne: 1.
	verifyStart := [ :anExpectedStart | 
		self
			assertLeadingEdgeOf: (aViewport layout childAtPosition: 10)
			in: aViewport
			using: [ :aRectangle | aRectangle top ]
			equals: anExpectedStart ].

	self assert: (aViewport layout childAtPosition: 10) isNil.
	self
		scrollItem: 10
		snap: BlInfiniteSnapStrategy center
		smooth: false
		in: aScripter.
	verifyStart value: 30.
	self assert: aScripter element selectedIndices equals: #(1).
	self
		checkAlignmentsOf: 10
		in: aScripter
		expectedStarts: #(0 30 60)
		verifying: verifyStart.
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
BrSelectionRevealExamples >> treePositionsItemsAtAnExplicitOffset [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTree aViewport |
	aScripter := self expandedTreeScripter.
	aTree := aScripter element.
	aViewport := self viewportIn: aScripter.
	aTree selectOne: 1.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Position the tree row at the offset';
				block: [ aTree scrollToIndex: 10 offset: 17 ] ].
	self
		assertLeadingEdgeOf: (aViewport layout childAtPosition: 10)
		in: aViewport
		using: [ :aRectangle | aRectangle top ]
		equals: 17.
	self assert: aTree selectedIndices equals: #(1).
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
BrSelectionRevealExamples >> verticalListAlignsItemsInItsPaddedViewport [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self
			scripterOn: (self numberedList: BrSimpleList vertical)
			extent: 160 @ 100.
	(self viewportIn: aScripter)
		padding: (BlInsets
				top: 10
				left: 0
				bottom: 20
				right: 0).
	aScripter pulseUntilReady.
	^ self
		assertVirtualListAlignmentsIn: aScripter
		leadingEdge: [ :aRectangle | aRectangle top ]
		expectedStarts: #(10 30 50 23)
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
