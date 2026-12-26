Class {
	#name : #BrItemsProviderItemsAddedEvent,
	#superclass : #BrListModelItemsAddedEvent,
	#instVars : [
		'originatingItemsProvider'
	],
	#category : #'Brick-List - Events'
}

{ #category : #testing }
BrItemsProviderItemsAddedEvent >> isFromItemsProvider: anItemsProvider [
	^ originatingItemsProvider == anItemsProvider
]

{ #category : #accessing }
BrItemsProviderItemsAddedEvent >> originatingItemsProvider: anItemsProvider [
	originatingItemsProvider := anItemsProvider
]
