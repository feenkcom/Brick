Class {
	#name : #BrColumnedMultiListDataSource,
	#superclass : #BrColumnedListDataSource,
	#category : #'Brick-List - Support'
}

{ #category : #accessing }
BrColumnedMultiListDataSource >> initialize [
	super initialize.

	clickToSelectHandler := BrListMultiClickSelectHandler new
]
