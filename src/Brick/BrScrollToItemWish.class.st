Class {
	#name : #BrScrollToItemWish,
	#superclass : #BrIndexedScrollWish,
	#category : #'Brick-Scrollable - Events'
}

{ #category : #scrolling }
BrScrollToItemWish >> scrollWithoutOffsetIn: anInfiniteElement [
	^ self smooth
		ifTrue: [ anInfiniteElement
				scrollToPosition: self index
				snap: self snapStrategy
				smooth: true ]
		ifFalse: [ anInfiniteElement scrollToPosition: self index ]
]

{ #category : #accessing }
BrScrollToItemWish >> snapStrategy [
	^ BlInfiniteSnapStrategy any
]
