Class {
	#name : #BrGroupedListHeaderDataBinderRequest,
	#superclass : #BrRequest,
	#category : #'Brick-List - Events'
}

{ #category : #initialization }
BrGroupedListHeaderDataBinderRequest >> responseClass [
	^ BrGroupedListHeaderDataBinderChangedEvent
]
