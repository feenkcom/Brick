Class {
	#name : #BrGlamorousColumnedListSelectableRowElementStencilBuilder,
	#superclass : #BrColumnedListRowElementStencilBuilder,
	#category : #'Brick-List - Support'
}

{ #category : #'api - instantiation' }
BrGlamorousColumnedListSelectableRowElementStencilBuilder >> buildDefault [
	^ super buildDefault
		addAptitude: BrGlamorousListItemAptitude
]
