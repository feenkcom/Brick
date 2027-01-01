Class {
	#name : #BrInfiniteScrollbarExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Scrollbar'
}

{ #category : #asserting }
BrInfiniteScrollbarExamples >> assertEmptyScrollbarIn: aWidget [
	| scripter |
	aWidget
		hExact: 200;
		vExact: 240.
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter setElement: (aWidget background: Color white).
	scripter pulse.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The fixed-height viewport has no vertical scroll range';
				value: [ :aRoot | (aRoot childNamed: #scrollable) computeVerticalScrollRange ]
					equals: 0 ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The scrollbar is hidden when the viewport has no rows';
				value: [ :aRoot | (self verticalScrollbarIn: aRoot) visibility isVisible ]
					equals: false ].
	^ scripter
]

{ #category : #private }
BrInfiniteScrollbarExamples >> assertInitialScrollbarIn: aWidget [
	| scripter |
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter setElement: (aWidget background: Color white).
	scripter pulse.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Check the rendered thumb covers one eighth of the track on first layout';
				value: [ :aRoot | 
						| aScrollbar |
						aScrollbar := self verticalScrollbarIn: aRoot.
						aScrollbar thumb height / aScrollbar track height ]
					equals: 0.125 ].
	^ scripter
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> draggingThumbSeeksInEnumeratedList [
	<gtExample>
	<return: #BlScripter>
	| rowBindings list scripter scrollbar scrollable travel scrollDistance bindingsBeforeDrag |
	rowBindings := 0.
	list := BrSimpleList new
			itemStencil: [ :aType | self rowLabel ];
			itemDataBinder: [ :aLabel :aNumber | 
				rowBindings := rowBindings + 1.
				aLabel text: aNumber asString ];
			items: (1 to: 2000).
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter element: (list background: Color white).
	scrollbar := self verticalScrollbarIn: list.
	scrollable := list childNamed: #scrollable.
	travel := scrollbar height - scrollbar thumb height.
	scrollDistance := scrollable computeVerticalScrollRange
			- scrollable computeVerticalScrollExtent.
	bindingsBeforeDrag := rowBindings.

	scripter mouseMoveOver
		onBreadthFirstChildOfClass: BlVerticalScrollbarElement;
		id: #thumb;
		play.
	scripter mouseDown play.
	[ scripter mouseMove
		by: 0 @ 12;
		play.
	scripter mouseMove
		by: 0 @ (travel / 2 - 12);
		play.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Seek halfway through the scroll range';
				value: [ scrollable computeVerticalScrollOffset
							closeTo: scrollDistance / 2
							epsilon: 0.01 ]
					equals: true ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Lay out rows near the destination and keep the thumb under the pointer';
				value: [ rowBindings - bindingsBeforeDrag < 100
							and: [ scrollbar thumb position y closeTo: travel / 2 epsilon: 0.01 ] ]
					equals: true ].

	scripter mouseMove
		by: 0 @ (travel / -2);
		play.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Reach the top of the list';
				value: [ scrollable computeVerticalScrollOffset ] equals: 0.0 ].
	scripter mouseMove
		by: 0 @ travel;
		play.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Reach the bottom of the list';
				value: [ scrollable computeVerticalScrollOffset closeTo: scrollDistance epsilon: 0.01 ]
					equals: true ] ] ensure: [ scripter mouseUp play ].
	^ scripter
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> emptyGroupedListWithFixedHeight [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertEmptyScrollbarIn: (BrGroupedList new
				headerElementStencil: [ self rowLabel ];
				headerDataBinder: [ :aLabel :aGroup | aLabel text: aGroup domainObject ];
				groups: #())
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> emptyListWithFixedHeight [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertEmptyScrollbarIn: (BrSimpleList new
				itemStencil: [ :aType | self rowLabel ];
				itemDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
				items: #())
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> emptyTreeWithFixedHeight [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertEmptyScrollbarIn: (BrSimpleTree new
				nodeStencil: [ self rowLabel ];
				nodeDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
				items: #() immediate: [ :aNumber | #() ])
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> firstLayoutOfEnumeratedList [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertInitialScrollbarIn: (BrSimpleList new
				itemStencil: [ :aType | self rowLabel ];
				itemDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
				items: (1 to: 80))
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> firstLayoutOfEnumeratedTree [
	<gtExample>
	<return: #BlScripter>
	^ self
		assertInitialScrollbarIn: (BrSimpleTree new
				nodeStencil: [ self rowLabel ];
				nodeDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
				items: (1 to: 80)
					immediate: [ :aNumber | aNumber > 0 ifTrue: [ {aNumber negated} ] ifFalse: [ #() ] ])
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> groupedListAfterMoreRowsLoad [
	<gtExample>
	<return: #BlScripter>
	| groupWithRows list scripter renderedThumbFraction |
	groupWithRows := [ :aCount | 
		BrGroup new
			domainObject: 'Numbers';
			itemStencil: [ :aType | self rowLabel ];
			itemDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
			items: (1 to: aCount) ].
	list := BrGroupedList new
			headerElementStencil: [ self rowLabel ];
			headerDataBinder: [ :aLabel :aGroup | aLabel text: aGroup domainObject ];
			groups: {groupWithRows value: 39}.
	renderedThumbFraction := [ :aList | 
		| scrollbar |
		scrollbar := self verticalScrollbarIn: aList.
		scrollbar thumb height / scrollbar track height ].
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter setElement: (list background: Color white).
	scripter pulse.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Check the rendered thumb for the initial rows';
				value: renderedThumbFraction equals: 0.25 ].

	list groups: {groupWithRows value: 79}.
	scripter pulse.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Check the rendered thumb after more rows arrive below the viewport';
				value: renderedThumbFraction equals: 0.125 ].
	^ scripter
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> listWithContentFittingFixedHeight [
	<gtExample>
	<return: #BlScripter>
	| list scripter |
	list := BrSimpleList new
			hExact: 200;
			vExact: 240;
			border: Color lightGray;
			itemStencil: [ :aType | self rowLabel ];
			itemDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
			items: (1 to: 10).
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter setElement: (list background: Color white).
	scripter pulse.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The ten rows fill exactly one viewport';
				value: [ :aRoot | (aRoot childNamed: #scrollable) computeVerticalScrollRange ]
					equals: 240 ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The scrollbar is hidden when every row fits';
				value: [ :aRoot | (self verticalScrollbarIn: aRoot) visibility isVisible ]
					equals: false ].
	^ scripter
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> listWithFixedHeightAfterRemovingAllRows [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self firstLayoutOfEnumeratedList.
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The scrollbar is visible while rows overflow';
				value: [ :aRoot | (self verticalScrollbarIn: aRoot) visibility isVisible ]
					equals: true ].
	scripter
		doStep: [ :aStep | 
			aStep
				label: 'Remove all rows from the list';
				action: [ :aRoot | aRoot items: #() ] ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The scrollbar is hidden after the last row is removed';
				value: [ :aRoot | (self verticalScrollbarIn: aRoot) visibility isVisible ]
					equals: false ].
	^ scripter
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> replacingStreamProviderDiscardsPendingInsertions [
	<gtExample>
	<return: #BlScripter>
	| provider list scripter dataSource itemsAdded insertionCount |
	provider := BrStreamItemsProvider new
			preloadAmount: 20;
			loadSinglesUntil: 0;
			stream: (1 to: 80) asAsyncStream;
			yourself.
	list := BrSimpleList new
			itemStencil: [ :aType | self rowLabel ];
			itemDataBinder: [ :aLabel :aNumber | aLabel text: aNumber asString ];
			itemsProvider: provider.
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter element: list.
	scripter wait
		for: [ provider itemCount = 20 ] timeout: 5 seconds;
		play.
	dataSource := (list childNamed: #scrollable) dataSource.
	itemsAdded := Semaphore new.
	insertionCount := 0.
	list viewModel
		when: BrListModelItemsAddedEvent
		do: [ :anEvent | itemsAdded signal ].
	dataSource
		when: BlInfiniteDataSourceItemRangeInserted
		do: [ :anEvent | insertionCount := insertionCount + 1 ].
	scripter
		doStep: [ :aStep | 
			aStep
				label: 'Replace the stream after it announces an insertion';
				action: [ provider itemAt: provider itemCount.
					self assert: (itemsAdded waitTimeoutSeconds: 5) not.
					list items: (1 to: 80).
					provider finish ] ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'Queued insertions do not reach the replacement data source';
				value: [ provider listModel isNil and: [ insertionCount isZero ] ]
					equals: true ].
	^ scripter
]

{ #category : #private }
BrInfiniteScrollbarExamples >> rowLabel [
	^ BrLabel new
		aptitude: BrGlamorousLabelAptitude;
		vExact: 24
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> streamedListAfterScrollbarCountArrives [
	<gtExample>
	<return: #BlScripter>
	| scripter provider list bindCount initialBindCount countGate thumbFraction pulseUntil |
	bindCount := 0.
	countGate := Semaphore new.
	provider := BrStreamItemsProvider new
			preloadAmount: 20;
			loadSinglesUntil: 0;
			stream: AsyncEmptyStream new;
			yourself.
	list := BrSimpleList new
			itemStencil: [ :aType | self rowLabel ];
			itemDataBinder: [ :aLabel :aNumber | 
				bindCount := bindCount + 1.
				aLabel text: aNumber asString ];
			itemsProvider: provider.
	scripter := BlScripter new.
	scripter extent: 200 @ 240.
	scripter element: list.
	thumbFraction := [ | scrollbar |
		scrollbar := self verticalScrollbarIn: list.
		scrollbar thumb height / scrollbar track height ].
	pulseUntil := [ :aCondition | 
		| deadline |
		deadline := Time millisecondClockValue + 5000.
		[ scripter pulse.
		aCondition value not and: [ Time millisecondClockValue < deadline ] ]
			whileTrue: [ (Delay forMilliseconds: 1) wait ].
		self assert: aCondition value ].
	[ provider
		stream: (1 to: 80) asAsyncStream
		scrollbarItemCountFrom: ((1 to: 80) asAsyncStream
				map: [ :each | 
					each = 1 ifTrue: [ countGate wait ].
					each ]).
	pulseUntil
		value: [ provider itemCount = 20 and: [ thumbFraction value = 0.5 ] ].
	initialBindCount := bindCount.
	countGate signal.
	pulseUntil
		value: [ provider scrollbarItemCount = 80 and: [ thumbFraction value = 0.125 ] ] ]
		ensure: [ countGate signal ].
	scripter
		checkStep: [ :aStep | 
			aStep
				label: 'The arriving count resizes the thumb without loading or rebinding rows';
				value: [ provider itemCount = 20 and: [ bindCount = initialBindCount ] ]
					equals: true ].
	^ scripter
]

{ #category : #private }
BrInfiniteScrollbarExamples >> verticalScrollbarIn: aWidget [
	^ (aWidget childNamed: #verticalScrollbar) children
		detect: [ :each | each isKindOf: BlVerticalScrollbarElement ]
]

{ #category : #examples }
BrInfiniteScrollbarExamples >> wheelScrollsOverListThumbAndTrack [
	<gtExample>
	<return: #BlScripter>
	| scripter list scrollable initialOffset trackOffset bubbled |
	scripter := self firstLayoutOfEnumeratedList.
	list := scripter element.
	scrollable := list childNamed: #scrollable.
	initialOffset := scrollable computeVerticalScrollOffset.
	bubbled := 0.
	list when: BlMouseWheelEvent do: [ :anEvent | bubbled := bubbled + 1 ].
	scripter mouseMoveOver
		id: #track;
		play.
	scripter mouseWheel
		id: #track;
		by: 0 @ 5;
		play.
	self assert: scrollable computeVerticalScrollOffset = initialOffset.
	self assert: bubbled = 1.
	scripter mouseWheel
		id: #track;
		by: 0 @ -5;
		play.
	trackOffset := scrollable computeVerticalScrollOffset.
	self assert: trackOffset > initialOffset.
	scripter mouseWheel
		id: #thumb;
		by: 0 @ -5;
		play.
	self assert: scrollable computeVerticalScrollOffset > trackOffset.
	self assert: bubbled = 1.
	^ scripter
]
