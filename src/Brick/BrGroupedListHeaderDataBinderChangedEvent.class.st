Class {
	#name : #BrGroupedListHeaderDataBinderChangedEvent,
	#superclass : #BlEvent,
	#instVars : [
		'headerDataBinder'
	],
	#category : #'Brick-List - Events'
}

{ #category : #accessing }
BrGroupedListHeaderDataBinderChangedEvent >> headerDataBinder [
	^ headerDataBinder
]

{ #category : #accessing }
BrGroupedListHeaderDataBinderChangedEvent >> headerDataBinder: anObject [
	headerDataBinder := anObject
]
