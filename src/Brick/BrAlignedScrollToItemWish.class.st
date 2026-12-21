Class {
	#name : #BrAlignedScrollToItemWish,
	#superclass : #BrIndexedScrollWish,
	#instVars : [
		'snapStrategy'
	],
	#category : #'Brick-Scrollable - Events'
}

{ #category : #initialization }
BrAlignedScrollToItemWish >> initialize [
	super initialize.
	snapStrategy := BlInfiniteSnapStrategy any
]

{ #category : #scrolling }
BrAlignedScrollToItemWish >> scrollWithoutOffsetIn: anInfiniteElement [
	self hasSnapStrategy
		ifTrue: [ ^ anInfiniteElement
				scrollToPosition: self index
				snap: self snapStrategy
				smooth: self smooth ].
	^ self smooth
		ifTrue: [ anInfiniteElement smoothScrollToPosition: self index ]
		ifFalse: [ anInfiniteElement scrollToPosition: self index ]
]

{ #category : #accessing }
BrAlignedScrollToItemWish >> snapStrategy [
	^ snapStrategy
]

{ #category : #accessing }
BrAlignedScrollToItemWish >> snapStrategy: aSnapStrategy [
	aSnapStrategy
		ifNil: [ self error: 'Pass BlInfiniteSnapStrategy none to omit explicit alignment' ].
	snapStrategy := aSnapStrategy
]
