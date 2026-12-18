Class {
	#name : #BrIndexedScrollWish,
	#superclass : #BrScrollWish,
	#instVars : [
		'index',
		'offset'
	],
	#category : #'Brick-Scrollable - Events'
}

{ #category : #testing }
BrIndexedScrollWish class >> isAbstract [
	^ self == BrIndexedScrollWish
]

{ #category : #testing }
BrIndexedScrollWish >> hasOffset [
	<return: #Boolean>
	^ offset ~= BlInfiniteLinearLayout invalidOffset
]

{ #category : #testing }
BrIndexedScrollWish >> hasSnapStrategy [
	^ self snapStrategy isNone not
]

{ #category : #accessing }
BrIndexedScrollWish >> index [
	^ index
]

{ #category : #accessing }
BrIndexedScrollWish >> index: anObject [
	index := anObject
]

{ #category : #initialization }
BrIndexedScrollWish >> initialize [
	super initialize.
	offset := BlInfiniteLinearLayout invalidOffset
]

{ #category : #accessing }
BrIndexedScrollWish >> offset [
	^ offset
]

{ #category : #accessing }
BrIndexedScrollWish >> offset: anObject [
	offset := anObject
]

{ #category : #scrolling }
BrIndexedScrollWish >> scrollIn: anInfiniteElement [
	self hasOffset
		ifTrue: [ ^ anInfiniteElement scrollToPosition: self index offset: self offset ].
	^ self scrollWithoutOffsetIn: anInfiniteElement
]

{ #category : #scrolling }
BrIndexedScrollWish >> scrollWithoutOffsetIn: anInfiniteElement [
	^ self subclassResponsibility
]

{ #category : #accessing }
BrIndexedScrollWish >> snapStrategy [
	^ self subclassResponsibility
]
