Class {
	#name : #BrGroupedListHeaderElementStencilRequest,
	#superclass : #BrRequest,
	#category : #'Brick-List - Events'
}

{ #category : #initialization }
BrGroupedListHeaderElementStencilRequest >> responseClass [
	^ BrGroupedListHeaderElementStencilChangedEvent
]
