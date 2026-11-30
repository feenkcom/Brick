Class {
	#name : #GtBlocThemeConstantNotAssignedIssueExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #examples }
GtBlocThemeConstantNotAssignedIssueExamples >> columnedListHeaderConstantProposedForLight [
	<gtExample>
	<return: #GtBlocThemeCompositeChange>
	| aTheme aModel aProperty anIssue aProposal aChange someStatements anAssignment anOriginalBase anOriginalDark anOriginalLight |
	aTheme := BrGlamorousDarkTheme new.
	aModel := GtBlocSubThemeModel new
			subTheme: aTheme columnedList
			name: 'columnedList'.
	aProperty := aModel themeProperties
			detect: [ :each | each propertyName = #headerBackgroundColor ].
	anIssue := (aProperty valueType issuesWithinSubThemeModel: aModel)
			detect: [ :each | each isKindOf: GtBlocThemeConstantNotAssignedIssue ].
	self assert: anIssue canFixIt.

	anOriginalBase := BrColumnedListTheme >> #initializeConstants.
	anOriginalDark := BrColumnedListDarkTheme >> #initializeConstants.
	anOriginalLight := BrColumnedListLightTheme
			lookupSelector: #initializeConstants.
	aProposal := anIssue fixItForTheme: aTheme.
	aChange := self initializerChangeIn: aProposal for: BrColumnedListLightTheme.
	someStatements := (RBParser parseMethod: aChange methodSourceCode) body
			statements.
	self assert: someStatements size equals: 2.
	self
		assert: someStatements first formattedCode
		equals: 'super initializeConstants'.
	anAssignment := someStatements second.
	self assert: anAssignment selector equals: #constantAt:put:.
	self assert: anAssignment arguments first value equals: #headerBackgroundColor.
	self
		assert: anAssignment arguments second formattedCode
		equals: 'Color transparent'.
	self assert: BrColumnedListTheme >> #initializeConstants == anOriginalBase.
	self assert: BrColumnedListDarkTheme >> #initializeConstants == anOriginalDark.
	self
		assert: (BrColumnedListLightTheme lookupSelector: #initializeConstants)
				== anOriginalLight.
	^ aProposal
]

{ #category : #examples }
GtBlocThemeConstantNotAssignedIssueExamples >> explicitFixtureConstantIsNotOverwritten [
	<gtExample>
	<return: #GtBlocThemeConstantNotAssignedIssue>
	| aTheme aDestination anIssue anOriginalInitializer |
	aTheme := self fixtureTheme.
	aDestination := GtBlocThemeConstantPlacementOverridingSibling.
	anOriginalInitializer := aDestination >> #initializeConstants.
	anIssue := self fixtureIssueFor: aDestination in: aTheme.
	self assert: anIssue canFixIt not.
	self assert: (anIssue fixItForTheme: aTheme) isNil.
	self assert: aDestination >> #initializeConstants == anOriginalInitializer.
	^ anIssue
]

{ #category : #examples }
GtBlocThemeConstantNotAssignedIssueExamples >> fixtureDestinationRetainsInitializer [
	<gtExample>
	<return: #GtBlocThemeCompositeChange>
	| aTheme aDestination anIssue anOriginalSource anOriginalDestination aProposal aChange someSourceStatements someDestinationStatements someProposedStatements |
	aTheme := self fixtureTheme.
	aDestination := GtBlocThemeConstantPlacementTarget.
	anIssue := self fixtureIssueFor: aDestination in: aTheme.
	self assert: anIssue canFixIt.

	anOriginalSource := GtBlocThemeConstantPlacementFixture >> #initializeConstants.
	anOriginalDestination := aDestination >> #initializeConstants.
	aProposal := anIssue fixItForTheme: aTheme.
	aChange := self initializerChangeIn: aProposal for: aDestination.
	self assert: aChange methodProtocol equals: #'fixture target initialization'.
	someSourceStatements := (RBParser parseMethod: anOriginalSource sourceCode)
			body statements.
	someDestinationStatements := (RBParser
			parseMethod: anOriginalDestination sourceCode) body statements.
	someProposedStatements := (RBParser parseMethod: aChange methodSourceCode) body
			statements.
	self
		assert: (someProposedStatements collect: #formattedCode) asArray
		equals: {someDestinationStatements first formattedCode.
				someSourceStatements last formattedCode.
				someDestinationStatements second formattedCode}.
	self assert: aDestination >> #initializeConstants == anOriginalDestination.
	self
		assert: GtBlocThemeConstantPlacementFixture >> #initializeConstants == anOriginalSource.
	^ aProposal
]

{ #category : #private }
GtBlocThemeConstantNotAssignedIssueExamples >> fixtureIssueFor: aDestination in: aTheme [
	| aModel aProperty |
	aModel := GtBlocSubThemeModel new
			subTheme: aTheme columnedList
			name: 'columnedList'.
	aProperty := aModel themeProperties
			detect: [ :each | each propertyName = #placementColor ].
	^ GtBlocThemeConstantNotAssignedIssue new
		subThemeClass: aDestination;
		subThemeModel: aModel;
		typedThemeProperty: aProperty valueType
]

{ #category : #private }
GtBlocThemeConstantNotAssignedIssueExamples >> fixtureTheme [
	| aTheme |
	aTheme := BrGlamorousDarkTheme new.
	aTheme
		columnedList: (GtBlocThemeConstantPlacementInheritingSibling theme: aTheme).
	^ aTheme
]

{ #category : #asserting }
GtBlocThemeConstantNotAssignedIssueExamples >> initializerChangeIn: aProposal for: aClass [
	| someChanges aChange aNamespaceChange |
	self assert: (aProposal isKindOf: GtBlocThemeCompositeChange).
	someChanges := aProposal relevantChanges.
	self assert: someChanges size equals: 1.
	aChange := someChanges first.
	self assert: (aChange isKindOf: GtBlocThemeCompileMethodChange).
	self assert: aChange methodClass equals: aClass.
	self assert: aChange methodSelector equals: #initializeConstants.
	someChanges := aProposal changedNamespace changes gtAllChanges.
	self assert: someChanges size equals: 1.
	aNamespaceChange := someChanges first.
	self assert: aNamespaceChange changeClassName asSymbol equals: aClass name.
	self assert: aNamespaceChange selector equals: #initializeConstants.
	^ aChange
]
