"
I show how GtBlocSubThemeModel compares the names it gets as text (typed property names, the protocols of the changes it generates) with the names of the theme classes (instance variables, method protocols), which are Symbols.
"
Class {
	#name : #GtBlocSubThemeModelExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #examples }
GtBlocSubThemeModelExamples >> addingAnExistingPropertyIsRefused [
	"The editor passes the typed name as a String, the property names are Symbols (instance variables)"

	<gtExample>
	<return: #GtBlocSubThemeModel>
	| aModel aPropertiesCount aMessage |
	aModel := self statusModel.
	aPropertiesCount := aModel themeProperties size.
	aMessage := [ aModel
			addThemePropertyNamed: 'errorBackgroundColor'
			valueSource: 'Color red'
			inClass: BrGlamorousStatusTheme.
		nil ] on: AssertionFailure do: [ :anError | anError return: anError messageText ].
	self assert: aMessage equals: 'Property `errorBackgroundColor` must not already exist'.
	self assert: aModel themeProperties size equals: aPropertiesCount.
	^ aModel
]

{ #category : #examples }
GtBlocSubThemeModelExamples >> propertyFoundByTypedName [
	<gtExample>
	<return: #GtBlocThemeProperty>
	| aModel aProperty |
	aModel := self statusModel.
	aModel
		themePropertyNamed: 'errorBackgroundColor'
		ifFound: [ :each | aProperty := each ].
	self assert: aProperty notNil.
	self assert: aProperty propertyName equals: #errorBackgroundColor.
	^ aProperty
]

{ #category : #examples }
GtBlocSubThemeModelExamples >> statusModel [
	<gtExample>
	<return: #GtBlocSubThemeModel>
	| aModel |
	aModel := GtBlocSubThemeModel new
			subTheme: BrGlamorousLightTheme new status
			name: 'status'.
	self assert: aModel themeProperties notEmpty.
	^ aModel
]

{ #category : #examples }
GtBlocSubThemeModelExamples >> unchangedGetterIsRedundant [
	"A getter compiled again with its own source is not a change, also when its protocol is given as a String, as #changesOn: gives it"

	<gtExample>
	<return: #GtBlocThemeCompileMethodChange>
	| aMethod aChange |
	aMethod := BrGlamorousStatusTheme >> #errorBackgroundColor.
	aChange := GtBlocThemeCompileMethodChange new
			methodClass: BrGlamorousStatusTheme;
			methodSelector: aMethod selector;
			methodSourceCode: aMethod sourceCode;
			methodProtocol: aMethod protocolName asString;
			yourself.
	self assert: (aChange isRedundantForNamespace: RBNamespace new).
	^ aChange
]

{ #category : #examples }
GtBlocSubThemeModelExamples >> unchangedSubThemeRegeneratesNoGetters [
	"The changes of a sub-theme that was not edited compile no getter again: the getters it generates are the methods of the theme"

	<gtExample>
	<return: #Collection>
	| aModel someCompiledSelectors |
	aModel := self statusModel.
	someCompiledSelectors := (aModel generateThemeChanges relevantChanges
			select: [ :each | each isKindOf: GtBlocThemeCompileMethodChange ])
			collect: [ :each | each methodSelector ].
	self
		assert: (someCompiledSelectors
				noneSatisfy: [ :each | aModel themeProperties anySatisfy: [ :aProperty | aProperty propertyName = each ] ]).
	^ someCompiledSelectors
]
