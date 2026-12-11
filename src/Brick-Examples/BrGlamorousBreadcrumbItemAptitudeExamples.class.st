Class {
	#name : #BrGlamorousBreadcrumbItemAptitudeExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Breadcrumb'
}

{ #category : #asserting }
BrGlamorousBreadcrumbItemAptitudeExamples >> assertBreadcrumbAtRestIn: aScripter [
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Check the rounded breadcrumb has no border at rest';
				// #breadcrumbItem;
				value: [ :aButton | aButton geometry class ]
					equals: BlRoundedRectangleGeometry;
				value: [ :aButton | aButton border ] equals: BlBorder empty ].
	self assertMetadataForegroundIn: aScripter
]

{ #category : #asserting }
BrGlamorousBreadcrumbItemAptitudeExamples >> assertMetadataForegroundIn: aScripter [
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Check the breadcrumb uses the metadata foreground';
				// #breadcrumbItem;
				// BlAttributedTextElement;
				value: [ :aLabel | 
						| aForeground |
						aForeground := (aLabel text attributesAt: 1)
								detect: [ :anAttribute | anAttribute isKindOf: BlTextForegroundAttribute ].
						aForeground paint blocResolveColorForTheme: aLabel theme ]
					equals: [ :aLabel | aLabel theme label metadataTextForeground blocResolveColorForTheme: aLabel theme ] ]
]

{ #category : #examples }
BrGlamorousBreadcrumbItemAptitudeExamples >> breadcrumbItemAfterHover [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self breadcrumbItemHoveredInLightTheme.
	aScripter
		mouseMoveOverStep: [ :aStep | 
			aStep
				label: 'Move the pointer away from the breadcrumb';
				onSpaceRoot ].
	self assertBreadcrumbAtRestIn: aScripter.
	^ aScripter
]

{ #category : #examples }
BrGlamorousBreadcrumbItemAptitudeExamples >> breadcrumbItemAtRest [
	<gtExample>
	<return: #BlScripter>
	^ self scripterWithTheme: BrGlamorousLightTheme new
]

{ #category : #examples }
BrGlamorousBreadcrumbItemAptitudeExamples >> breadcrumbItemHoveredInDarkTheme [
	<gtExample>
	<return: #BlScripter>
	^ self hoverBreadcrumbIn: (self scripterWithTheme: BrGlamorousDarkTheme new)
]

{ #category : #examples }
BrGlamorousBreadcrumbItemAptitudeExamples >> breadcrumbItemHoveredInLightTheme [
	<gtExample>
	<return: #BlScripter>
	^ self hoverBreadcrumbIn: self breadcrumbItemAtRest
]

{ #category : #private }
BrGlamorousBreadcrumbItemAptitudeExamples >> hoverBreadcrumbIn: aScripter [
	aScripter
		mouseMoveOverStep: [ :aStep | 
			aStep
				label: 'Hover the breadcrumb';
				// #breadcrumbItem ].
	aScripter
		assertStep: [ :aStep | 
			aStep
				label: 'Check the themed hover outline';
				// #breadcrumbItem;
				value: [ :aButton | aButton border paint color blocResolveColorForTheme: aButton theme ]
					equals: [ :aButton | aButton theme button hoveredBorderColor blocResolveColorForTheme: aButton theme ] ].
	self assertMetadataForegroundIn: aScripter.
	^ aScripter
]

{ #category : #private }
BrGlamorousBreadcrumbItemAptitudeExamples >> scripterWithTheme: aTheme [
	| aButton aScripter |
	aButton := BrButton new
			fitContent;
			beSmallSize;
			aptitude: BrGlamorousBreadcrumbItemAptitude;
			label: 'Package';
			yourself.
	aScripter := BlScripter new
			extent: 220 @ 72;
			element: (BrHorizontalPane new
					matchParent;
					alignCenterLeft;
					padding: (BlInsets all: 12);
					theme: aTheme;
					background: aTheme default contentBackground;
					addChild: aButton as: #breadcrumbItem;
					yourself);
			yourself.
	self assertBreadcrumbAtRestIn: aScripter.
	^ aScripter
]
