Class {
	#name : #BrGlamorousLabelFontExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Examples'
}

{ #category : #support }
BrGlamorousLabelFontExamples >> assertFont: aFont family: aFamily size: aSize [
	| anActualSize |
	self assert: aFont familyName equals: aFamily.
	anActualSize := aFont fontSize value.
	self
		assert: (anActualSize - aSize) abs < 0.001
		description: [ 'Expected ' , aSize printString , 'pt, got ' , anActualSize printString , 'pt' ]
]

{ #category : #support }
BrGlamorousLabelFontExamples >> assertFontOf: aLabel family: aFamily size: aSize [
	self
		assertFont: (self fontOf: aLabel)
		family: aFamily
		size: aSize
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> buttonLabelsUseSmallRegularFont [
	<gtExample>
	<return: #BrHorizontalPane>
	| aTheme aPane |
	aTheme := BrGlamorousDarkTheme new.
	aPane := BrHorizontalPane new
			fitContent;
			theme: aTheme;
			background: aTheme default contentBackground;
			padding: (BlInsets all: 10);
			cellSpacing: 10;
			yourself.
	{BrGlamorousButtonWithLabelAptitude.
		BrGlamorousButtonWithIconAndLabelAptitude.
		BrGlamorousButtonWithLabelAndIconAptitude.
		BrGlamorousFadedButtonWithLabelAptitude}
		do: [ :anAptitude | 
			aPane
				addChild: (BrButton new
						aptitude: anAptitude;
						icon: BrGlamorousVectorIcons accept;
						label: 'Apply';
						yourself) ].
	aPane children
		do: [ :aButton | 
			| aLabel aFont |
			aLabel := aButton children detect: [ :each | each isKindOf: BlTextElement ].
			aFont := self fontOfText: aLabel text inTheme: aLabel theme.
			self
				assertFont: aFont
				family: 'Source Sans Pro'
				size: 12.
			self assert: aFont fontWeight value equals: 400 ].
	^ aPane
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> defaultFontAcceptsPlainFontAndThemeRole [
	<gtExample>
	<return: #BlScripter>
	| aFont aTheme aPlainLabel aThemedLabel aParent aScripter |
	aFont := BlFont new
			familyName: 'Source Code Pro';
			fontSize: 24;
			yourself.
	aTheme := BrGlamorousLightTheme new.
	aTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 24).
	aPlainLabel := self newLabel.
	aThemedLabel := self newLabel.
	aPlainLabel aptitude defaultFont: aFont.
	aThemedLabel aptitude defaultFont: aTheme label defaultTextFont.
	aParent := BrVerticalPane new
			size: 600 @ 160;
			theme: aTheme;
			addChild: aPlainLabel;
			addChild: aThemedLabel;
			yourself.
	aScripter := BlScripter new element: aParent.
	self
		assertFontOf: aPlainLabel
		family: 'Source Code Pro'
		size: 24.
	self
		assertFontOf: aThemedLabel
		family: 'Source Code Pro'
		size: 24.
	self
		assert: aPlainLabel aptitude label extent
		equals: aThemedLabel aptitude label extent.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Change the active theme font';
				block: [ aTheme label
						defaultTextFont: (BlThemeableFont fontFamily: 'Source Sans Pro' fontSize: 32) ] ].
	self
		assertFontOf: aPlainLabel
		family: 'Source Code Pro'
		size: 24.
	self
		assertFontOf: aThemedLabel
		family: 'Source Sans Pro'
		size: 32.
	^ aScripter
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> defaultFontComponentPrecedence [
	<gtExample>
	<return: #BlText>
	| aFont aTheme aText aReversedText |
	aFont := BlFont new
			familyName: 'Source Code Pro';
			fontSize: 24;
			yourself.
	aTheme := BrGlamorousLightTheme new.
	aText := 'Font defaults' asRopedText.
	aText defaultFont: aFont.
	aText defaultFontName: 'Source Sans Pro'.
	self
		assertFont: (self fontOfText: aText inTheme: aTheme)
		family: 'Source Sans Pro'
		size: 24.
	aText defaultFontSize: 17.
	aReversedText := 'Font defaults in reverse order' asRopedText.
	aReversedText
		defaultFontSize: 17;
		defaultFontName: 'Source Sans Pro';
		defaultFont: aFont.
	{aText.
		aReversedText}
		do: [ :each | 
			self
				assertFont: (self fontOfText: each inTheme: aTheme)
				family: 'Source Sans Pro'
				size: 17 ].
	aText fontSize: (BlValueWithUnit em: 1.5).
	self
		assertFont: (self fontOfText: aText inTheme: aTheme)
		family: 'Source Sans Pro'
		size: 25.5.
	aText
		fontName: 'Source Code Pro';
		fontSize: 21.
	self
		assertFont: (self fontOfText: aText inTheme: aTheme)
		family: 'Source Code Pro'
		size: 21.
	^ aText
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> defaultFontResolvesForExistingThemes [
	<gtExample>
	<return: #Array>
	| aSubThemes |
	aSubThemes := {BrGlamorousLightTheme new.
			BrGlamorousDarkTheme new}
			flatCollect: [ :aTheme | 
				{aTheme label.
					aTheme button} ].
	aSubThemes
		do: [ :aSubTheme | 
			| aConstants aPreviousConstants aFont aDefaultSize |
			aDefaultSize := aSubTheme defaultTextFont fontSize.
			aConstants := aSubTheme instVarNamed: 'constants'.
			aConstants removeKey: #defaultTextFont.
			aPreviousConstants := aConstants copy.
			aFont := aSubTheme defaultTextFont.
			self assert: aFont fontFamily equals: 'Source Sans Pro'.
			self assert: aFont fontSize equals: aDefaultSize.
			self assert: (aSubTheme instVarNamed: 'constants') == aConstants.
			self assert: aConstants equals: aPreviousConstants ].
	^ aSubThemes
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> defaultFontSurvivesTextReplacement [
	<gtExample>
	<return: #BlScripter>
	| aTheme aTextElement aParent aScripter |
	aTheme := BrGlamorousLightTheme new.
	aTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 24).
	aTextElement := BlAttributedTextElement new
			text: 'Original text' asRopedText;
			defaultFont: aTheme label defaultTextFont;
			yourself.
	aTextElement properties fontSizeEm: 0.5.
	aParent := BrVerticalPane new
			size: 600 @ 160;
			theme: aTheme;
			addChild: aTextElement;
			yourself.
	aScripter := BlScripter new element: aParent.
	self
		assertFont: (self fontOfText: aTextElement text inTheme: aTextElement theme)
		family: 'Source Code Pro'
		size: 12.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Replace the text';
				block: [ aTextElement text: 'Replacement text' asRopedText ] ].
	self
		assertFont: (self fontOfText: aTextElement text inTheme: aTextElement theme)
		family: 'Source Code Pro'
		size: 12.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Change the active theme font';
				block: [ aTheme label
						defaultTextFont: (BlThemeableFont fontFamily: 'Source Sans Pro' fontSize: 32) ] ].
	self
		assertFont: (self fontOfText: aTextElement text inTheme: aTextElement theme)
		family: 'Source Sans Pro'
		size: 16.
	^ aScripter
]

{ #category : #support }
BrGlamorousLabelFontExamples >> fontOf: aLabel [
	| aTextElement |
	aTextElement := aLabel aptitude label.
	^ self fontOfText: aTextElement text inTheme: aTextElement theme
]

{ #category : #support }
BrGlamorousLabelFontExamples >> fontOfText: aText inTheme: aTheme [
	| aBuilder |
	aBuilder := BlTextFontAndStyleBuilder new.
	aText iterator nextSpan attributes
		do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aBuilder theme: aTheme ].
	^ aBuilder font
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> labelFontSizePrecedence [
	<gtExample>
	<return: #BlScripter>
	| aLabel aReferenceLabel aParent aTheme aScripter aReferenceSize |
	aLabel := self newLabel
			beSmallSize;
			yourself.
	aReferenceLabel := BrLabel new
			aptitude: BrGlamorousTextLabelAptitude;
			text: 'Reference';
			beSmallSize;
			yourself.
	aTheme := BrGlamorousLightTheme new.
	aTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 24).
	aParent := BrVerticalPane new
			size: 600 @ 160;
			theme: aTheme;
			addChild: aLabel;
			addChild: aReferenceLabel;
			yourself.
	aScripter := BlScripter new element: aParent.
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 24 * 0.85.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Scale the space font';
				block: [ :aPane | aPane space fontSizeScale: 1.25 ] ].
	aReferenceSize := (self fontOf: aReferenceLabel) fontSize value.
	self assert: aReferenceSize > (BlFont defaultFontSize * 0.85).
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: aReferenceSize * 24 / BlFont defaultFontSize.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Set an inherited point size';
				block: [ :aPane | aPane properties fontSizePt: 20 ] ].
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 20 * 0.85.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Set an explicit text size';
				block: [ aLabel aptitude fontSize: 19 ] ].
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 19.
	^ aScripter
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> labelsUseTheirThemeDefaultFont [
	<gtExample>
	<return: #BlScripter>
	| aTheme aContainer aScripter aLabels |
	aTheme := BrGlamorousDarkTheme new.
	aTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 24).
	aContainer := BrVerticalPane new
			size: 500 @ 250;
			theme: aTheme;
			yourself.
	aLabels := {BrGlamorousLabelAptitude.
			BrGlamorousShrinkingLabelAptitude}
			collect: [ :anAptitudeClass | 
				| aLabel |
				aLabel := BrLabel new
						aptitude: anAptitudeClass;
						text: 'Short text';
						size: 320 @ 80;
						yourself.
				aContainer addChild: aLabel.
				aLabel ].
	aScripter := BlScripter new element: aContainer.
	aLabels
		do: [ :aLabel | 
			self
				assertFontOf: aLabel
				family: 'Source Code Pro'
				size: 24 ].
	^ aScripter
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> liveButtonLabelFontChanges [
	<gtExample>
	<return: #BlScripter>
	| aLightTheme aDarkTheme aButton aContainer aScripter aLabelElement aFont |
	aLightTheme := BrGlamorousLightTheme new.
	aDarkTheme := BrGlamorousDarkTheme new.
	aDarkTheme button
		defaultTextFont: (BlFont new
				familyName: 'Source Code Pro';
				fontSize: 24;
				weightBold;
				yourself).
	aButton := BrButton new
			aptitude: BrGlamorousButtonWithLabelAptitude;
			label: 'Button label';
			beSmallSize;
			yourself.
	aContainer := BrVerticalPane new
			size: 500 @ 160;
			theme: aLightTheme;
			addChild: aButton;
			yourself.
	aScripter := BlScripter new element: aContainer.
	aLabelElement := aButton children
			detect: [ :anElement | anElement isKindOf: BlTextElement ].
	aFont := self fontOfText: aLabelElement text inTheme: aLabelElement theme.
	self
		assertFont: aFont
		family: 'Source Sans Pro'
		size: 12 * 0.85.
	self assert: aFont fontWeight value equals: 400.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Switch the button’s theme';
				block: [ :aPane | aPane theme: aDarkTheme ] ].
	aFont := self fontOfText: aLabelElement text inTheme: aLabelElement theme.
	self
		assertFont: aFont
		family: 'Source Code Pro'
		size: 24 * 0.85.
	self assert: aFont fontWeight value equals: 400.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Set explicit font overrides';
				block: [ aButton aptitude
						fontName: 'Source Sans Pro';
						fontSize: 19 ] ].
	aFont := self fontOfText: aLabelElement text inTheme: aLabelElement theme.
	self
		assertFont: aFont
		family: 'Source Sans Pro'
		size: 19.
	^ aScripter
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> liveLabelFontChanges [
	<gtExample>
	<return: #BlScripter>
	| aLabel aParent aLightTheme aDarkTheme aScripter aWidth |
	aLightTheme := BrGlamorousLightTheme new.
	aLabel := self newLabel.
	aParent := BrVerticalPane new
			size: 600 @ 160;
			theme: aLightTheme;
			addChild: aLabel;
			yourself.
	aScripter := BlScripter new element: aParent.
	self
		assertFontOf: aLabel
		family: 'Source Sans Pro'
		size: BlFont defaultFontSize.
	aWidth := aLabel aptitude label extent x.
	aDarkTheme := BrGlamorousDarkTheme new.
	aDarkTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 24).
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Switch the parent theme';
				block: [ :aPane | aPane theme: aDarkTheme ] ].
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 24.
	self assert: aLabel aptitude label extent x > aWidth.
	aWidth := aLabel aptitude label extent x.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Increase the size in the active theme';
				block: [ aDarkTheme label
						defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 32) ] ].
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 32.
	self assert: aLabel aptitude label extent x > aWidth.
	^ aScripter
]

{ #category : #support }
BrGlamorousLabelFontExamples >> newLabel [
	^ BrLabel new
		aptitude: BrGlamorousLabelAptitude;
		text: 'Wide letters WWWiii'
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> shrinkingLabelFont [
	<gtExample>
	<return: #BlScripter>
	| aTheme aLabel aScripter |
	aTheme := BrGlamorousDarkTheme new.
	aTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 18).
	aLabel := BrLabel new
			aptitude: BrGlamorousShrinkingLabelAptitude;
			text: 'Short text';
			size: 320 @ 80;
			theme: aTheme;
			yourself.
	aScripter := BlScripter new element: aLabel.
	self assert: (aLabel aptitude label isKindOf: BlShrinkingTextElement).
	self
		assertFontOf: aLabel
		family: 'Source Code Pro'
		size: 18.
	^ aScripter
]

{ #category : #examples }
BrGlamorousLabelFontExamples >> themeFontResolution [
	<gtExample>
	| aLightTheme aDarkTheme aFont aResolvedFont |
	aLightTheme := BrGlamorousLightTheme new.
	aDarkTheme := BrGlamorousDarkTheme new.
	aFont := aLightTheme label defaultTextFont.
	self assert: aFont fontFamily equals: 'Source Sans Pro'.
	self assert: aFont fontSize equals: BlFont defaultFontSize.
	self assert: (aFont blocResolveForTheme: aLightTheme) == aFont.
	aDarkTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Code Pro' fontSize: 22).
	aResolvedFont := aFont blocResolveForTheme: aDarkTheme.
	self assert: aResolvedFont fontFamily equals: 'Source Code Pro'.
	self assert: aResolvedFont fontSize equals: 22.
	aDarkTheme label
		defaultTextFont: (BlThemeableFont fontFamily: 'Source Sans Pro' fontSize: 24).
	self
		assert: (aResolvedFont blocResolveForTheme: aDarkTheme) fontSize
		equals: 24.
	^ aDarkTheme label defaultTextFont
]
