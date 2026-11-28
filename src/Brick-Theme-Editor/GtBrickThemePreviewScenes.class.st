Class {
	#name : #GtBrickThemePreviewScenes,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #private }
GtBrickThemePreviewScenes >> exampleClassForThemeClass: aThemeClass [
	(aThemeClass includesBehavior: BrGlamorousDarkTheme)
		ifTrue: [ ^ GtDarkThemeExamples ].
	((aThemeClass includesBehavior: BrGlamorousLightTheme)
		or: [ aThemeClass includesBehavior: BrGlamorousNearWhiteTheme ])
		ifTrue: [ ^ GtLightThemeExamples ].
	^ nil
]

{ #category : #private }
GtBrickThemePreviewScenes >> isScripterExample: aMethod [
	| aReturnPragma |
	aReturnPragma := aMethod pragmaAt: #return:.
	^ aReturnPragma isNotNil
		and: [ aReturnPragma arguments first = #BlScripter
				and: [ (aMethod pragmaAt: #gtExample) isNotNil ] ]
]

{ #category : #running }
GtBrickThemePreviewScenes >> scripterForSelector: aSelector theme: aTheme [
	| anExamplesClass aMethod aResult aScripter |
	anExamplesClass := self exampleClassForThemeClass: aTheme class.
	anExamplesClass
		ifNil: [ self error: 'No preview scenes for ' , aTheme class name ].
	aMethod := anExamplesClass compiledMethodAt: aSelector ifAbsent: [ nil ].
	(aMethod isNotNil and: [ self isScripterExample: aMethod ])
		ifFalse: [ self error: 'Unknown preview scene ' , aSelector ].

	aResult := aMethod gtExample run.
	aResult isSuccess
		ifFalse: [ | aReason |
			aReason := aResult hasException
					ifTrue: [ aResult returnValue printString ]
					ifFalse: [ 'The example did not complete successfully.' ].
			self
				error: ('Could not run {1}. {2}'
						format: {aSelector.
								aReason}) ].
	aScripter := aResult returnValue.
	(aScripter isKindOf: BlScripter)
		ifFalse: [ self error: 'Expected a scripter from ' , aSelector ].

	aScripter root theme: aTheme.
	aScripter element theme: aTheme.
	aScripter pulse.
	^ aScripter
]

{ #category : #accessing }
GtBrickThemePreviewScenes >> selectorsForThemeClass: aThemeClass [
	| anExamplesClass |
	anExamplesClass := self exampleClassForThemeClass: aThemeClass.
	anExamplesClass ifNil: [ ^ #() ].

	^ ((anExamplesClass methods
		select: [ :aMethod | self isScripterExample: aMethod ]) collect: #selector)
		sorted asOrderedCollection
]
