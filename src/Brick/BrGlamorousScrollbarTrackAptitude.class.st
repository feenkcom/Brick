Class {
	#name : #BrGlamorousScrollbarTrackAptitude,
	#superclass : #BrStyleCommonAptitude,
	#category : #'Brick-Scrollbar - Look'
}

{ #category : #styling }
BrGlamorousScrollbarTrackAptitude class >> hoverVisibilityAptitude [
	^ BrStyleCommonAptitude new
		default: [ :aStyle | aStyle visibility: BlVisibility hidden ];
		hovered: [ :aStyle | aStyle visibility: BlVisibility visible ]
]

{ #category : #initialization }
BrGlamorousScrollbarTrackAptitude >> initialize [
	super initialize.

	self
		add:
			(BrScrollbarOrientationAptitude new
				horizontal: [ :aStyle | 
					aStyle
						vExact: 1;
						hMatchParent.
					aStyle
						do:
							[ :anElement | anElement constraintsDo: [ :c | c frame vertical alignCenter ] ]
						after: [  ] ];
				vertical: [ :aStyle | 
					aStyle
						vMatchParent;
						hExact: 1.
					aStyle
						do:
							[ :anElement | anElement constraintsDo: [ :c | c frame horizontal alignCenter ] ]
						after: [  ] ])
]
