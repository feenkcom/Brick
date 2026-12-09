"
Scripter examples for theme-aware vector button icons, interactive states, and replacement by image icons.
"
Class {
	#name : #BrGlamorousButtonIconAptitudeExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Button'
}

{ #category : #private }
BrGlamorousButtonIconAptitudeExamples >> assertIconColor: aSelector in: aScripter [
	aScripter
		checkStep: [ :step | 
			step
				label: 'The vector icon uses the button theme color';
				// #icon;
				do: [ :icon | 
					self
						assert: (icon background paint color blocResolveColorForTheme: icon theme)
						equals: ((aScripter element theme button perform: aSelector)
								blocResolveColorForTheme: icon theme) ] ]
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> borderAndTextIconColors [
	<gtExample>
	<return: #BlScripter>
	| aScripter aTheme aChat borderWidth aGlyph aTextIcon assertColor |
	aTheme := BrGlamorousDarkTheme new.
	aScripter := self scripterWithTheme: aTheme.
	aChat := BrGlamorousVectorIcons chat asElement.
	borderWidth := aChat border width.
	aGlyph := BlTextElement new
			defaultTextForeground: Color black;
			text: 'i' asRopedText;
			yourself.
	aTextIcon := aGlyph asScalableElement size: 16 @ 16.
	assertColor := [ :aLabel :aColorBlock :anExpectedColor | 
		aScripter
			checkStep: [ :aStep | 
				aStep
					label: aLabel;
					value: [ aColorBlock value blocResolveColorForTheme: aTheme ]
						equals: (anExpectedColor blocResolveColorForTheme: aTheme) ] ].
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Use the chat icon';
				// #button;
				block: [ :aButton | aButton icon: aChat ] ].
	assertColor
		value: 'Use the label color for the chat border'
		value: [ aChat border paint color ]
		value: aTheme label defaultTextForeground.
	aScripter mouseMoveOverStep: [ :aStep | aStep // #button ].
	assertColor
		value: 'Use the label color for the hovered chat border'
		value: [ aChat border paint color ]
		value: aTheme label defaultTextForeground.
	self assert: aChat background isTransparent.
	self assert: aChat border width equals: borderWidth.
	aScripter
		doStep: [ :aStep | 
			aStep
				label: 'Replace the hovered icon with a text glyph';
				// #button;
				block: [ :aButton | aButton icon: aTextIcon ] ].
	assertColor
		value: 'Use the hover color for the nested glyph'
		value: [ aGlyph defaultTextForeground ]
		value: aTheme button hoveredTextColor.
	aScripter mouseDown play.
	assertColor
		value: 'Use the pressed color for the nested glyph'
		value: [ aGlyph defaultTextForeground ]
		value: aTheme button pressedTextColor.
	aScripter mouseUp play.
	aScripter mouseMove
		by: 0 @ 35;
		play.
	assertColor
		value: 'Restore the default color when the pointer leaves'
		value: [ aGlyph defaultTextForeground ]
		value: aTheme button defaultTextForeground.
	^ aScripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> coloredVectorIconKeepsPaint [
	<gtExample>
	<return: #BlScripter>
	| aScripter anIcon aGlyph aBackground aBorder |
	aScripter := self darkTheme.
	aGlyph := BlTextElement new
			defaultTextForeground: Color green;
			text: 'i' asRopedText;
			yourself.
	anIcon := BrGlamorousVectorIcons up asElement.
	anIcon
		background: Color red;
		border: (BlBorder paint: Color blue width: 1);
		addChild: aGlyph.
	aBackground := anIcon background.
	aBorder := anIcon border.

	aScripter
		doStep: [ :aStep | 
			aStep
				// #button;
				block: [ :aButton | aButton icon: anIcon ] ].
	aScripter mouseMoveOverStep: [ :aStep | aStep // #button ].
	aScripter
		checkStep: [ :aStep | 
			aStep
				// #icon;
				do: [ :anInstalledIcon | 
					self assert: anInstalledIcon background == aBackground.
					self assert: anInstalledIcon border == aBorder.
					self assert: aGlyph defaultTextForeground equals: Color green ] ].
	^ aScripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> darkTheme [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self scripterWithTheme: BrGlamorousDarkTheme new.
	self assertIconColor: #defaultTextForeground in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> disabled [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self lightTheme.
	scripter
		doStep: [ :step | 
			step
				// #button;
				block: [ :button | button disable ] ].
	self assertIconColor: #disabledTextColor in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> hovered [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self lightTheme.
	scripter mouseMoveOverStep: [ :step | step // #button ].
	self assertIconColor: #hoveredTextColor in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> imageIconKeepsBackground [
	<gtExample>
	<return: #BlScripter>
	| scripter image originalBackground |
	scripter := self lightTheme.
	image := BrGlamorousIcons up asElement.
	originalBackground := image background.
	scripter
		doStep: [ :step | 
			step
				// #button;
				block: [ :button | button icon: image ] ].
	scripter
		checkStep: [ :step | 
			step
				// #icon;
				do: [ :icon | self assert: icon background == originalBackground ] ].
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> lightTheme [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self scripterWithTheme: BrGlamorousLightTheme new.
	self assertIconColor: #defaultTextForeground in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> pressed [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self hovered.
	scripter mouseDown play.
	self assertIconColor: #pressedTextColor in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> replaceImageWithVectorIcon [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self imageIconKeepsBackground.
	scripter
		doStep: [ :step | 
			step
				// #button;
				block: [ :button | button icon: BrGlamorousVectorIcons down ] ].
	self assertIconColor: #defaultTextForeground in: scripter.
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> replaceVectorIcon [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self lightTheme.
	scripter
		doStep: [ :step | 
			step
				// #button;
				block: [ :button | button icon: BrGlamorousVectorIcons down ] ].
	self assertIconColor: #defaultTextForeground in: scripter.
	^ scripter
]

{ #category : #private }
BrGlamorousButtonIconAptitudeExamples >> scripterWithTheme: aTheme [
	| scripter button |
	button := BrButton new
			aptitude: BrGlamorousButtonWithIconAptitude;
			icon: BrGlamorousVectorIcons up;
			label: 'Previous';
			action: [  ];
			fitContent;
			yourself.
	scripter := BlScripter new.
	scripter extent: 220 @ 100.
	scripter
		element: (BrHorizontalPane new
				theme: aTheme;
				background: aTheme default contentBackground;
				matchParent;
				alignCenter;
				addChild: button as: #button;
				yourself).
	^ scripter
]

{ #category : #examples }
BrGlamorousButtonIconAptitudeExamples >> switchTheme [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := self lightTheme.
	scripter
		doStep: [ :step | 
			step
				label: 'Switch the rendered button to dark theme';
				block: [ :element | element theme: BrGlamorousDarkTheme new ] ].
	self assertIconColor: #defaultTextForeground in: scripter.
	^ scripter
]
