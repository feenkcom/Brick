Class {
	#name : #BrScrollPaneExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Scrollpane'
}

{ #category : #'instance creation' }
BrScrollPaneExamples >> content [
	<gtExample>
	<return: #BrVerticalPane>
	^ BrVerticalPane new
		vFitContent;
		hMatchParent;
		cellSpacing: 5;
		padding: (BlInsets right: 10);
		addChildren: (20
				timesCollect: [ :i | 
					BlElement new
						background: (BlColorTransition
								interpolate: BrGlamorousColors primaryBorderColor
								to: Color yellow
								at: i / 50.0);
						constraintsDo: [ :c | 
							c horizontal matchParent.
							c vertical exact: 10 + (i * 5) ] ])
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> dragHorizontalScrollbarThumbRightAndBack [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self horizontalScrollbarThumbHasOneDragStartHandler.

	aScripter
		substep: 'Drag the thumb to the right'
		do: [ :aStep | 
			aStep mouseMoveOver
				// BlHorizontalScrollbarElement;
				/ #thumb.
			aStep mouseDown.
			aStep mouseMove by: 50 @ 0.
			aStep play ].

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert the content is scrolled to the right';
				satisfies: [ :aScrollable | aScrollable computeHorizontalScrollOffset > 0 ];
				// BlScrollableElement ].

	aScripter
		substep: 'Drag the thumb back to the left, past its start position'
		do: [ :aStep | 
			aStep mouseMove by: -100 @ 0.
			aStep mouseUp.
			aStep play ].

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert the content is scrolled back to the start';
				value: [ :aScrollable | aScrollable computeHorizontalScrollOffset ]
					equals: 0;
				// BlScrollableElement ].

	^ aScripter
]

{ #category : #'instance creation' }
BrScrollPaneExamples >> horizontalContent [
	<gtExample>
	<return: #BrHorizontalPane>
	^ BrHorizontalPane new
		hFitContent;
		vMatchParent;
		cellSpacing: 5;
		addChildren: (20
				timesCollect: [ :i | 
					BlElement new
						background: (BlColorTransition
								interpolate: BrGlamorousColors primaryBorderColor
								to: Color yellow
								at: i / 50.0);
						constraintsDo: [ :c | 
							c horizontal exact: 100.
							c vertical matchParent ] ])
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> horizontalScrollbarThumbAndTrackHaveBackground [
	"The horizontal scrollbar creates its thumb and track after the widget styles are added.
	They must get the default style without being hovered first."

	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self horizontalScrollbarThumbHasOneDragStartHandler.

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert the thumb has a background';
				value: [ :aThumb | aThumb background isTransparent ] equals: false;
				// BlHorizontalScrollbarElement;
				/ #thumb ].

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert the track has a background';
				value: [ :aTrack | aTrack background isTransparent ] equals: false;
				// BlHorizontalScrollbarElement;
				/ #track ].

	^ aScripter
]

{ #category : #examples }
BrScrollPaneExamples >> horizontalScrollbarThumbHasOneDragStartHandler [
	"The horizontal scrollbar replaces a default vertical one and reuses its thumb.
	The reused thumb should use the horizontal scrollbar's drag handlers only."

	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := BlScripter new
			extent: 400 @ 200;
			element: self scrollpaneWithContentAndHorizontalScrollbar.

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert the scrollbar and thumb share the only drag-start handler';
				satisfies: [ :aScrollbar | 
					| anEvent scrollbarHandlers thumbHandlers |
					anEvent := BlDragStartEvent new.
					scrollbarHandlers := aScrollbar eventDispatcher handlers
							select: [ :each | each wantsEvent: anEvent ].
					thumbHandlers := aScrollbar thumb eventDispatcher handlers
							select: [ :each | each wantsEvent: anEvent ].
					scrollbarHandlers size = 1
						and: [ thumbHandlers size = 1 and: [ thumbHandlers first == scrollbarHandlers first ] ] ];
				// BlHorizontalScrollbarElement ].
	^ aScripter
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> horizontalTrackPressCentersThumbAndContinuesDragging [
	<gtExample>
	<return: #BlDevScripter>
	^ self
		trackPressCentersThumbAndContinuesDraggingIn: self scrollpaneWithContentAndHorizontalScrollbar
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> scrollbarThumbUsesFadedButtonColors [
	<gtExample>
	<return: #Array>
	^ self scrollbarTracksShowOnHover
		collect: [ :scripter | 
			| pane thumb track bar scrollable buttonTheme vertical offset initialOffset assertColor |
			pane := scripter element.
			thumb := pane childNamed: #thumb.
			bar := thumb parent parent.
			track := bar childNamed: #track.
			scrollable := pane childNamed: #scrollable.
			buttonTheme := thumb theme button.
			vertical := thumb parent isKindOf: BlVerticalScrollbarElement.
			offset := vertical
					ifTrue: [ #computeVerticalScrollOffset ]
					ifFalse: [ #computeHorizontalScrollOffset ].
			initialOffset := scrollable perform: offset.
			assertColor := [ :aColor | 
				self assert: thumb background paint color rawColor = aColor rawColor.
				self assert: track background paint color rawColor = aColor rawColor ].
			assertColor value: buttonTheme hoveredFadedBackgroundColor.
			scripter mouseDown playNoPulse.
			scripter pulse.
			[ assertColor value: buttonTheme pressedFadedBackgroundColor.
			scripter mouseMove
				by: (vertical ifTrue: [ -60 @ 45 ] ifFalse: [ 45 @ -60 ]);
				playNoPulse.
			scripter pulse.
			self assert: (scrollable perform: offset) > initialOffset.
			assertColor value: buttonTheme pressedFadedBackgroundColor ]
				ensure: [ scripter mouseUp playNoPulse.
					scripter pulse ].
			self assert: (bar states hasState: BlElementState pressed) not.
			self assert: (bar states hasState: BlElementState hovered) not.
			self assert: track visibility = BlVisibility hidden.
			scripter pulseUntilReady.
			self
				assert: (vertical ifTrue: [ thumb width ] ifFalse: [ thumb height ])
						= BrGlamorousScrollbarThumbAptitude defaultThickness.
			assertColor value: buttonTheme fadedBackgroundColor.
			scripter ]
]

{ #category : #examples }
BrScrollPaneExamples >> scrollbarTracksShowOnHover [
	<gtExample>
	<return: #Array>
	^ {#verticalScrollbar -> self scrollpaneWithContentAndScrollbar.
		#horizontalScrollbar -> self scrollpaneWithContentAndHorizontalScrollbar}
		collect: [ :each | 
			| scripter originalTime bar track thumb halfDuration axis alongAxis initialExtent initialThickness growingThickness shrinkingThickness |
			scripter := BlDevScripter new.
			originalTime := scripter time.
			scripter space time: BlTime simulated.
			scripter
				extent: 240 @ 200;
				element: each value.
			bar := each value childNamed: each key.
			track := bar childNamed: #track.
			thumb := bar childNamed: #thumb.
			halfDuration := BrGlamorousScrollbarThumbAptitude hoverTransitionDuration / 2.
			axis := each key = #verticalScrollbar ifTrue: [ #x ] ifFalse: [ #y ].
			alongAxis := axis = #x ifTrue: [ #y ] ifFalse: [ #x ].
			initialExtent := thumb extent.
			initialThickness := initialExtent perform: axis.
			self assert: bar margin = (BlInsets right: 2).
			self assert: track visibility = BlVisibility hidden.
			self assert: thumb visibility = BlVisibility visible.
			scripter mouseMoveOver
				id: #scrollbar;
				playNoPulse.
			scripter pulse.
			self assert: track visibility = BlVisibility visible.
			self assert: thumb extent = initialExtent.
			scripter time wait: halfDuration.
			scripter pulse.
			growingThickness := thumb extent perform: axis.
			self assert: growingThickness > initialThickness.
			self
				assert: (thumb extent perform: alongAxis) = (initialExtent perform: alongAxis).
			scripter mouseMove
				to: 40 @ 100;
				playNoPulse.
			scripter pulse.
			self assert: track visibility = BlVisibility hidden.
			self assert: thumb visibility = BlVisibility visible.
			self assert: (thumb extent perform: axis) = growingThickness.
			scripter time wait: halfDuration.
			scripter pulse.
			shrinkingThickness := thumb extent perform: axis.
			self assert: shrinkingThickness < growingThickness.
			self assert: shrinkingThickness > initialThickness.
			scripter time wait: halfDuration.
			scripter pulse.
			self assert: thumb extent = initialExtent.
			scripter mouseMoveOver
				id: #thumb;
				playNoPulse.
			scripter pulse.
			scripter time wait: halfDuration * 2.
			scripter pulse.
			self assert: (thumb extent perform: axis) > growingThickness.
			self
				assert: (thumb extent perform: alongAxis) = (initialExtent perform: alongAxis).
			scripter space time: originalTime.
			scripter ]
]

{ #category : #'examples - scrollpane' }
BrScrollPaneExamples >> scrollpaneWithContentAndHorizontalScrollbar [
	<gtExample>
	<return: #BrScrollPane>
	^ BrScrollPane new
		aptitude: BrScrollPaneAptitude + BrGlamorousWithHorizontalScrollbarAptitude;
		content: self horizontalContent
]

{ #category : #'examples - scrollpane' }
BrScrollPaneExamples >> scrollpaneWithContentAndScrollbar [
	<gtExample>
	<return: #BrScrollPane>
	^ BrScrollPane new
		aptitude: BrScrollPaneAptitude + BrGlamorousWithVerticalScrollbarAptitude;
		content: self content
]

{ #category : #'examples - scrollpane' }
BrScrollPaneExamples >> scrollpaneWithContentWithoutScrollbar [
	<gtExample>
	<return: #BrScrollPane>
	^ BrScrollPane new
		aptitude: BrScrollPaneAptitude;
		content: self content
]

{ #category : #'private - scrollbar' }
BrScrollPaneExamples >> trackPressCentersThumbAndContinuesDraggingIn: aPane [
	| scripter native thumb scrollable vertical axis offset initialOffset press delta dragOffset bounds edge |
	scripter := BlDevScripter new.
	scripter
		extent: 240 @ 200;
		element: aPane.
	native := aPane childNamed: #scrollbar.
	thumb := native thumb.
	scrollable := aPane childNamed: #scrollable.
	vertical := native isKindOf: BlVerticalScrollbarElement.
	axis := vertical ifTrue: [ #y ] ifFalse: [ #x ].
	offset := vertical
			ifTrue: [ #computeVerticalScrollOffset ]
			ifFalse: [ #computeHorizontalScrollOffset ].
	initialOffset := scrollable perform: offset.
	scripter mouseMoveOver
		id: #scrollbar;
		play.
	press := native bounds inSpace center.
	scripter mouseDown play.
	[ self assert: (scrollable perform: offset) > initialOffset.
	self
		assert: ((thumb bounds inSpace center perform: axis)
				closeTo: (press perform: axis)
				epsilon: 0.5).
	initialOffset := scrollable perform: offset.
	delta := vertical ifTrue: [ -45 @ 24 ] ifFalse: [ 24 @ -45 ].
	scripter mouseMove
		by: delta;
		play.
	dragOffset := scrollable perform: offset.
	self assert: dragOffset > initialOffset.
	self
		assert: ((thumb bounds inSpace center perform: axis)
				closeTo: (press + delta perform: axis)
				epsilon: 0.5) ] ensure: [ scripter mouseUp play ].
	self assert: (scrollable perform: offset) = dragOffset.
	scripter mouseMoveOver
		id: #scrollbar;
		play.
	bounds := native bounds inSpace.
	scripter mouseMove
		to: (vertical
				ifTrue: [ (bounds left + 1) @ bounds center y ]
				ifFalse: [ bounds center x @ (bounds top + 1) ]);
		play.
	scripter mouseDown play.
	[ self assert: (native parent states hasState: BlElementState pressed).
	scripter mouseMove
		by: (vertical ifTrue: [ -2 @ 0 ] ifFalse: [ 0 @ -2 ]);
		play ] ensure: [ scripter mouseUp play ].
	self assert: (native parent states hasState: BlElementState pressed) not.
	self assert: native track visibility = BlVisibility hidden.
	bounds := native bounds inSpace.
	edge := vertical ifTrue: [ #bottom ] ifFalse: [ #right ].
	scripter mouseMove
		to: (vertical
				ifTrue: [ bounds center x @ (bounds bottom - 1) ]
				ifFalse: [ (bounds right - 1) @ bounds center y ]);
		play.
	scripter mouseDown play.
	[ self
		assert: ((thumb bounds inSpace perform: edge)
				closeTo: (native bounds inSpace perform: edge)
				epsilon: 0.5).
	scripter mouseMove
		to: bounds center + (vertical ifTrue: [ -45 @ 0 ] ifFalse: [ 0 @ -45 ]);
		play.
	self
		assert: ((thumb bounds inSpace center perform: axis)
				closeTo: (bounds center perform: axis)
				epsilon: 0.5) ] ensure: [ scripter mouseUp play ].
	^ scripter
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> verticalScrollbarThumbAndTrackHaveBackground [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := BlScripter new
			extent: 400 @ 200;
			element: self scrollpaneWithContentAndScrollbar.

	aScripter assertStep: [ :s | 
		s
			label: 'Assert the thumb has a background';
			value: [ :aThumb | aThumb background isTransparent ] equals: false;
			// BlVerticalScrollbarElement;
			/ #thumb ].

	aScripter assertStep: [ :s | 
		s
			label: 'Assert the track has a background';
			value: [ :aTrack | aTrack background isTransparent ] equals: false;
			// BlVerticalScrollbarElement;
			/ #track ].

	^ aScripter
]

{ #category : #'examples - scrollbar' }
BrScrollPaneExamples >> verticalTrackPressCentersThumbAndContinuesDragging [
	<gtExample>
	<return: #BlDevScripter>
	^ self
		trackPressCentersThumbAndContinuesDraggingIn: self scrollpaneWithContentAndScrollbar
]
