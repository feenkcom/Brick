Trait {
	#name : #TBrSelectionReveal,
	#category : #'Brick-Scrollable - UI'
}

{ #category : #scrolling }
TBrSelectionReveal >> revealIndex: anIndex smooth: shouldAnimate [
	self
		scrollToIndex: anIndex
		snap: BlInfiniteSnapStrategy any
		smooth: shouldAnimate
]

{ #category : #navigation }
TBrSelectionReveal >> selectAndRevealUsing: aSelectionBlock dueTo: aShortcutEvent [
	self
		selectAndRevealUsing: aSelectionBlock
		smooth: aShortcutEvent isRepeated not
]

{ #category : #navigation }
TBrSelectionReveal >> selectAndRevealUsing: aSelectionBlock smooth: shouldAnimate [
	| thePreviousIndices |
	thePreviousIndices := self selectedIndices.
	aSelectionBlock value: self.
	self selectedIndices
		ifNotEmpty: [ :theIndices | 
			(theIndices size = 1 and: [ theIndices ~= thePreviousIndices ])
				ifTrue: [ self revealIndex: theIndices first smooth: shouldAnimate ] ]
]
