Class {
	#name : #BrGlamorousStatusLightTheme,
	#superclass : #BrGlamorousStatusTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousStatusLightTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #activityBackgroundColor put: BrAntColors blue3.

	self constantAt: #successBackgroundColor put: BrAntColors green3.
	self constantAt: #successBorderColor put: BrAntColors green6.
	self constantAt: #successTextForeground put: BrAntColors green7.

	self constantAt: #neutralBackgroundColor put: BrAntColors gray3.
	self constantAt: #neutralBorderColor put: BrAntColors gray6.

	self constantAt: #errorBackgroundColor put: BrAntColors red3.
	self constantAt: #errorBorderColor put: BrAntColors red6.
	self constantAt: #errorTextForeground put: BrAntColors red7.

	self constantAt: #failureBackgroundColor put: BrAntColors gold3.
	self constantAt: #failureBorderColor put: BrAntColors gold6.
	self constantAt: #failureTextForeground put: BrAntColors gold7.

	self constantAt: #incompleteBackgroundColor put: BrAntColors gray5.
	self constantAt: #notExecutedBackgroundColor put: BrAntColors gray2.

	self constantAt: #paleErrorBackgroundColor put: BrAntColors red1.

	self constantAt: #changesBackgroundColor put: BrAntColors gold3.

	self constantAt: #notificationBadgeBackground put: Color orange.
	self constantAt: #notificationBadgeForeground put: BrAntColors gray12
]
