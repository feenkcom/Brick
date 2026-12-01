"
Stable descending ordering of domain items by a column comparator.
"
Class {
	#name : #BrColumnSortedDescendingState,
	#superclass : #BrColumnSortState,
	#category : #'Brick-List - Models'
}

{ #category : #headers }
BrColumnSortedDescendingState >> iconElement [
	^ BrGlamorousVectorIcons down asElement
		background: BrGlamorousColors defaultButtonTextColor
]

{ #category : #testing }
BrColumnSortedDescendingState >> isDescending [
	^ true
]

{ #category : #sorting }
BrColumnSortedDescendingState >> ordersAscending: ascending descending: descending [
	^ descending
]

{ #category : #transitions }
BrColumnSortedDescendingState >> reversed [
	^ BrColumnSortedAscendingState new column: column
]
