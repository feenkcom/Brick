Class {
	#name : #GtBlocSubThemeEditorElementExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #private }
GtBlocSubThemeEditorElementExamples >> assertStatusColor: aColor forExpander: anExpander [
	| aStatus aMainBar aTheme |
	aStatus := anExpander parent childNamed: #'theme-editor--property-status'.
	aMainBar := (anExpander childNamed: #sidebar) children first
			childNamed: #mainBar.
	aTheme := anExpander theme.
	self assert: aStatus parent == anExpander parent.
	self assert: aStatus positionInSpace x < anExpander positionInSpace x.
	self
		assert: (aStatus background paint color blocResolveColorForTheme: aTheme)
		equals: (aColor blocResolveColorForTheme: aTheme).
	self
		assert: (aMainBar background paint color blocResolveColorForTheme: aTheme)
		equals: (aTheme button fadedBackgroundColor blocResolveColorForTheme: aTheme)
]

{ #category : #examples }
GtBlocSubThemeEditorElementExamples >> darkStatusEditorWithExpandedErrorRow [
	<gtExample>
	<return: #BlScripter>
	| aScripter anEditor aProperty anAddedExpander |
	aScripter := self darkStatusEditorWithSeparateIndicators.
	anEditor := aScripter element.
	aProperty := GtBlocThemeProperty new
			subThemeName: #status;
			definingSubThemeClass: anEditor subThemeModel subThemeClass;
			propertyName: #unassignedExampleColor;
			propertyValue: Color blue;
			valueAssignments: #();
			constantAssignments: #();
			neighbourConstantAssignments: #();
			propertyGetters: #();
			yourself.
	anEditor
		onPropertyAdded: (GtBlocSubThemePropertyAdded new themeProperty: aProperty).
	aScripter pulseUntilReady.
	anAddedExpander := anEditor children last children second.
	self assert: anAddedExpander isExpanded.
	self
		assertStatusColor: anEditor theme status errorBackgroundColor
		forExpander: anAddedExpander.
	^ aScripter
]

{ #category : #examples }
GtBlocSubThemeEditorElementExamples >> darkStatusEditorWithSeparateIndicators [
	<gtExample>
	<return: #BlScripter>
	| aTheme aModel aProperty anEditor aScripter aHeader anExpander |
	aTheme := BrGlamorousDarkTheme new.
	aModel := GtBlocSubThemeModel new subTheme: aTheme status name: #status.
	aProperty := aModel themeProperties
			detect: [ :each | each propertyName = #neutralBackgroundColor ].	"Simulate a missing assignment in the neighboring theme."
	aModel
		replaceThemeProperty: aProperty
		with: (aProperty copy
				privateSetNeighbourConstantAssignments: #();
				yourself).
	anEditor := GtBlocSubThemeEditorElement new
			theme: aTheme;
			background: aTheme default backdropBackground;
			subThemeModel: aModel subTheme: aTheme status;
			yourself.
	aScripter := BlScripter new
			extent: 560 @ 640;
			element: anEditor.
	aHeader := anEditor
			allChildrenBreadthFirstDetect: [ :anElement | 
				anElement id asSymbol = #'theme-editor--value-header'
					and: [ anElement children first text asString = 'neutralBackgroundColor' ] ]
			ifFound: #yourself
			ifNone: [ self error: 'Missing neutral background property header' ].
	anExpander := aHeader
			allParentsDetect: [ :anElement | anElement isKindOf: BrExpander ]
			ifFound: #yourself
			ifNone: [ self error: 'Missing property expander' ].
	self assert: anExpander isCollapsed.
	self
		assertStatusColor: aTheme status failureBackgroundColor
		forExpander: anExpander.
	^ aScripter
]
