Class {
	#name : #BrInfiniteScrollbarExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Scrollbar'
}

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

{ #category : #private }
BrInfiniteScrollbarExamples >> rowLabel [
	^ BrLabel new
		aptitude: BrGlamorousLabelAptitude;
		vExact: 24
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
