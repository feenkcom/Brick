Class {
	#name : #BrRBTextStylerExamples,
	#superclass : #Object,
	#category : #'Brick-Editor-Examples-Styler'
}

{ #category : #assertions }
BrRBTextStylerExamples >> assertAttributesInText: aStyledText equalAttributesInText: anotherStyledtext [ 
	self 
		assert: (self extractIntervalsFrom: aStyledText)  items
		equals:(self 
			extractIntervalsFrom: anotherStyledtext) items. 
]

{ #category : #examples }
BrRBTextStylerExamples >> diffStylerThemeableForegrounds [
	<gtExample>
	| aStyler aDiffStyler aDarkTheme aForegroundByStyle aForegroundOf |
	aStyler := BrRBTextStyler new.
	aDiffStyler := self testStylerWithNoExplicitClass.
	aDarkTheme := BrGlamorousDarkTheme new.
	aForegroundByStyle := Dictionary new.
	aForegroundOf := [ :someAttributes | 
		someAttributes
			detect: [ :each | each isKindOf: BlTextForegroundAttribute ]
			ifFound: [ :anAttribute | anAttribute paint ]
			ifNone: [ nil ] ].
	aStyler class defaultStyleTable
		do: [ :aStyleRow | 
			| aStyle someAttributes someDiffAttributes aPaint aDiffPaint |
			aStyle := aStyleRow first.
			someAttributes := aStyler attributesFor: aStyle.
			someDiffAttributes := aDiffStyler attributesFor: aStyle.
			self
				assert: (someAttributes reject: [ :each | each isKindOf: BlTextForegroundAttribute ])
				equals: (someDiffAttributes reject: [ :each | each isKindOf: BlTextForegroundAttribute ]).
			aPaint := aForegroundOf value: someAttributes.
			aDiffPaint := aForegroundOf value: someDiffAttributes.
			self assert: aPaint isNil equals: aStyleRow second isNil.
			self assert: aDiffPaint isNil equals: aPaint isNil.
			aPaint
				ifNotNil: [ self assert: (aPaint isKindOf: BlThemeableColor) description: aStyle.
					self assert: (aDiffPaint isKindOf: BlThemeableColor) description: aStyle.
					self
						assert: (aPaint blocResolveForTheme: aDarkTheme)
								== (aDiffPaint blocResolveForTheme: aDarkTheme).
					aForegroundByStyle at: aStyle put: aPaint ] ].
	#(leftParenthesis1 rightParenthesis1 blockStart1 blockEnd1)
		do: [ :aStyle | 
			self
				assert: ((aForegroundByStyle at: aStyle) blocResolveColorForTheme: aDarkTheme)
				equals: (aDarkTheme default distinctTenStrongColors at: 2) rawColor ].
	^ aForegroundByStyle
]

{ #category : #accessing }
BrRBTextStylerExamples >> expectedStyledTextForMethodOneWithExplicitClass [
	| text anEditorTheme |
	anEditorTheme := BlTheme default editor.
	text := (BrDummyObjectForTextStyling >> #methodOne:) sourceCode asRopedText.

	{1 -> 11.
		15 -> 16.
		24 -> 29.
		31 -> 31.
		33 -> 41}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme defaultTextForeground ].

	text attributes: {BlFontEmphasisAttribute normal}.

	(text from: 1 to: 10) attributes: {BlFontWeightAttribute bold}.

	{12 -> 14.
		30 -> 30.
		32 -> 32.
		42 -> 44}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme pharoDeclaredVariableForeground ].

	(text from: 17 to: 23) attributes: {BlTextVariableLink new}.

	(text from: 17 to: 23)
		foreground: anEditorTheme pharoDeclaredVariableForeground.

	(text from: 35 to: 40) attributes: {BlTextMethodLink new}.

	^ text
]

{ #category : #accessing }
BrRBTextStylerExamples >> expectedStyledTextForMethodOneWithNoExplicitClass [
	| text anEditorTheme |
	anEditorTheme := BlTheme default editor.
	text := (BrDummyObjectForTextStyling >> #methodOne:) sourceCode asRopedText.

	{1 -> 11.
		15 -> 16.
		24 -> 29.
		31 -> 31.
		33 -> 41}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme defaultTextForeground ].

	text attributes: {BlFontEmphasisAttribute normal}.

	(text from: 1 to: 10) attributes: {BlFontWeightAttribute bold}.

	{12 -> 14.
		30 -> 30.
		32 -> 32.
		42 -> 44}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme pharoDeclaredVariableForeground ].

	(text from: 17 to: 23) attributes: {BlTextVariableLink new}.

	(text from: 17 to: 23)
		foreground: anEditorTheme pharoUndeclaredVariableForeground.

	(text from: 35 to: 40) attributes: {BlTextMethodLink new}.

	^ text
]

{ #category : #accessing }
BrRBTextStylerExamples >> expectedStyledTextForMethodTwoWithExplicitClass [
	| text anEditorTheme |
	anEditorTheme := BlTheme default editor.
	text := (BrDummyObjectForTextStyling >> #methodTwo) sourceCode asRopedText.

	{1 -> 12.
		20 -> 21}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme defaultTextForeground ].

	text attributes: {BlFontEmphasisAttribute normal}.

	(text from: 1 to: 9) attributes: {BlFontWeightAttribute bold}.

	(text from: 13 to: 19) attributes: {BlTextVariableLink new}.

	(text from: 13 to: 19)
		foreground: anEditorTheme pharoDeclaredVariableForeground.

	^ text
]

{ #category : #accessing }
BrRBTextStylerExamples >> expectedStyledTextForMethodTwoWithNoExplicitClass [
	| text anEditorTheme |
	anEditorTheme := BlTheme default editor.
	text := (BrDummyObjectForTextStyling >> #methodTwo) sourceCode asRopedText.

	{1 -> 12.
		20 -> 21}
		do: [ :each | 
			(text from: each key to: each value)
				foreground: anEditorTheme defaultTextForeground ].

	text attributes: {BlFontEmphasisAttribute normal}.

	(text from: 1 to: 9) attributes: {BlFontWeightAttribute bold}.

	(text from: 13 to: 19) attributes: {BlTextVariableLink new}.

	(text from: 13 to: 19)
		foreground: anEditorTheme pharoUndeclaredVariableForeground.

	^ text
]

{ #category : #utils }
BrRBTextStylerExamples >> extractIntervalsFrom: aText [
	| runsGroup currentIntervals aTheme |
	runsGroup := GtPhlowRunsGroup new.
	aTheme := BlTheme default.

	currentIntervals := aText
			gtIntervalsFrom: 1
			to: aText size
			ignoring: #().
	[ currentIntervals notEmpty ]
		whileTrue: [ | currentInterval |
			currentInterval := currentIntervals removeFirst.
			runsGroup
				addRun: (GtPhlowRun
						from: currentInterval first
						to: currentInterval second
						attributes: ((currentInterval third
								collect: [ :anAttribute | 
									(anAttribute isKindOf: BlTextForegroundAttribute)
										ifTrue: [ BlTextForegroundAttribute
												paint: (anAttribute paint blocResolveForTheme: aTheme) ]
										ifFalse: [ anAttribute ] ]
								as: Array) sorted: [ :each | each printString ] ascending)).
			currentIntervals
				addAll: (aText
						gtIntervalsFrom: currentInterval first
						to: currentInterval second
						ignoring: currentInterval third , currentInterval last) ].

	^ runsGroup
		reject: [ :aRunWithAttributes | aRunWithAttributes attributes isEmpty ]
]

{ #category : #examples }
BrRBTextStylerExamples >> styledMethodOneWithExplicitClass [
	<gtExample>
	| unstyledText styledText styler |
	
	unstyledText := (BrDummyObjectForTextStyling >> #methodOne:) sourceCode
			asRopedText.
			
	styler := self testStylerWithExplicitClass.
	styledText := styler style: unstyledText.	
	
	self 
		assertAttributesInText: styledText
		equalAttributesInText: self
			expectedStyledTextForMethodOneWithExplicitClass.

	^ styledText
]

{ #category : #examples }
BrRBTextStylerExamples >> styledMethodOneWithNoExplicitClass [
	<gtExample>
	| unstyledText styledText styler |
	
	unstyledText := (BrDummyObjectForTextStyling >> #methodOne:) sourceCode
			asRopedText.
			
	styler := self testStylerWithNoExplicitClass.
	styledText := styler style: unstyledText.	
	
	self 
		assertAttributesInText: styledText
		equalAttributesInText:self 
			expectedStyledTextForMethodOneWithNoExplicitClass. 

	^ styledText
]

{ #category : #examples }
BrRBTextStylerExamples >> styledMethodTwoWithExplicitClass [
	<gtExample>
	| unstyledText styledText styler |
	
	unstyledText := (BrDummyObjectForTextStyling >> #methodTwo) sourceCode
			asRopedText.
			
	styler := self testStylerWithExplicitClass.
	styledText := styler style: unstyledText.	
	
	self 
		assertAttributesInText: styledText
		equalAttributesInText:self 
			expectedStyledTextForMethodTwoWithExplicitClass. 

	^ styledText
]

{ #category : #examples }
BrRBTextStylerExamples >> styledMethodTwoWithNoExplicitClass [
	<gtExample>
	| unstyledText styledText styler |
	
	unstyledText := (BrDummyObjectForTextStyling >> #methodTwo) sourceCode
			asRopedText.
			
	styler := self testStylerWithNoExplicitClass.
	styledText := styler style: unstyledText.	
	
	self 
		assertAttributesInText: styledText
		equalAttributesInText: self 
			expectedStyledTextForMethodTwoWithNoExplicitClass. 

	^ styledText
]

{ #category : #examples }
BrRBTextStylerExamples >> testStylerWithExplicitClass [
	<gtExample>
	| styler |
	
	styler := GtCodeDiffRBTextStyler new 
		classOrMetaClass: BrDummyObjectForTextStyling.
	
	self assert: styler isScripting not.
	self assert: styler isForWorkspace not.
	
	^ styler 
]

{ #category : #examples }
BrRBTextStylerExamples >> testStylerWithNoExplicitClass [
	<gtExample>
	| styler |
	
	styler := GtCodeDiffRBTextStyler new.
	
	self assert: styler isScripting not.
	self assert: styler isForWorkspace not.
	
	^ styler 
]
