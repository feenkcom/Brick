Class {
	#name : #GtBrickThemePreviewColorEditorExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #examples }
GtBrickThemePreviewColorEditorExamples >> darkPaletteSwatches [
	<gtExample>
	<return: #BrVerticalPane>
	| aModel aTheme aDefaultModel aSubThemeEditor aPane |
	aModel := self darkThemeModelWithRegisteredSubThemes.
	aTheme := aModel theme.
	aDefaultModel := aModel subThemeModels
			detect: [ :each | each subThemeName = #default ].
	aSubThemeEditor := GtBrickThemePreviewSubThemeEditorElement new
			subThemeModel: aDefaultModel
			subTheme: aTheme default.
	aPane := BrVerticalPane new
			hExact: 370;
			vFitContent.
	#(distinctTenStrongColors distinctTenLightColors)
		do: [ :aRole | 
			| aProperty aHeader theSwatchColors |
			aProperty := (aDefaultModel themeProperties
					detect: [ :each | each propertyName = aRole ]) valueType.
			aHeader := aSubThemeEditor createProtoHeaderForProperty: aProperty.
			theSwatchColors := aHeader children asArray allButFirst
					collect: [ :aSwatch | aSwatch background paint color rawColor ].
			self assert: theSwatchColors size equals: 10.
			self
				assert: theSwatchColors
				equals: (aTheme default constantAt: aRole) asArray.
			aPane addChild: aHeader ].
	^ aPane
]

{ #category : #examples }
GtBrickThemePreviewColorEditorExamples >> darkRoleSwatchAfterRuntimeEdit [
	<gtExample>
	<return: #BlScripter>
	| aTheme aModel aSubThemeEditor aProperty aKey aHeader anOriginalColor anEditedColor anInitialGeneration aScripter |
	aTheme := BrGlamorousDarkTheme new.
	aModel := GtBlocSubThemeModel new subTheme: aTheme default name: #default.
	aSubThemeEditor := GtBrickThemePreviewSubThemeEditorElement new
			subThemeModel: aModel
			subTheme: aTheme default.
	aProperty := (aModel themeProperties
			detect: [ :each | each propertyName = #darkBorderColor ]) valueType.
	aKey := aSubThemeEditor runtimeColorKeyForProperty: aProperty.
	self assert: aKey equals: #strongBorderColor.

	aHeader := aSubThemeEditor createProtoHeaderForProperty: aProperty.
	anOriginalColor := aTheme default constantAt: aKey.
	anEditedColor := Color magenta alpha: 128 / 255.
	anInitialGeneration := aTheme generation.
	self
		assert: aHeader children second background paint color rawColor
		equals: anOriginalColor.
	aScripter := BlScripter new element: aHeader.

	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Reject an invalid hex color';
				block: [ self
						assert: (aSubThemeEditor applyRuntimeColorHex: '#zzzzzz' toConstant: aKey)
						equals: false.
					self assert: aTheme generation equals: anInitialGeneration.
					self assert: (aTheme default constantAt: aKey) equals: anOriginalColor ] ].
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Apply a hex color with alpha';
				block: [ self
						assert: (aSubThemeEditor applyRuntimeColorHex: ' #ff00ff80 ' toConstant: aKey).
					self assert: aTheme generation equals: anInitialGeneration + 1.
					self assert: (aTheme default constantAt: aKey) equals: anEditedColor ] ].
	aScripter
		checkStep: [ :aStep | 
			aStep
				label: 'Check that the original swatch shows the edited color';
				value: [ :anElement | anElement children second background paint color rawColor ]
					equals: anEditedColor ].
	^ aScripter
]

{ #category : #examples }
GtBrickThemePreviewColorEditorExamples >> darkThemeModelWithRegisteredSubThemes [
	<gtExample>
	<return: #GtBrickThemePreviewThemeModel>
	| aTheme aModel anAdditionalSubTheme aLabelCount |
	aTheme := BrGlamorousDarkTheme new.
	anAdditionalSubTheme := BrGlamorousLabelDarkTheme new.
	aTheme subThemeAt: #additionalLabel put: anAdditionalSubTheme.
	aTheme subThemeAt: #labelAlias put: aTheme label.
	aModel := GtBrickThemePreviewThemeModel theme: aTheme.

	self
		assert: (aModel subThemeModels collect: [ :each | each subThemeName asSymbol ]) asSet
		equals: #(link status default editor button item header label columnedList markup diffElement additionalLabel)
				asSet.
	aLabelCount := aModel subThemesAndModels
			count: [ :each | each key == aTheme label ].
	self assert: aLabelCount equals: 1.
	self
		assert: (aModel subThemesAndModels
				anySatisfy: [ :each | each key == anAdditionalSubTheme ]).

	{#columnedList -> #headerBackgroundColor.
		#markup -> #foreground.
		#diffElement -> #borderColor}
		do: [ :aRole | 
			| aSubThemeModel aProperty |
			aSubThemeModel := aModel subThemeModels
					detect: [ :each | each subThemeName = aRole key ].
			aProperty := aSubThemeModel themeProperties
					detect: [ :each | each propertyName = aRole value ].
			self assert: aProperty propertyValue isColor ].
	^ aModel
]

{ #category : #examples }
GtBrickThemePreviewColorEditorExamples >> freshDarkPreviewThemeWithRuntimeEdits [
	<gtExample>
	<return: #BrGlamorousDarkTheme>
	| aTheme aModel aDefaultModel aDiffModel anUneditedColor aFirstPreview aSecondPreview |
	aTheme := BrGlamorousDarkTheme new.
	aModel := GtBrickThemePreviewThemeModel theme: aTheme.
	aDefaultModel := aModel subThemeModels
			detect: [ :each | each subThemeName = #default ].
	aDiffModel := aModel subThemeModels
			detect: [ :each | each subThemeName = #diffElement ].
	anUneditedColor := aTheme default constantAt: #appBackground.

	aTheme default constantAt: #appBackground put: Color magenta.
	aDefaultModel changeConstantNamed: #contentBackground to: Color cyan.
	aDiffModel changeConstantNamed: #borderColor to: Color orange.
	aFirstPreview := aModel newThemeForPreview.
	aSecondPreview := aModel newThemeForPreview.

	self assert: aFirstPreview ~~ aTheme.
	self assert: aFirstPreview ~~ aSecondPreview.
	{aFirstPreview.
		aSecondPreview}
		do: [ :aPreview | 
			self assert: aPreview default contentBackground rawColor equals: Color cyan.
			self assert: aPreview diffElement borderColor rawColor equals: Color orange.
			self assert: aPreview default appBackground rawColor equals: anUneditedColor.
			self assert: aPreview generation equals: 1 ].
	^ aSecondPreview
]
