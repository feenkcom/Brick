Class {
	#name : #BrGlamorousScrollbarThumbAptitude,
	#superclass : #BrStyleCommonAptitude,
	#category : #'Brick-Scrollbar - Look'
}

{ #category : #private }
BrGlamorousScrollbarThumbAptitude class >> animateThumb: aThumb toThickness: aThickness [
	| previous native bar horizontal resizer current animation |
	previous := aThumb userData
			removeKey: #brScrollbarThicknessAnimation
			ifAbsent: [ nil ].
	previous
		ifNotNil: [ previous target dequeueTask: previous.
			previous stopIfRunning ].
	native := aThumb parent ifNil: [ ^ self ].
	bar := native parent ifNil: [ ^ self ].
	horizontal := native isKindOf: BlHorizontalScrollbarElement.
	resizer := horizontal
			ifTrue: [ aThumb constraints vertical resizer ]
			ifFalse: [ aThumb constraints horizontal resizer ].
	current := resizer isExact
			ifTrue: [ resizer size ]
			ifFalse: [ self defaultThickness ].
	current = aThickness ifTrue: [ ^ self ].
	animation := BlNumberTransition new
			from: current;
			to: aThickness;
			duration: self hoverTransitionDuration;
			onStepDo: [ :aValue | 
				aThumb parent == native
					ifTrue: [ aThumb
							constraintsDo: [ :constraints | 
								horizontal
									ifTrue: [ constraints vertical exact: aValue ]
									ifFalse: [ constraints horizontal exact: aValue ] ] ] ];
			onFinishedDo: [ aThumb userData
					at: #brScrollbarThicknessAnimation
					ifPresent: [ :active | 
						active == animation
							ifTrue: [ aThumb userData removeKey: #brScrollbarThicknessAnimation ] ] ];
			yourself.
	aThumb userData at: #brScrollbarThicknessAnimation put: animation.
	bar addAnimation: animation
]

{ #category : #styling }
BrGlamorousScrollbarThumbAptitude class >> defaultThickness [
	^ 6
]

{ #category : #styling }
BrGlamorousScrollbarThumbAptitude class >> hoverThicknessAptitude [
	^ BrStyleCommonAptitude new
		hovered: [ :aStyle | 
			aStyle
				do: [ :aThumb | self animateThumb: aThumb toThickness: self defaultThickness + 4 ]
				after: [ :aThumb | self animateThumb: aThumb toThickness: self defaultThickness ] ]
]

{ #category : #styling }
BrGlamorousScrollbarThumbAptitude class >> hoverTransitionDuration [
	^ 120 milliSeconds
]

{ #category : #initialization }
BrGlamorousScrollbarThumbAptitude >> initialize [
	super initialize.
	self default: [ :aStyle | aStyle geometry: BlStadiumGeometry new ].
	self
		add: (BrScrollbarOrientationAptitude new
				horizontal: [ :aStyle | 
					aStyle
						vExact: self class defaultThickness;
						hMatchParent ];
				vertical: [ :aStyle | 
					aStyle
						hExact: self class defaultThickness;
						vMatchParent ])
]
