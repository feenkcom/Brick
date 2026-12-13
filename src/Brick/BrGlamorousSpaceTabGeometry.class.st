Class {
	#name : #BrGlamorousSpaceTabGeometry,
	#superclass : #BlElementVectorGeometry,
	#instVars : [
		'topRadius',
		'bottomRadius'
	],
	#category : #'Brick-Tabs - Support'
}

{ #category : #'instance creation' }
BrGlamorousSpaceTabGeometry class >> new [
	^ self topRadius: 0 bottomRadius: 0
]

{ #category : #'instance creation' }
BrGlamorousSpaceTabGeometry class >> topRadius: aTopRadius bottomRadius: aBottomRadius [
	^ self basicNew
		initialize;
		initializeTopRadius: aTopRadius bottomRadius: aBottomRadius;
		yourself
]

{ #category : #accessing }
BrGlamorousSpaceTabGeometry >> bottomRadius [
	^ bottomRadius
]

{ #category : #geometry }
BrGlamorousSpaceTabGeometry >> buildPathOnSpartaCanvas: aCanvas [
	| aWidth aHeight aTop aBottom aQuarterTurn |
	aWidth := self extent x.
	aHeight := self extent y.
	aTop := self effectiveTopRadius.
	aBottom := self effectiveBottomRadius.
	aQuarterTurn := Float pi / 2.0.
	^ aCanvas path
		absolute;
		moveTo: aTop @ 0;
		lineTo: (aWidth - aTop) @ 0;
		cwArcTo: aWidth @ aTop angle: aQuarterTurn;
		lineTo: aWidth @ (aHeight - aBottom);
		ccwArcTo: (aWidth + aBottom) @ aHeight angle: aQuarterTurn;
		lineTo: aBottom negated @ aHeight;
		ccwArcTo: 0 @ (aHeight - aBottom) angle: aQuarterTurn;
		lineTo: 0 @ aTop;
		cwArcTo: aTop @ 0 angle: aQuarterTurn;
		close;
		build
]

{ #category : #geometry }
BrGlamorousSpaceTabGeometry >> containsPoint: aPoint in: aBlElement [
	| aRadius aDistanceFromSide |
	((0 @ 0 extent: self extent) containsPoint: aPoint) ifFalse: [ ^ false ].
	aRadius := self effectiveTopRadius.
	aPoint y >= aRadius ifTrue: [ ^ true ].
	aDistanceFromSide := aPoint x min: self extent x - aPoint x.
	aDistanceFromSide >= aRadius ifTrue: [ ^ true ].
	^ (aRadius - aDistanceFromSide) squared + (aRadius - aPoint y) squared
		<= aRadius squared
]

{ #category : #private }
BrGlamorousSpaceTabGeometry >> effectiveBottomRadius [
	self extent x isZero ifTrue: [ ^ 0 ].
	^ self bottomRadius min: self extent y - self effectiveTopRadius
]

{ #category : #private }
BrGlamorousSpaceTabGeometry >> effectiveTopRadius [
	^ (self topRadius min: self extent x / 2.0) min: self extent y
]

{ #category : #geometry }
BrGlamorousSpaceTabGeometry >> geometryBounds: aBounds [
	| anOverhang |
	anOverhang := self effectiveBottomRadius.
	^ aBounds
		origin: anOverhang negated @ 0
		corner: (self extent x + anOverhang) @ self extent y
]

{ #category : #initialization }
BrGlamorousSpaceTabGeometry >> initializeTopRadius: aTopRadius bottomRadius: aBottomRadius [
	self assert: [ topRadius isNil ] description: [ 'Corner radii are immutable' ].
	self
		assert: [ aTopRadius >= 0 and: [ aBottomRadius >= 0 ] ]
		description: [ 'Corner radii must be non-negative' ].
	topRadius := aTopRadius.
	bottomRadius := aBottomRadius
]

{ #category : #geometry }
BrGlamorousSpaceTabGeometry >> matchExtent: aPoint [
	self extent: aPoint
]

{ #category : #accessing }
BrGlamorousSpaceTabGeometry >> topRadius [
	^ topRadius
]
