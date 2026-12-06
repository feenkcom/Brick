Class {
	#name : #BrGlamorousStatusLightTheme,
	#superclass : #BrGlamorousStatusTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousStatusLightTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #successBackgroundColor
		put: BrGlamorousColors successBackgroundColor.
	self constantAt: #successBorderColor put: BrGlamorousColors successBorderColor.
	self
		constantAt: #neutralBackgroundColor
		put: BrGlamorousColors neutralBackgroundColor.
	self constantAt: #incompleteBackgroundColor put: (Color black alpha: 0.25).
	self constantAt: #neutralBorderColor put: BrAntColors gray6.
	self constantAt: #errorBorderColor put: BrGlamorousColors errorBorderColor.
	self
		constantAt: #errorBackgroundColor
		put: BrGlamorousColors errorBackgroundColor.
	self constantAt: #failureBorderColor put: BrGlamorousColors failureBorderColor.
	self
		constantAt: #paleErrorBackgroundColor
		put: BrGlamorousColors paleErrorBackgroundColor.
	self constantAt: #notExecutedBackgroundColor put: BrAntColors gold1.
	self
		constantAt: #failureBackgroundColor
		put: BrGlamorousColors failureBackgroundColor.
	self
		constantAt: #changesBackgroundColor
		put: BrGlamorousColors failureBackgroundColor.
	self constantAt: #errorTextForeground put: BrAntColors red7.
	self constantAt: #successTextForeground put: BrAntColors green7.
	self constantAt: #notificationBadgeBackground put: Color orange.
	self constantAt: #notificationBadgeForeground put: BrAntColors gray12
]
