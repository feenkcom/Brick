Class {
	#name : #BrScrollbar,
	#superclass : #BlElement,
	#traits : 'TBrLayoutResizable',
	#classTraits : 'TBrLayoutResizable classTrait',
	#category : #'Brick-Scrollbar - UI'
}

{ #category : #'api - scrollbar' }
BrScrollbar >> beHorizontal [
	self states addState: BrScrollbarOrientationState horizontal
]

{ #category : #'api - scrollbar' }
BrScrollbar >> beVertical [
	self states addState: BrScrollbarOrientationState vertical
]

{ #category : #initialization }
BrScrollbar >> initialize [
	super initialize.

	self viewModel: BrScrollbarModel new.

	self
		vLocal;
		hLocal.

	self beVertical.
	self beInSeparateCompositionLayer.
	self
		addEventFilter: (BlEventHandler
				on: BlDragStartEvent
				do: [ :anEvent | 
					anEvent primaryButtonPressed
						ifTrue: [ self states
								addState: BlElementState hovered;
								addState: BlElementState pressed ] ]).
	self
		when: BlMouseLeaveEvent
			do: [ self states removeState: BlElementState pressed ];
		when: BlDragEndEvent
			do: [ :anEvent | 
				(self boundsInLocal containsPoint: anEvent localPosition)
					ifFalse: [ self states removeState: BlElementState hovered ] ]
]

{ #category : #'api - scrollbar' }
BrScrollbar >> scrollable: aTBlScrollable [
	self viewModel scrollableElement: aTBlScrollable
]

{ #category : #'api - scrollbar' }
BrScrollbar >> thumb: aStencil [
	self viewModel thumbStencil: aStencil
]

{ #category : #'api - scrollbar' }
BrScrollbar >> track: aStencil [
	self viewModel trackStencil: aStencil
]
