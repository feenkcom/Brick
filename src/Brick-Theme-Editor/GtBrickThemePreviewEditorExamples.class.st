Class {
	#name : #GtBrickThemePreviewEditorExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #private }
GtBrickThemePreviewEditorExamples >> clickRefreshIn: aScripter [
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Refresh the selected scene';
				id: #'brick-theme-preview-refresh' ].
	aScripter pulseUntilReady
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> colorPaneIn: aScripter [
	^ aScripter element childNamed: #'brick-theme-preview-colors'
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> expandNeutralBackgroundRowIn: aColorPane [
	| aHeader |
	aHeader := aColorPane
			allChildrenBreadthFirstDetect: [ :anElement | 
				anElement id asSymbol = #'theme-editor--value-header'
					and: [ anElement children first text asString = 'neutralBackgroundColor' ] ]
			ifFound: #yourself
			ifNone: [ self error: 'The neutral background color row is missing' ].
	^ aHeader
		allParentsDetect: [ :anElement | anElement isKindOf: BrExpander ]
		ifFound: [ :anExpander | 
			anExpander expand.
			anExpander ]
		ifNone: [ self error: 'The color row expander is missing' ]
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> previewRootIn: aScripter [
	| aPreviewPane |
	aPreviewPane := aScripter element childNamed: #'brick-theme-preview-scene'.
	^ aPreviewPane children first contentElement previewedElement
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> printedResultIn: aRoot [
	^ aRoot childWithId: GtCoderPrintStringElementId
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> selectedSceneIn: aScripter [
	^ (aScripter element childNamed: #'brick-theme-preview-picker') label asString
]

{ #category : #private }
GtBrickThemePreviewEditorExamples >> themeEditorShowingPrintResult [
	| aScripter |
	aScripter := self themeEditorWithInitialScene.
	aScripter element selectScene: #methodCoderPrintResultColors.
	aScripter pulseUntilReady.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithInitialScene [
	<gtExample>
	<return: #BlScripter>
	| anEditor aScripter aRoot aScenePane |
	anEditor := (BrGlamorousDarkTheme gtThemePreviewEditorFor: GtPhlowView empty)
			asElement.
	self assert: (anEditor isKindOf: GtBrickThemePreviewEditorElement).
	aScripter := BlScripter new
			extent: 1460 @ 950;
			element: anEditor.
	aRoot := self previewRootIn: aScripter.
	self assert: aRoot theme class equals: BrGlamorousDarkTheme.
	self
		assert: (self selectedSceneIn: aScripter)
		equals: 'methodCoderPrintResultColors'.
	self assert: (self printedResultIn: aRoot) isFocused.
	self assert: (self colorPaneIn: aScripter) children notEmpty.
	aScenePane := anEditor childNamed: #'brick-theme-preview-scene'.
	self assert: (aScenePane effect isKindOf: BlGaussianShadowEffect).
	self
		assert: (aScenePane children first contentElement effect
				isKindOf: BlGaussianShadowEffect).
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithOpenScenePicker [
	<gtExample>
	<return: #BlScripter>
	| aScripter aPicker aHandle aMenu aContainer someLabels |
	aScripter := self themeEditorWithInitialScene.
	aPicker := aScripter element childNamed: #'brick-theme-preview-picker'.
	self assert: aPicker border isVisible.

	aScripter menuStep
		openDropdownWithId: #'brick-theme-preview-picker';
		play.
	aHandle := aScripter root childWithId: #'brick-theme-preview-picker-handle'.
	aMenu := (aScripter root query // BrMenuItemsListElement) anyOne.
	someLabels := aMenu menuModel items
			collect: [ :anItem | anItem gtItemLabel asString ].
	self assert: someLabels asArray equals: someLabels sorted asArray.
	aContainer := aHandle parent.
	self assert: aHandle extent equals: aPicker extent.
	self assert: aHandle border isVisible not.
	self assert: aContainer == aMenu parent.
	self assert: aContainer border isVisible.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithReexecutedScene [
	<gtExample>
	<return: #BlScripter>
	| aScripter aPreviousRoot aPreviousResult |
	aScripter := self themeEditorShowingPrintResult.
	aPreviousRoot := self previewRootIn: aScripter.
	aPreviousResult := self printedResultIn: aPreviousRoot.
	2
		timesRepeat: [ | aNewRoot aNewResult |
			aPreviousResult removeFromParent.
			self
				assert: (aPreviousRoot
						childWithId: GtCoderPrintStringElementId
						ifFound: [ :anElement | false ]
						ifNone: [ true ]).
			self clickRefreshIn: aScripter.
			aNewRoot := self previewRootIn: aScripter.
			aNewResult := self printedResultIn: aNewRoot.
			self assert: aNewRoot ~~ aPreviousRoot.
			self assert: aNewRoot theme ~~ aPreviousRoot theme.
			self assert: aNewResult ~~ aPreviousResult.
			self
				assert: (self selectedSceneIn: aScripter)
				equals: 'methodCoderPrintResultColors'.
			aPreviousRoot := aNewRoot.
			aPreviousResult := aNewResult ].
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithRefreshedColor [
	<gtExample>
	<return: #BlScripter>
	| aScripter aColorPane aColorRow aPreviousRoot aNewColor |
	aScripter := self themeEditorShowingPrintResult.
	aColorPane := self colorPaneIn: aScripter.
	aPreviousRoot := self previewRootIn: aScripter.
	aNewColor := Color fromHexString: '00AA88'.

	aColorRow := self expandNeutralBackgroundRowIn: aColorPane.
	aScripter pulseUntilReady.
	(aColorPane childNamed: #'theme-preview--color-hex') text: '#00AA88'.
	aScripter
		clickStep: [ :aStep | 
			aStep
				label: 'Apply the edited color to the theme';
				id: #'theme-preview--apply-color' ].
	self assert: (self previewRootIn: aScripter) == aPreviousRoot.

	2
		timesRepeat: [ | aNewRoot aResult |
			self clickRefreshIn: aScripter.
			aNewRoot := self previewRootIn: aScripter.
			aResult := self printedResultIn: aNewRoot.
			self assert: aNewRoot theme ~~ aPreviousRoot theme.
			self
				assert: (aResult background paint color blocResolveColorForTheme: aResult theme)
				equals: aNewColor.
			aPreviousRoot := aNewRoot ].
	self assert: (self colorPaneIn: aScripter) == aColorPane.
	self assert: aColorRow isExpanded.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithResampledClassDefaults [
	<gtExample>
	<return: #BlScripter>
	| aScripter aPreviousRoot aPreviousTheme aDefaultColor aNewRoot aResult |
	aScripter := self themeEditorShowingPrintResult.
	aPreviousRoot := self previewRootIn: aScripter.
	aPreviousTheme := aPreviousRoot theme.
	aDefaultColor := BrGlamorousDarkTheme new status neutralBackgroundColor
			rawColor.

	aPreviousTheme status neutralBackgroundColor: Color magenta.
	aPreviousTheme themeModified.
	self
		assert: aPreviousTheme status neutralBackgroundColor rawColor
		equals: Color magenta.

	self clickRefreshIn: aScripter.
	aNewRoot := self previewRootIn: aScripter.
	aResult := self printedResultIn: aNewRoot.
	self assert: aNewRoot theme ~~ aPreviousTheme.
	self
		assert: (aResult background paint color blocResolveColorForTheme: aResult theme)
		equals: aDefaultColor.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithResizedScenePicker [
	<gtExample>
	<return: #BlScripter>
	| aScripter aMenu |
	aScripter := self themeEditorWithOpenScenePicker.
	aMenu := (aScripter root query // BrMenuItemsListElement) anyOne.
	self assert: aMenu height equals: 320.

	aScripter mouseMoveOver
		onSpaceRoot;
		// BrMenuItemsListElement;
		/ BrResizer;
		@ [ :aResizer | aResizer location isKindOf: BrResizerBottomLocation ];
		play.
	aScripter mouseDown play.
	aScripter mouseMove
		by: 0 @ 60;
		play.
	aScripter mouseUp play.
	self assert: aMenu height equals: 380.
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewEditorExamples >> themeEditorWithSceneSelectedFromPicker [
	<gtExample>
	<return: #BlScripter>
	| aScripter anInitialRoot aSelectedRoot |
	aScripter := self themeEditorWithInitialScene.
	anInitialRoot := self previewRootIn: aScripter.
	aScripter menuStep
		openDropdownWithId: #'brick-theme-preview-picker';
		play.
	aScripter menuStep
		clickMenuItemWithId: #'brick-theme-preview-item--baselinePackageExpanderBackground';
		assertClosedMenuContainer;
		onMenuContainer;
		play.
	aScripter pulseUntilReady.
	aSelectedRoot := self previewRootIn: aScripter.
	self
		assert: (self selectedSceneIn: aScripter)
		equals: 'baselinePackageExpanderBackground'.
	self assert: aSelectedRoot ~~ anInitialRoot.
	self
		assert: (aSelectedRoot
				allChildrenBreadthFirstSelect: [ :anElement | anElement isKindOf: GtPharoPackageCoderElement ])
				notEmpty.
	^ aScripter
]
