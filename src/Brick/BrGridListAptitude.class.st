Class {
	#name : #BrGridListAptitude,
	#superclass : #BrAptitude,
	#traits : 'TBrListElementReveal',
	#classTraits : 'TBrListElementReveal classTrait',
	#instVars : [
		'items',
		'itemElements',
		'listElement',
		'scrollableElement',
		'itemStencilBuilder',
		'selection'
	],
	#category : #'Brick-List - Aptitudes'
}

{ #category : #accessing }
BrGridListAptitude >> columnCount: aNumber [
	listElement layoutDo: [ :l | l columnCount: aNumber ]
]

{ #category : #initialization }
BrGridListAptitude >> initialize [
	super initialize.

	items := #().
	itemElements := #().
	selection := BlSelection empty.

	listElement := BlElement new.
	listElement layout: (BlGridLayout horizontal columnCount: 2).
	listElement
		constraintsDo: [ :c | 
			c horizontal matchParent.
			c vertical fitContent ].

	scrollableElement := BlScrollableElement new.
	scrollableElement
		constraintsDo: [ :c | 
			c horizontal matchParent.
			c vertical matchParent ].
	scrollableElement addChild: listElement as: #list.

	self add: (BrLayoutResizerAptitude new inherit: scrollableElement).
	scrollableElement
		addAptitude: (BrLayoutResizerAptitude new hInherit: listElement).

	self itemStencilBuilder: BrSimpleListRowStencilBuilder new.
	self addChangeAddChildAs: #(content scrollable) with: [ scrollableElement ].
	self installItemRevealHandlers
]

{ #category : #initialization }
BrGridListAptitude >> initializeListeners [
	super initializeListeners.
	self
		when: BrItemsProviderItemsChangedEvent
		do: [ :anEvent | self onModelItemsChanged: anEvent ].
	self
		when: BrSelectionChanged
		do: [ :anEvent | self onSelectionChanged: anEvent indices ].
	self
		when: BrIndexedScrollWish
		do: [ :aWish | self onScrollToItem: aWish ]
]

{ #category : #accessing }
BrGridListAptitude >> itemRevealViewport [
	^ scrollableElement
]

{ #category : #accessing }
BrGridListAptitude >> itemStencilBuilder: aStencilBuilder [
	"aStencilBuilder is expected to be a subclass of BrListRowStencil or a valuable"
	itemStencilBuilder := aStencilBuilder asStencilBuilder: BrListRowStencilBuilder.

	self updateList
]

{ #category : #accessing }
BrGridListAptitude >> listElement [
	^ listElement
]

{ #category : #'event handling' }
BrGridListAptitude >> onModelItemsChanged: anEvent [

	items := anEvent viewModel items.
	self updateList
]

{ #category : #hooks }
BrGridListAptitude >> onSelectionChanged: aCollectionOfIndices [
	selection := BlCompositeSelection fromIndices: aCollectionOfIndices.
	self updateSelection
]

{ #category : #accessing }
BrGridListAptitude >> revealItemElementAt: anIndex [
	^ itemElements at: anIndex ifAbsent: [ nil ]
]

{ #category : #updating }
BrGridListAptitude >> updateList [
	self cancelItemReveal.
	listElement removeChildren.

	itemElements := items
			withIndexCollect: [ :eachItem :eachIndex | 
				(itemStencilBuilder
					rowValue: eachItem;
					rowIndex: eachIndex;
					listElement: self listElement;
					build) asElement ].

	listElement addChildren: itemElements
]

{ #category : #updating }
BrGridListAptitude >> updateSelection [
	"itemElements withIndexDo: [ :eachItemElement :eachIndex |
		(selection contains: eachIndex)
			ifTrue: [ eachItemElement effect: (BlOverlayAboveEffect new paint: (Color gray alpha: 0.15)) ]
			ifFalse: [ eachItemElement effect: BlNullEffect new ] ]"
]
