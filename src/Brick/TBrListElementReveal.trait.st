Trait {
	#name : #TBrListElementReveal,
	#instVars : [
		'pendingItemReveal',
		'itemRevealAnimating'
	],
	#category : #'Brick-List - Aptitudes'
}

{ #category : #scrolling }
TBrListElementReveal >> cancelItemReveal [
	| aFlinger |
	pendingItemReveal := nil.
	itemRevealAnimating == true ifFalse: [ ^ self ].
	itemRevealAnimating := false.
	aFlinger := self itemRevealViewport scrollFlinger.
	aFlinger isIdle ifTrue: [ ^ self ].
	aFlinger
		stop;
		beIdle
]

{ #category : #initialization }
TBrListElementReveal >> installItemRevealHandlers [
	| aViewport |
	aViewport := self itemRevealViewport.
	aViewport
		when: BlElementLayoutComputedEvent do: [ self revealPendingItem ];
		when: BlElementRemovedFromSceneGraphEvent do: [ self cancelItemReveal ];
		addEventFilterOn: BlMouseWheelEvent
			do: [ :anEvent | anEvent isTouch ifFalse: [ self cancelItemReveal ] ];
		addEventFilterOn: BlGestureScrollEvent
			do: [ :anEvent | anEvent vector isZero ifFalse: [ self cancelItemReveal ] ]
]

{ #category : #accessing }
TBrListElementReveal >> itemRevealViewport [
	^ self explicitRequirement
]

{ #category : #scrolling }
TBrListElementReveal >> onRevealItem: aWish [
	(self revealItemElementAt: aWish index) ifNil: [ ^ self ].
	self cancelItemReveal.
	pendingItemReveal := aWish.
	self itemRevealViewport requestLayout
]

{ #category : #scrolling }
TBrListElementReveal >> revealDistanceFrom: aStart to: anEnd within: anExtent [
	^ (aStart < 0 or: [ anEnd - aStart > anExtent ])
		ifTrue: [ aStart ]
		ifFalse: [ anEnd - anExtent max: 0 ]
]

{ #category : #accessing }
TBrListElementReveal >> revealItemElementAt: anIndex [
	^ self explicitRequirement
]

{ #category : #scrolling }
TBrListElementReveal >> revealPendingItem [
	| aWish aViewport anItem aBounds aDistance aPosition aTarget aDelta |
	aWish := pendingItemReveal ifNil: [ ^ self ].
	aViewport := self itemRevealViewport.
	(aViewport width isZero or: [ aViewport height isZero ]) ifTrue: [ ^ self ].
	pendingItemReveal := nil.
	anItem := self revealItemElementAt: aWish index.
	(anItem isNil or: [ (anItem hasParent: aViewport) not ]) ifTrue: [ ^ self ].

	aBounds := aViewport
			localBoundsToMine: (anItem geometryBounds: BlBounds new)
			fromChild: anItem.
	aDistance := (self
			revealDistanceFrom: aBounds left
			to: aBounds right
			within: aViewport width)
			@ (self
					revealDistanceFrom: aBounds top
					to: aBounds bottom
					within: aViewport height).
	aPosition := aViewport scrollPosition.
	aTarget := (aPosition - aDistance max: aViewport scrollMinimum)
			min: aViewport scrollMaximum.
	aDelta := (aViewport canScrollHorizontally
			ifTrue: [ aTarget x - aPosition x ]
			ifFalse: [ 0 ])
			@ (aViewport canScrollVertically
					ifTrue: [ aTarget y - aPosition y ]
					ifFalse: [ 0 ]).
	aDelta isZero ifTrue: [ ^ self ].

	aWish smooth
		ifTrue: [ itemRevealAnimating := true.
			aViewport scrollFlinger
				smoothScrollBy: aDelta
				during: 100 milliSeconds
				with: BlDecelerateInterpolator default ]
		ifFalse: [ aViewport scrollBy: aDelta negated ]
]
