Class {
	#name : #GtBrickThemePreviewScenesExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #asserting }
GtBrickThemePreviewScenesExamples >> assertSpotterIn: aScripter withTheme: aTheme [
	| someElements aContentColor |
	self assert: aScripter root theme == aTheme.
	self assert: aScripter element theme == aTheme.
	aContentColor := aTheme default contentBackground
			blocResolveColorForTheme: aTheme.
	someElements := aScripter root withAllChildrenBreadthFirst.
	{BrMenuSteppedElement.
		GtStreamingSpotterHeaderElement.
		GtStreamingSpotterBreadcrumb}
		do: [ :anElementClass | 
			| anElement |
			anElement := someElements
					detect: [ :each | each isKindOf: anElementClass ]
					ifNone: [ nil ].
			self assert: anElement isNotNil.
			self assert: anElement theme == aTheme.
			self
				assert: (anElement background paint color blocResolveColorForTheme: aTheme)
				equals: aContentColor ]
]

{ #category : #examples }
GtBrickThemePreviewScenesExamples >> darkSceneSelectors [
	<gtExample>
	<return: #OrderedCollection>
	| someSelectors |
	someSelectors := GtBrickThemePreviewScenes new
			selectorsForThemeClass: BrGlamorousDarkTheme.
	self assert: someSelectors asArray equals: someSelectors sorted asArray.
	self assert: (someSelectors includes: #worldCoderColors).
	self assert: (someSelectors includes: #methodCoderPrintResultColors).
	self assert: (someSelectors includes: #worldSpotterColors).
	self
		assert: (someSelectors includes: #focusLepiterTextSnippetWithCustomFocusedShadowColor).
	self assert: (someSelectors includes: #themeableColorRoles) not.
	self assert: (someSelectors includes: #derivedThemeableColors) not.
	^ someSelectors
]

{ #category : #examples }
GtBrickThemePreviewScenesExamples >> lightSceneSelectors [
	<gtExample>
	<return: #OrderedCollection>
	| aProvider someSelectors |
	aProvider := GtBrickThemePreviewScenes new.
	someSelectors := aProvider selectorsForThemeClass: BrGlamorousLightTheme.
	self assert: someSelectors asArray equals: someSelectors sorted asArray.
	self assert: (someSelectors includes: #worldCoderColors).
	self assert: (someSelectors includes: #methodCoderPrintResultColors).
	self assert: (someSelectors includes: #worldSpotterColors).
	self
		assert: (someSelectors includes: #focusLepiterTextSnippetWithCustomFocusedShadowColor)
				not.
	self assert: (aProvider selectorsForThemeClass: BlTheme) isEmpty.
	^ someSelectors
]

{ #category : #examples }
GtBrickThemePreviewScenesExamples >> refreshedWorldSpotterWithEditedDarkTheme [
	<gtExample>
	<return: #BlScripter>
	| anOriginalScripter aTheme aScripter |
	anOriginalScripter := self worldSpotterWithEditedDarkTheme.
	aTheme := BrGlamorousDarkTheme new.
	aTheme header secondaryBackgroundColor: Color cyan.
	aTheme default
		constantAt: #contentBackground
		put: (Color
				r: 0.10
				g: 0.20
				b: 0.18).
	aTheme themeModified.
	aScripter := GtBrickThemePreviewScenes new
			scripterForSelector: #worldSpotterColors
			theme: aTheme.
	self assert: aScripter ~~ anOriginalScripter.
	self assert: aScripter root ~~ anOriginalScripter root.
	self assert: aScripter root theme ~~ anOriginalScripter root theme.
	self assertSpotterIn: aScripter withTheme: aTheme.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewScenesExamples >> worldSpotterWithEditedDarkTheme [
	<gtExample>
	<return: #BlScripter>
	| aDefaultTheme aTheme aScripter |
	aDefaultTheme := BlTheme default.
	aTheme := BrGlamorousDarkTheme new.
	aTheme header secondaryBackgroundColor: Color magenta.
	aTheme default
		constantAt: #contentBackground
		put: (Color
				r: 0.14
				g: 0.12
				b: 0.20).
	aTheme themeModified.
	aScripter := GtBrickThemePreviewScenes new
			scripterForSelector: #worldSpotterColors
			theme: aTheme.
	self assertSpotterIn: aScripter withTheme: aTheme.
	self assert: BlTheme default == aDefaultTheme.
	^ aScripter
]
