Class {
	#name : #BrGlamorousTabGroupHeaderAptitude,
	#superclass : #BrTabGroupHeaderWithToolbarAptitude,
	#instVars : [
		'revealSelectedTabPending'
	],
	#category : #'Brick-Tabs - Support'
}

{ #category : #private }
BrGlamorousTabGroupHeaderAptitude >> cancelTabRevealAnimation [
	| aFlinger |
	revealSelectedTabPending := false.
	aFlinger := self scrollTabbar scrollFlinger.
	aFlinger isIdle ifTrue: [ ^ self ].
	aFlinger
		stop;
		beIdle
]

{ #category : #initialization }
BrGlamorousTabGroupHeaderAptitude >> initialize [
	super initialize.
	
	"Header should always fit content vertically, while horizontal resizing depends on a resizing strategy of the tab group
	We have the following structure:
	
	- header
		- scrollable
			- tabbar
		- toolbar
		- actionbar
	"

	self header layout: BlLinearLayout horizontal alignCenterLeft.
	self tabbar layout: BlLinearLayout horizontal.
	self toolbar layout: BlLinearLayout horizontal.
	self actionbar layout: BlLinearLayout horizontal.

	self add: (BrLayoutResizerAptitude new
		vAnyToFitContent: self header;
		hInherit: self header).

	self header addAptitude: (BrLayoutResizerAptitude new
		hAnyToMatchParent: self scrollTabbar;
		vAnyToFitContent: self scrollTabbar;
		anyToFitContent: self toolbar;
		anyToFitContent: self actionbar).

	self scrollTabbar addAptitude: (BrLayoutResizerAptitude new
		anyToFitContent: self tabbar).
]

{ #category : #private }
BrGlamorousTabGroupHeaderAptitude >> installTabRevealHandlers [
	revealSelectedTabPending := false.
	self scrollTabbar
		when: BlElementLayoutComputedEvent do: [ self revealSelectedTabIfPending ];
		addEventFilterOn: BlMouseWheelEvent
			do: [ :anEvent | 
				(anEvent isHorizontal and: [ anEvent isTouch not ])
					ifTrue: [ self cancelTabRevealAnimation ] ];
		addEventFilterOn: BlGestureScrollEvent
			do: [ :anEvent | anEvent vector x isZero ifFalse: [ self cancelTabRevealAnimation ] ]
]

{ #category : #'event handling' }
BrGlamorousTabGroupHeaderAptitude >> onTabDeselected: aTabModel [
	super onTabDeselected: aTabModel.
	revealSelectedTabPending ifNotNil: [ self cancelTabRevealAnimation ]
]

{ #category : #'event handling' }
BrGlamorousTabGroupHeaderAptitude >> onTabSelected: aTabModel [
	super onTabSelected: aTabModel.
	revealSelectedTabPending ifNil: [ self installTabRevealHandlers ].
	self cancelTabRevealAnimation.
	revealSelectedTabPending := true.
	self scrollTabbar requestLayout
]

{ #category : #private }
BrGlamorousTabGroupHeaderAptitude >> revealSelectedTabIfPending [
	| aViewport |
	revealSelectedTabPending ifFalse: [ ^ self ].
	aViewport := self scrollTabbar.
	aViewport width isZero ifTrue: [ ^ self ].
	revealSelectedTabPending := false.
	self
		widgetDo: [ :aTabGroup | 
			aTabGroup viewModel
				selectedTabDo: [ :aTabModel | 
					aTabModel
						widgetDo: [ :aTab | (aTab hasParent: aViewport) ifTrue: [ self revealTab: aTab ] ] ] ]
]

{ #category : #private }
BrGlamorousTabGroupHeaderAptitude >> revealTab: aTab [
	| aViewport aTabBounds aDistance aCurrentPosition aTargetPosition aDelta |
	aViewport := self scrollTabbar.
	aTabBounds := aViewport
			localBoundsToMine: (aTab geometryBounds: BlBounds new)
			fromChild: aTab.
	aDistance := (aTabBounds left < 0 or: [ aTabBounds width > aViewport width ])
			ifTrue: [ aTabBounds left ]
			ifFalse: [ aTabBounds right - aViewport width max: 0 ].
	aCurrentPosition := aViewport scrollPosition x.
	aTargetPosition := (aCurrentPosition - aDistance max: aViewport scrollMinimum x)
			min: aViewport scrollMaximum x.
	aDelta := aTargetPosition - aCurrentPosition.
	aDelta isZero
		ifFalse: [ aViewport scrollFlinger smoothScrollBy: aDelta @ 0 during: 220 milliSeconds ]
]
