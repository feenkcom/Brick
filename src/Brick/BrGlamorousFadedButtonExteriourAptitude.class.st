Class {
	#name : #BrGlamorousFadedButtonExteriourAptitude,
	#superclass : #BrLazyStyleCommonAptitude,
	#category : #'Brick-Button - Support'
}

{ #category : #accessing }
BrGlamorousFadedButtonExteriourAptitude >> initialize [
	super initialize.
	self
		default: [ :aStyle :aTheme | aStyle background: aTheme button fadedBackgroundColor ];
		hovered: [ :aStyle :aTheme | aStyle background: aTheme button hoveredFadedBackgroundColor ];
		pressed: [ :aStyle :aTheme | aStyle background: aTheme button pressedFadedBackgroundColor ];
		selected: [ :aStyle :aTheme | aStyle background: aTheme button focusedFadedBackgroundColor ]
]
