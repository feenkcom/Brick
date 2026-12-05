Class {
	#name : #BrGlamorousLinkTheme,
	#superclass : #BlSubTheme,
	#instVars : [
		'color',
		'errorColor',
		'hoveredColor',
		'hoveredErrorColor'
	],
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #testing }
BrGlamorousLinkTheme class >> isAbstract [
	^ self == BrGlamorousLinkTheme
]

{ #category : #accessing }
BrGlamorousLinkTheme >> color [
	^ color
]

{ #category : #accessing }
BrGlamorousLinkTheme >> color: aColor [
	self constantAt: #color put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousLinkTheme >> errorColor [
	^ errorColor
]

{ #category : #accessing }
BrGlamorousLinkTheme >> errorColor: aColor [
	self constantAt: #errorColor put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousLinkTheme >> hoveredColor [
	^ hoveredColor
]

{ #category : #accessing }
BrGlamorousLinkTheme >> hoveredColor: aColor [
	self
		constantAt: #hoveredColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousLinkTheme >> hoveredErrorColor [
	^ hoveredErrorColor
]

{ #category : #accessing }
BrGlamorousLinkTheme >> hoveredErrorColor: aColor [
	self
		constantAt: #hoveredErrorColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #initialization }
BrGlamorousLinkTheme >> initializeThemeable [
	super initializeThemeable.
	color := self
			color: [ :aTheme | aTheme link constantAt: #color ]
			source: [ :aTheme | aTheme link color ].
	errorColor := self
			color: [ :aTheme | aTheme link constantAt: #errorColor ]
			source: [ :aTheme | aTheme link errorColor ].
	hoveredColor := self
			color: [ :aTheme | aTheme link constantAtOrDefault: #hoveredColor ]
			source: [ :aTheme | aTheme link hoveredColor ].
	hoveredErrorColor := self
			color: [ :aTheme | aTheme link constantAtOrDefault: #hoveredErrorColor ]
			source: [ :aTheme | aTheme link hoveredErrorColor ]
]
