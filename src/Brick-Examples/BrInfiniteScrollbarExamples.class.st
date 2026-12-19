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
