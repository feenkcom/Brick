Class {
	#name : #BrTabGroupByScripterExamples,
	#superclass : #Object,
	#traits : 'TBlDevScripterExamples',
	#classTraits : 'TBlDevScripterExamples classTrait',
	#category : #'Brick-Examples-Tab'
}

{ #category : #asserting }
BrTabGroupByScripterExamples >> assertAnimatedRevealOf: aTab in: aScripter [
	| aTabGroup aScrollTabbar aViewport aTabBounds anInitialPosition anIntermediatePosition aFinalPosition |
	aTabGroup := aScripter element.
	aScrollTabbar := aTabGroup childWithId: #scrolltabbar.
	aViewport := aScrollTabbar bounds inSpace asRectangle expandBy: 0.01.
	aTabBounds := aTab bounds inSpace.
	self
		assert: (aTabBounds right <= aViewport left or: [ aTabBounds left >= aViewport right ]).
	anInitialPosition := aScrollTabbar scrollPosition x.
	self
		withSimulatedScrollTimeIn: aScripter
		do: [ :aClock | 
			aScripter do
				label: 'Select offscreen tab ' , aTab viewModel tabLabel text asString;
				action: [ :anActionScripter | aTab select ];
				onScripter;
				playNoPulse.
			aScripter pulse.
			self assert: aScrollTabbar scrollState equals: #settling.
			aClock wait: 80 milliSeconds.
			aScripter pulse.
			anIntermediatePosition := aScrollTabbar scrollPosition x.
			aClock wait: 1 second.
			aScripter pulseUntilReady ].
	aFinalPosition := aScrollTabbar scrollPosition x.
	self assert: anIntermediatePosition > (anInitialPosition min: aFinalPosition).
	self assert: anIntermediatePosition < (anInitialPosition max: aFinalPosition).
	self assert: aTabGroup viewModel selectedTab widget == aTab.
	self assert: (aViewport containsRect: aTab geometryBoundsInSpace).
	self assert: aScrollTabbar scrollState equals: #idle
]

{ #category : #'examples - scripter actions' }
BrTabGroupByScripterExamples >> clickOnButton: aScripter [
	<gtExample>
	aScripter
		substeps: 'Click and assert click events'
		do: [ :aStep | 
			| aClickCount |
			aStep
				assertStep: [ :s | 
					s
						label: 'Assert has click button';
						exists;
						// BlClicksElementId ].

			aStep
				doStep: [ :s | 
					s
						label: 'Get number of existing clicks';
						block: [ :aButton | 
							aClickCount := aButton userData
									at: BlClicksElementId
									ifPresent: #size
									ifAbsent: [ 0 ] ];
						// BlClicksElementId ].

			aStep
				clickStep: [ :s | 
					s
						label: 'Click on the click button';
						// BlClicksElementId ].

			aStep
				assertStep: [ :s | 
					s
						label: 'Assert number of click events';
						value: [ :aButton | 
								aButton userData
									at: BlClicksElementId
									ifPresent: #size
									ifAbsent: [ 0 ] ]
							equals: [ aClickCount + 1 ];
						// BlClicksElementId ] ]
]

{ #category : #'examples - scripter actions' }
BrTabGroupByScripterExamples >> clickThenDisplayTabTwoThenMoveTabGroupThenClickTabOne [
	"Issue [feenkcom/gtoolkit#3200](https://github.com/feenkcom/gtoolkit/issues/3200)"

	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self displayTabGroupContainer.


	aScripter
		substeps: 'Display the second tab'
		do: [ :aStep | 
			aStep
				clickStep: [ :s | 
					s
						label: 'Click on the second tab';
						// BrTabGroup;
						/ #header;
						// #tabbar;
						onChildAt: 2 ].

			aStep
				assertStep: [ :s | 
					s
						label: 'Assert has NOT click button';
						notExists;
						// BlClicksElementId ] ].

	aScripter
		substeps: 'Relocate tab group'
		do: [ :aStep | 
			aStep
				doStep: [ :s | 
					s
						label: 'Relocate';
						block: [ :aTabGroup | aTabGroup relocate: 150 @ 150 ];
						// BrTabGroup ].

			aStep
				assertStep: [ :s | 
					s
						label: 'Assert tab group position';
						value: [ :aTabGroup | aTabGroup position ] equals: [ 150 @ 150 ];
						// BrTabGroup ] ].

	aScripter
		clickStep: [ :s | 
			s
				label: 'Display the first tab';
				// BrTabGroup;
				/ #header;
				// #tabbar;
				onChildAt: 1 ].

	self clickOnButton: aScripter.

	^ aScripter
]

{ #category : #'examples - scripter actions' }
BrTabGroupByScripterExamples >> displayTabGroupContainer [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterWithElement: [ self tabGroupContainer ].

	aScripter
		assertStep: [ :s | 
			s
				label: 'Assert tab group position';
				value: [ :aTabGroup | aTabGroup position ] equals: [ 0 @ 0 ];
				// BrTabGroup ].

	self clickOnButton: aScripter.

	^ aScripter
]

{ #category : #examples }
BrTabGroupByScripterExamples >> hoverOnDeselectedTab [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterWithElement: [ self tabGroupContainer ].
	aScripter
		mouseMoveOverStep: [ :aStep | 
			aStep
				label: 'Hover over the second tab';
				// BrTabGroup;
				/ #header;
				// #tabbar;
				onChildAt: 2 ];
		assertStep: [ :aStep | 
			aStep
				label: 'The second tab shows its hover underline';
				// BrTabGroup;
				satisfies: [ :aTabGroup | 
					| aSelectedBar aHoveredTab aHoveredBar anActualColor anExpectedColor hasVisibleUnderlines |
					aSelectedBar := aTabGroup tabs first widget childNamed: #bar.
					aHoveredTab := aTabGroup tabs second widget.
					aHoveredBar := aHoveredTab childNamed: #bar.
					anActualColor := aHoveredBar background paint color
							blocResolveColorForTheme: aHoveredBar theme.
					anExpectedColor := aHoveredBar theme button hoveredFadedBackgroundColor
							blocResolveColorForTheme: aHoveredBar theme.
					hasVisibleUnderlines := aSelectedBar visibility = BlVisibility visible
							and: [ aHoveredBar visibility = BlVisibility visible ].
					aHoveredTab background isTransparent
						and: [ hasVisibleUnderlines and: [ anActualColor = anExpectedColor ] ] ] ];
		mouseMoveOverStep: [ :aStep | 
			aStep
				label: 'Move to the selected tab';
				// BrTabGroup;
				/ #header;
				// #tabbar;
				onChildAt: 1 ];
		assertStep: [ :aStep | 
			aStep
				label: 'The second tab hides its underline on mouse leave';
				// BrTabGroup;
				/ #header;
				// #tabbar;
				onChildAt: 2;
				/ #bar;
				value: #visibility equals: [ BlVisibility hidden ] ];
		assertStep: [ :aStep | 
			aStep
				label: 'The selected tab keeps its selection underline';
				// BrTabGroup;
				/ #header;
				// #tabbar;
				onChildAt: 1;
				satisfies: [ :aTab | 
					| aBar anActualColor anExpectedColor |
					aBar := aTab childNamed: #bar.
					anActualColor := aBar background paint color
							blocResolveColorForTheme: aBar theme.
					anExpectedColor := aTab theme button selectedFadedBackgroundColor
							blocResolveColorForTheme: aTab theme.
					aTab background isTransparent
						and: [ aBar visibility = BlVisibility visible
								and: [ anActualColor = anExpectedColor ] ] ] ].
	^ aScripter
]

{ #category : #examples }
BrTabGroupByScripterExamples >> retargetTabRevealAnimation [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTabGroup aScrollTabbar aViewport aFirstTab aRightmostTab anIntermediatePosition |
	aScripter := self scripterWithElement: [ self tabGroupWithOverflowingTabs ].
	aTabGroup := aScripter element.
	aScrollTabbar := aTabGroup childWithId: #scrolltabbar.
	aViewport := aScrollTabbar bounds inSpace asRectangle expandBy: 0.01.
	aFirstTab := aTabGroup tabs first widget.
	aRightmostTab := aTabGroup tabs last widget.
	self
		withSimulatedScrollTimeIn: aScripter
		do: [ :aClock | 
			aScripter do
				label: 'Start revealing the rightmost tab';
				action: [ :anActionScripter | aRightmostTab select ];
				onScripter;
				playNoPulse.
			aScripter pulse.
			self assert: aScrollTabbar scrollState equals: #settling.
			aClock wait: 80 milliSeconds.
			aScripter pulse.
			aScripter pulse.
			anIntermediatePosition := aScrollTabbar scrollPosition x.
			self assert: anIntermediatePosition < 0.
			self assert: anIntermediatePosition > aScrollTabbar scrollMinimum x.
			self assert: aFirstTab bounds inSpace right < aViewport left.

			aScripter do
				label: 'Select the first tab before the animation finishes';
				action: [ :anActionScripter | aFirstTab select ];
				onScripter;
				playNoPulse.
			aScripter pulse.
			self assert: aScrollTabbar scrollState equals: #settling.
			self assert: aScrollTabbar scrollPosition x equals: anIntermediatePosition.
			aClock wait: 1 second.
			aScripter pulseUntilReady ].
	self assert: (aViewport containsRect: aFirstTab geometryBoundsInSpace).
	self assert: aTabGroup viewModel selectedTab widget == aFirstTab.
	self assert: aScrollTabbar scrollState equals: #idle.
	^ aScripter
]

{ #category : #examples }
BrTabGroupByScripterExamples >> scrollNewWideTabIntoView [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTabGroup aWideTab aViewport aTabBounds aViewportBounds |
	aScripter := self scripterWithElement: [ self tabGroupWithTwoTabs ].
	aTabGroup := aScripter element.
	aWideTab := self tabTwo
			label: 'A newly opened tab wider than the viewport';
			hExact: 260;
			selected: true;
			yourself.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Add a selected tab wider than the strip';
				action: [ :anActionScripter | aTabGroup addTabAfterSelectedTab: aWideTab ];
				onScripter ].
	aViewport := aTabGroup childWithId: #scrolltabbar.
	aViewportBounds := aViewport bounds inSpace.
	aTabBounds := aWideTab geometryBoundsInSpace.
	self assert: aTabGroup viewModel selectedTab widget == aWideTab.
	self assert: aTabBounds width > aViewportBounds width.
	self assert: (aTabBounds left closeTo: aViewportBounds left precision: 0.01).
	self assert: aViewport scrollPosition x < 0.
	^ aScripter
]

{ #category : #examples }
BrTabGroupByScripterExamples >> scrollSelectedTabIntoView [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTabGroup aScrollTabbar aViewport aRightmostTab aNeighborTab aRightScrollPosition |
	aScripter := self scripterWithElement: [ self tabGroupWithOverflowingTabs ].
	aTabGroup := aScripter element.
	aScrollTabbar := aTabGroup childWithId: #scrolltabbar.
	aViewport := aScrollTabbar bounds inSpace asRectangle expandBy: 0.01.
	aRightmostTab := aTabGroup tabs last widget.
	self assertAnimatedRevealOf: aRightmostTab in: aScripter.

	aRightScrollPosition := aScrollTabbar scrollPosition.
	aNeighborTab := (aTabGroup tabs at: aTabGroup tabs size - 1) widget.
	self assert: (aViewport containsRect: aNeighborTab geometryBoundsInSpace).
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Select the neighboring tab that is already visible';
				action: [ :anActionScripter | aNeighborTab select ];
				onScripter ].
	self assert: aTabGroup viewModel selectedTab widget == aNeighborTab.
	self assert: aScrollTabbar scrollPosition equals: aRightScrollPosition.

	self assertAnimatedRevealOf: aTabGroup tabs first widget in: aScripter.
	^ aScripter
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabGroupContainer [
	<gtExample>
	<return: #BlElement>
	| aContainer |
	aContainer := BlElement new
			size: 300 @ 300;
			border: (BlBorder paint: Color lightGray width: 1).

	aContainer addChild: self tabGroupWithTwoTabs.

	^ aContainer
]

{ #category : #examples }
BrTabGroupByScripterExamples >> tabGroupWithOverflowingTabs [
	<gtExample>
	<return: #BrTabGroup>
	| aTabGroup |
	aTabGroup := self tabGroupWithTwoTabs.
	3
		to: 8
		do: [ :anIndex | 
			aTabGroup
				addTab: (self tabTwo
						label: 'Tab ' , anIndex asString;
						hExact: 65;
						yourself) ].
	^ aTabGroup
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabGroupWithTwoTabs [
	<gtExample>
	<return: #BrTabGroup>
	| aTabGroup |
	aTabGroup := BrTabGroup new.
	aTabGroup aptitude: BrGlamorousTabGroupAptitude.
	aTabGroup size: 150 @ 150.
	aTabGroup border: (BlBorder paint: Color lightGray width: 1).

	aTabGroup addTab: self tabOne.
	aTabGroup addTab: self tabTwo.

	^ aTabGroup
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabOne [
	<gtExample>
	<return: #BrTab>
	| aTab |
	aTab := BrTab new.
	aTab
		aptitude: BrGlamorousTabAptitude;
		label: 'One';
		stencil: [ self tabOneContent ].

	^ aTab
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabOneContent [
	<gtExample>
	<return: #BrFrame>
	| aFrame aButton |
	aFrame := BrFrame new
			matchParent;
			background: (Color purple alpha: 0.3).

	aButton := BrButton new
			aptitude: BrGlamorousButtonWithLabelAptitude;
			label: 'Click';
			action: [ :theButton :_ :anEvent | 
				theButton userData
					at: BlClicksElementId
					ifPresent: [ :aCollection | aCollection add: anEvent ]
					ifAbsentPut: [ OrderedCollection with: anEvent ] ];
			constraintsDo: [ :c | 
				c frame horizontal alignCenter.
				c frame vertical alignCenter ].

	aFrame addChild: aButton as: BlClicksElementId.

	^ aFrame
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabTwo [
	<gtExample>
	<return: #BrTab>
	| aTab |
	aTab := BrTab new.
	aTab
		aptitude: BrGlamorousTabAptitude;
		label: 'Two';
		stencil: [ self tabTwoContent ].

	^ aTab
]

{ #category : #'examples - elements' }
BrTabGroupByScripterExamples >> tabTwoContent [
	<gtExample>
	<return: #BrFrame>
	^ BrFrame new
		matchParent;
		background: (Color orange alpha: 0.3)
]

{ #category : #support }
BrTabGroupByScripterExamples >> withSimulatedScrollTimeIn: aScripter do: aBlock [
	| aScroller aClock anOriginalSpaceTime anOriginalScrollerTime |
	aScroller := (aScripter element childWithId: #scrolltabbar) scrollFlinger
			scroller.
	aClock := BlTime simulated.
	anOriginalSpaceTime := aScripter space time.
	anOriginalScrollerTime := aScroller time.
	aScripter space time: aClock.
	aScroller time: aClock.
	[ aBlock value: aClock ]
		ensure: [ aScripter space time: anOriginalSpaceTime.
			aScroller time: anOriginalScrollerTime ]
]
