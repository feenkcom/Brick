Class {
	#name : #BrGlamorousLabelLightTheme,
	#superclass : #BrGlamorousLabelTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #initialization }
BrGlamorousLabelLightTheme >> initializeConstants [
	super initializeConstants.
	self
		constantAt: #defaultTextFont
		put: (BlFont new
				familyName: 'Source Sans Pro';
				fontSize: 14;
				yourself).

	self constantAt: #defaultTextForeground put: self theme colors primaryTextColor.
	self
		constantAt: #metadataTextForeground
		put: self theme colors secondaryTextColor.
	self
		constantAt: #summaryTextForeground
		put: self theme colors secondaryTextColor.
	self
		constantAt: #navigationTextForeground
		put: self theme colors sidebarTextColor
]
