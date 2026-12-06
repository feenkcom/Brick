Class {
	#name : #BrGlamorousLightTheme,
	#superclass : #BrGlamorousTheme,
	#category : #'Brick-Theme-Glamorous'
}

{ #category : #'as yet unclassified' }
BrGlamorousLightTheme class >> canBeDefault [
	^ true
]

{ #category : #'as yet unclassified' }
BrGlamorousLightTheme >> initialize [
	super initialize.

	colors := BrGlamorousLightThemeColors theme: self.

	link := BrGlamorousLinkLightTheme theme: self.
	link initializeThemeable.

	status := BrGlamorousStatusLightTheme theme: self.
	status initializeThemeable.

	default := BrGlamorousDefaultLightTheme theme: self.
	default initializeThemeable.

	editor := BrGlamorousEditorLightTheme theme: self.
	editor initializeThemeable.

	button := BrGlamorousButtonLightTheme theme: self.
	button initializeThemeable.

	item := BrGlamorousItemLightTheme theme: self.
	item initializeThemeable.

	header := BrGlamorousHeaderLightTheme theme: self.
	header initializeThemeable.

	label := BrGlamorousLabelLightTheme theme: self.
	label initializeThemeable
]

{ #category : #'instance creation' }
BrGlamorousLightTheme >> newColumnedListTheme [
	^ BrColumnedListLightTheme theme: self
]

{ #category : #initialization }
BrGlamorousLightTheme >> newMarkupTheme [
	^ BrGlamorousMarkupLightTheme theme: self
]
