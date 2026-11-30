Class {
	#name : #BrGlamorousLabelTheme,
	#superclass : #BlSubTheme,
	#instVars : [
		'defaultTextForeground',
		'metadataTextForeground',
		'summaryTextForeground',
		'navigationTextForeground'
	],
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #testing }
BrGlamorousLabelTheme class >> isAbstract [
	^ self == BrGlamorousLabelTheme
]

{ #category : #accessing }
BrGlamorousLabelTheme >> defaultTextFont [
	^ BlThemeableFont
		font: (constants at: #defaultTextFont ifAbsent: [ self newDefaultTextFont ])
		source: [ :aTheme | aTheme label defaultTextFont ]
		forTheme: self theme
]

{ #category : #accessing }
BrGlamorousLabelTheme >> defaultTextFont: aFont [
	self constantAt: #defaultTextFont put: aFont.
	self theme themeModified
]

{ #category : #accessing }
BrGlamorousLabelTheme >> defaultTextForeground [
	^ defaultTextForeground
]

{ #category : #initialization }
BrGlamorousLabelTheme >> initializeConstants [
	super initializeConstants.
	self constantAt: #defaultTextFont put: self newDefaultTextFont
]

{ #category : #initialization }
BrGlamorousLabelTheme >> initializeThemeable [
	super initializeThemeable.

	defaultTextForeground := self
			color: [ :aTheme | aTheme label constantAt: #defaultTextForeground ]
			source: [ :aTheme | aTheme label defaultTextForeground ].

	metadataTextForeground := self
			color: [ :aTheme | aTheme label constantAt: #metadataTextForeground ]
			source: [ :aTheme | aTheme label metadataTextForeground ].

	summaryTextForeground := self
			color: [ :aTheme | aTheme label constantAt: #summaryTextForeground ]
			source: [ :aTheme | aTheme label summaryTextForeground ].

	navigationTextForeground := self
			color: [ :aTheme | aTheme label constantAt: #navigationTextForeground ]
			source: [ :aTheme | aTheme label navigationTextForeground ]
]

{ #category : #accessing }
BrGlamorousLabelTheme >> metadataTextForeground [
	^ metadataTextForeground
]

{ #category : #accessing }
BrGlamorousLabelTheme >> navigationTextForeground [
	^ navigationTextForeground
]

{ #category : #initialization }
BrGlamorousLabelTheme >> newDefaultTextFont [
	^ BlThemeableFont
		fontFamily: 'Source Sans Pro'
		fontSize: BlFont defaultFontSize
]

{ #category : #accessing }
BrGlamorousLabelTheme >> summaryTextForeground [
	^ summaryTextForeground
]
