Class {
	#name : #BrGlamorousTabAptitude,
	#superclass : #BrTabAptitude,
	#instVars : [
		'bar'
	],
	#category : #'Brick-Tabs - Look'
}

{ #category : #initialization }
BrGlamorousTabAptitude >> initialize [
	super initialize.
	self add: BrGlamorousLabelAptitude.
	self add: BrGlamorousTabActionbarAptitude new.

	bar := BlElement new
			visibility: BlVisibility hidden;
			constraintsDo: [ :c | 
				c ignoreByLayout.
				c ignored vertical alignBottom.
				c vertical exact: 2.
				c horizontal matchParent ].
	self
		add: (BrStyleCommonAptitude new
				default: [ :aStyle | 
					aStyle
						padding: (BlInsets
								top: 10
								left: 12
								bottom: 10
								right: 12) ]).
	self
		add: (BrLazyStyleCommonAptitude new
				@ bar;
				default: [ :aStyle | aStyle hidden ];
				when: BlElementState deselected & BlElementState hovered
					style: [ :aStyle :aTheme | 
						aStyle
							visible;
							background: aTheme button hoveredFadedBackgroundColor ];
				selected: [ :aStyle :aTheme | 
					aStyle
						visible;
						background: aTheme button selectedFadedBackgroundColor ]).
	self addChangeAddChildAs: #(content bar) with: [ bar ]
]
