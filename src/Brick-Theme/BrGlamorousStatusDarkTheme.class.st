Class {
	#name : #BrGlamorousStatusDarkTheme,
	#superclass : #BrGlamorousStatusTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousStatusDarkTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #activityBackgroundColor put: BrAntColors blue7.

	self constantAt: #successBackgroundColor put: BrAntColors darkGreen4.
	self constantAt: #successBorderColor put: BrAntColors darkGreen5.
	self constantAt: #successTextForeground put: BrAntColors darkGreen6.

	self constantAt: #neutralBackgroundColor put: BrAntColors gray7.
	self constantAt: #neutralBorderColor put: BrAntColors gray5.

	self constantAt: #errorBackgroundColor put: BrAntColors darkRed4.
	self constantAt: #errorBorderColor put: BrAntColors red6.
	self constantAt: #errorTextForeground put: BrAntColors red3.

	self constantAt: #failureBackgroundColor put: BrAntColors yellow7.
	self constantAt: #failureBorderColor put: BrAntColors yellow4.
	self constantAt: #failureTextForeground put: BrAntColors yellow4.

	self constantAt: #paleErrorBackgroundColor put: BrAntColors darkRed3.

	self constantAt: #incompleteBackgroundColor put: BrAntColors gray5.
	self constantAt: #notExecutedBackgroundColor put: BrAntColors gray6.

	self constantAt: #changesBackgroundColor put: BrAntColors orange4.

	self constantAt: #notificationBadgeBackground put: BrAntColors gold6.
	self constantAt: #notificationBadgeForeground put: BrAntColors gray1
]
