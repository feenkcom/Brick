Class {
	#name : #BrScrollToItemWish,
	#superclass : #BrScrollWish,
	#instVars : [
		'index',
		'offset',
		'snapState'
	],
	#category : #'Brick-Scrollable - Events'
}

{ #category : #testing }
BrScrollToItemWish >> hasOffset [
	<return: #Boolean>
	
	^ offset ~= BlInfiniteLinearLayout invalidOffset
]

{ #category : #testing }
BrScrollToItemWish >> hasSnapState [
	^ self snapState isNone not
]

{ #category : #accessing }
BrScrollToItemWish >> index [
	^ index
]

{ #category : #accessing }
BrScrollToItemWish >> index: anObject [
	index := anObject
]

{ #category : #initialization }
BrScrollToItemWish >> initialize [
	super initialize.
	offset := BlInfiniteLinearLayout invalidOffset.
	snapState := BlInfiniteSnapState none
]

{ #category : #accessing }
BrScrollToItemWish >> offset [
	^ offset
]

{ #category : #accessing }
BrScrollToItemWish >> offset: anObject [
	offset := anObject
]

{ #category : #accessing }
BrScrollToItemWish >> snapState [
	^ snapState ifNil: [ snapState := BlInfiniteSnapState none ]
]

{ #category : #accessing }
BrScrollToItemWish >> snapState: aSnapState [
	aSnapState
		ifNil: [ self error: 'Pass BlInfiniteSnapState none to use default scrolling' ].
	snapState := aSnapState
]
