Class {
	#name : #GtBlocThemeConstantPlacementFixture,
	#superclass : #BlSubTheme,
	#instVars : [
		'placementColor'
	],
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #testing }
GtBlocThemeConstantPlacementFixture class >> isAbstract [
	^ self == GtBlocThemeConstantPlacementFixture
]

{ #category : #'fixture initialization' }
GtBlocThemeConstantPlacementFixture >> initializeConstants [
	super initializeConstants.
	self constantAt: #fixtureUntouched put: '112233'.
	self constantAt: #placementColor put: '00AA88'
]

{ #category : #initialization }
GtBlocThemeConstantPlacementFixture >> initializeThemeable [
	super initializeThemeable.
	placementColor := self
			color: [ :aTheme | Color fromHexString: (self constantAt: #placementColor) ]
			source: [ :aTheme | aTheme columnedList placementColor ]
]

{ #category : #accessing }
GtBlocThemeConstantPlacementFixture >> placementColor [
	^ placementColor
]
