Class {
	#name : #BrGlamorousStatusTheme,
	#superclass : #BlSubTheme,
	#instVars : [
		'successBackgroundColor',
		'successBorderColor',
		'neutralBackgroundColor',
		'errorBorderColor',
		'errorBackgroundColor',
		'failureBorderColor',
		'paleErrorBackgroundColor',
		'failureBackgroundColor',
		'changesBackgroundColor',
		'neutralBorderColor',
		'errorTextForeground',
		'successTextForeground',
		'notificationBadgeBackground',
		'notificationBadgeForeground',
		'notExecutedBackgroundColor',
		'incompleteBackgroundColor',
		'activityBackgroundColor',
		'failureTextForeground'
	],
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #testing }
BrGlamorousStatusTheme class >> isAbstract [
	^ self == BrGlamorousStatusTheme
]

{ #category : #accessing }
BrGlamorousStatusTheme >> activityBackgroundColor [
	activityBackgroundColor ifNil: [ self refreshThemeable ].
	^ activityBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> changesBackgroundColor [
	^ changesBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> changesBackgroundColor: aColor [
	self
		constantAt: #changesBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> errorBackgroundColor [
	^ errorBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> errorBackgroundColor: aColor [
	self
		constantAt: #errorBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> errorBorderColor [
	^ errorBorderColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> errorBorderColor: aColor [
	self
		constantAt: #errorBorderColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> errorTextForeground [
	^ errorTextForeground
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureBackgroundColor [
	^ failureBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureBackgroundColor: aColor [
	self
		constantAt: #failureBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureBorderColor [
	^ failureBorderColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureBorderColor: aColor [
	self
		constantAt: #failureBorderColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureTextForeground [
	failureTextForeground ifNil: [ self refreshThemeable ].
	^ failureTextForeground
]

{ #category : #accessing }
BrGlamorousStatusTheme >> failureTextForeground: aColor [
	self
		constantAt: #failureTextForeground
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable.
]

{ #category : #accessing }
BrGlamorousStatusTheme >> incompleteBackgroundColor [
	incompleteBackgroundColor ifNil: [ self refreshThemeable ].
	^ incompleteBackgroundColor
]

{ #category : #initialization }
BrGlamorousStatusTheme >> initializeThemeable [
	super initializeThemeable.
	activityBackgroundColor := self
			color: [ :aTheme | aTheme status constantAtOrDefault: #activityBackgroundColor ]
			source: [ :aTheme | aTheme status activityBackgroundColor ].
	successBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #successBackgroundColor ]
			source: [ :aTheme | aTheme status successBackgroundColor ].
	successBorderColor := self
			color: [ :aTheme | aTheme status constantAt: #successBorderColor ]
			source: [ :aTheme | aTheme status successBorderColor ].
	neutralBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #neutralBackgroundColor ]
			source: [ :aTheme | aTheme status neutralBackgroundColor ].
	(constants includesKey: #incompleteBackgroundColor)
		ifTrue: [ incompleteBackgroundColor := self
					color: [ :aTheme | aTheme status constantAt: #incompleteBackgroundColor ]
					source: [ :aTheme | aTheme status incompleteBackgroundColor ] ].
	(constants includesKey: #neutralBorderColor)
		ifTrue: [ neutralBorderColor := self
					color: [ :aTheme | aTheme status constantAt: #neutralBorderColor ]
					source: [ :aTheme | aTheme status neutralBorderColor ] ].
	errorBorderColor := self
			color: [ :aTheme | aTheme status constantAt: #errorBorderColor ]
			source: [ :aTheme | aTheme status errorBorderColor ].
	errorBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #errorBackgroundColor ]
			source: [ :aTheme | aTheme status errorBackgroundColor ].
	failureBorderColor := self
			color: [ :aTheme | aTheme status constantAt: #failureBorderColor ]
			source: [ :aTheme | aTheme status failureBorderColor ].
	paleErrorBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #paleErrorBackgroundColor ]
			source: [ :aTheme | aTheme status paleErrorBackgroundColor ].
	(constants includesKey: #notExecutedBackgroundColor)
		ifTrue: [ notExecutedBackgroundColor := self
					color: [ :aTheme | aTheme status constantAt: #notExecutedBackgroundColor ]
					source: [ :aTheme | aTheme status notExecutedBackgroundColor ] ].
	failureBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #failureBackgroundColor ]
			source: [ :aTheme | aTheme status failureBackgroundColor ].
	failureTextForeground := self
			color: [ :aTheme | aTheme status constantAtOrDefault: #failureTextForeground ]
			source: [ :aTheme | aTheme status failureTextForeground ].
	changesBackgroundColor := self
			color: [ :aTheme | aTheme status constantAt: #changesBackgroundColor ]
			source: [ :aTheme | aTheme status changesBackgroundColor ].
	errorTextForeground := self
			color: [ :aTheme | aTheme status constantAt: #errorTextForeground ]
			source: [ :aTheme | aTheme status errorTextForeground ].
	successTextForeground := self
			color: [ :aTheme | aTheme status constantAt: #successTextForeground ]
			source: [ :aTheme | aTheme status successTextForeground ].
	(constants includesKey: #notificationBadgeBackground)
		ifTrue: [ notificationBadgeBackground := self
					color: [ :aTheme | aTheme status constantAt: #notificationBadgeBackground ]
					source: [ :aTheme | aTheme status notificationBadgeBackground ].
			notificationBadgeForeground := self
					color: [ :aTheme | aTheme status constantAt: #notificationBadgeForeground ]
					source: [ :aTheme | aTheme status notificationBadgeForeground ] ]
]

{ #category : #accessing }
BrGlamorousStatusTheme >> neutralBackgroundColor [
	^ neutralBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> neutralBackgroundColor: aColor [
	self
		constantAt: #neutralBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> neutralBorderColor [
	neutralBorderColor
		ifNil: [ self refreshThemeable.
			neutralBorderColor
				ifNil: [ self
						neutralBorderColor: (self theme class new status constantAt: #neutralBorderColor) ] ].
	^ neutralBorderColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> neutralBorderColor: aColor [
	self
		constantAt: #neutralBorderColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> notExecutedBackgroundColor [
	notExecutedBackgroundColor ifNil: [ self refreshThemeable ].
	^ notExecutedBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> notificationBadgeBackground [
	notificationBadgeBackground ifNil: [ self refreshThemeable ].
	^ notificationBadgeBackground
]

{ #category : #accessing }
BrGlamorousStatusTheme >> notificationBadgeForeground [
	notificationBadgeForeground ifNil: [ self refreshThemeable ].
	^ notificationBadgeForeground
]

{ #category : #accessing }
BrGlamorousStatusTheme >> paleErrorBackgroundColor [
	^ paleErrorBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> paleErrorBackgroundColor: aColor [
	self
		constantAt: #paleErrorBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> successBackgroundColor [
	^ successBackgroundColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> successBackgroundColor: aColor [
	self
		constantAt: #successBackgroundColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> successBorderColor [
	^ successBorderColor
]

{ #category : #accessing }
BrGlamorousStatusTheme >> successBorderColor: aColor [
	self
		constantAt: #successBorderColor
		put: (aColor blocResolveColorForTheme: self theme).
	self initializeThemeable
]

{ #category : #accessing }
BrGlamorousStatusTheme >> successTextForeground [
	^ successTextForeground
]
