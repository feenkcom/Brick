Class {
	#name : #BrGlamorousEditorFontExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Examples'
}

{ #category : #examples }
BrGlamorousEditorFontExamples >> editorFontsFollowTheTheme [
	<gtExample>
	<return: #BlScripter>
	| aLightTheme aDarkTheme aPane aRegularEditor aCodeEditor aScripter aRegularFont aCodeFont |
	aLightTheme := BrGlamorousLightTheme new.
	aDarkTheme := BrGlamorousDarkTheme new.
	aDarkTheme editor
		defaultTextFont: ((aDarkTheme editor defaultTextFont blocResolveFontForTheme: aDarkTheme) copy
				fontSize: 25;
				yourself).
	aDarkTheme editor
		defaultCodeFont: ((aDarkTheme editor defaultCodeFont blocResolveFontForTheme: aDarkTheme) copy
				fontSize: 29;
				yourself).
	aRegularEditor := BrEditor new
			aptitude: BrGlamorousRegularEditorAptitude;
			text: 'Regular editor';
			hMatchParent;
			vFitContent.
	aCodeEditor := BrEditor new
			aptitude: BrGlamorousCodeEditorAptitude;
			text: 'Code editor';
			hMatchParent;
			vFitContent.
	aPane := BrVerticalPane new
			matchParent;
			theme: aLightTheme;
			background: aLightTheme default contentBackground;
			addChild: aRegularEditor;
			addChild: aCodeEditor;
			yourself.
	aScripter := BlScripter new
			extent: 400 @ 200;
			element: aPane.
	self
		assert: aPane background paint color rawColor
		equals: aLightTheme default contentBackground rawColor.
	self assert: (self fontOf: aRegularEditor) familyName equals: 'Source Sans Pro'.
	self assert: (self fontOf: aCodeEditor) familyName equals: 'Source Code Pro'.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Change the editor theme';
				block: [ aPane theme: aDarkTheme ] ].
	self
		assert: aPane background paint color rawColor
		equals: aDarkTheme default contentBackground rawColor.
	aRegularFont := self fontOf: aRegularEditor.
	aCodeFont := self fontOf: aCodeEditor.
	self assert: aRegularFont familyName equals: 'Source Sans Pro'.
	self assert: aRegularFont fontSize value equals: 25.
	self assert: aCodeFont familyName equals: 'Source Code Pro'.
	self assert: aCodeFont fontSize value equals: 29.
	self assert: aRegularEditor text asString equals: 'Regular editor'.
	self assert: aCodeEditor text asString equals: 'Code editor'.
	^ aScripter
]

{ #category : #support }
BrGlamorousEditorFontExamples >> fontOf: anEditor [
	| aBuilder |
	aBuilder := BlTextFontAndStyleBuilder new.
	anEditor text iterator nextSpan attributes
		do: [ :anAttribute | anAttribute applyOnFontAndStyleBuilder: aBuilder theme: anEditor theme ].
	^ aBuilder font
]
