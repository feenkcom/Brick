Class {
	#name : #BrGlamorousFadedButtonWithLabelAptitude,
	#superclass : #BrAptitude,
	#category : #'Brick-Button - Aptitude'
}

{ #category : #initialization }
BrGlamorousFadedButtonWithLabelAptitude >> initialize [
	super initialize.
	self
		addAll: {BrGlamorousFadedButtonExteriourAptitude new.
				BrGlamorousLabelAptitude new
					defaultFont: self theme button defaultTextFont;
					foreground: self theme label defaultTextForeground;
					yourself.
				BrLazyStyleCommonAptitude new
					default: [ :aStyle | 
						aStyle
							hFitContent;
							vFitContent;
							padding: (BlInsets all: 5);
							geometry: (BlRoundedRectangleGeometry cornerRadius: 4) ]}
]
