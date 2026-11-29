Class {
	#name : #GtBlocThemeConstantAssignedTooHighIssueExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #examples }
GtBlocThemeConstantAssignedTooHighIssueExamples >> darkDiffWithInheritedSelectionBorder [
	<gtExample>
	<return: #BrGlamorousDarkTheme>
	| aTheme aModel aProperty aType anAssignment anIssue anInitializer |
	aTheme := BrGlamorousDarkTheme new.
	aModel := GtBlocSubThemeModel new
			subTheme: aTheme diffElement
			name: 'diffElement'.
	aProperty := aModel themeProperties
			detect: [ :each | each propertyName = #selectedBorderColor ].
	aType := aProperty valueType.
	self assert: aProperty constantAssignments size equals: 1.
	anAssignment := aProperty constantAssignments first.
	self assert: anAssignment subThemeClass equals: GtDiffElementTheme.
	self
		assert: ((aType issuesWithinSubThemeModel: aModel)
				noneSatisfy: [ :each | each isKindOf: GtBlocThemeConstantAssignedTooHighIssue ]).

	anInitializer := GtDiffElementTheme >> #initializeConstants.
	anIssue := GtBlocThemeConstantAssignedTooHighIssue new
			subThemeModel: aModel;
			typedThemeProperty: aType;
			constantAssignment: anAssignment.
	self assert: anIssue canFixIt not.
	self assert: (anIssue fixItForTheme: aTheme) isNil.
	self assert: GtDiffElementTheme >> #initializeConstants == anInitializer.
	self
		assert: aTheme diffElement selectedBorderColor rawColor
		equals: (BrGlamorousColors primaryBorderColor blocResolveColorForTheme: aTheme).
	^ aTheme
]

{ #category : #examples }
GtBlocThemeConstantAssignedTooHighIssueExamples >> darkThemeWithRegisteredBaseDiff [
	<gtExample>
	<return: #BrGlamorousDarkTheme>
	| aTheme aBaseSubTheme |
	aTheme := BrGlamorousDarkTheme new.
	aBaseSubTheme := GtDiffElementTheme theme: aTheme.
	aTheme diffElement: aBaseSubTheme.
	self assert: aTheme diffElement == aBaseSubTheme.
	self
		assert: aBaseSubTheme selectedBorderColor rawColor
		equals: (BrGlamorousColors primaryBorderColor blocResolveColorForTheme: aTheme).
	^ aTheme
]

{ #category : #asserting }
GtBlocThemeConstantAssignedTooHighIssueExamples >> initializerStatementsIn: aString [
	^ ((RBParser parseMethod: aString) body statements collect: #formattedCode)
		asArray
]

{ #category : #examples }
GtBlocThemeConstantAssignedTooHighIssueExamples >> stagedAbstractConstantMove [
	<gtExample>
	<return: #RBNamespace>
	| aTheme aModel aProperty anIssue aNamespace someChanges changesByClass sourceClass targetClass siblingClass overrideClass anOriginalSource anOriginalTarget anOriginalOverride sourceChange targetChange siblingChange originalSourceStatements originalTargetStatements aMovedStatement |
	sourceClass := GtBlocThemeConstantPlacementFixture.
	targetClass := GtBlocThemeConstantPlacementTarget.
	siblingClass := GtBlocThemeConstantPlacementInheritingSibling.
	overrideClass := GtBlocThemeConstantPlacementOverridingSibling.
	self assert: sourceClass isAbstract.
	self assert: targetClass isAbstract not.
	aTheme := BrGlamorousDarkTheme new.
	aTheme columnedList: (targetClass theme: aTheme).
	aModel := GtBlocSubThemeModel new
			subTheme: aTheme columnedList
			name: 'columnedList'.
	aProperty := aModel themeProperties
			detect: [ :each | each propertyName = #placementColor ].
	anIssue := (aProperty valueType issuesWithinSubThemeModel: aModel)
			detect: [ :each | each isKindOf: GtBlocThemeConstantAssignedTooHighIssue ].
	self assert: anIssue canFixIt.

	anOriginalSource := sourceClass >> #initializeConstants.
	anOriginalTarget := targetClass >> #initializeConstants.
	anOriginalOverride := overrideClass >> #initializeConstants.
	aNamespace := anIssue fixItForTheme: aTheme.
	self assert: (aNamespace isKindOf: RBNamespace).
	someChanges := aNamespace changes gtAllChanges.
	self assert: someChanges size equals: 3.
	self
		assert: (someChanges allSatisfy: [ :each | each selector = #initializeConstants ]).
	changesByClass := (someChanges
			collect: [ :each | each changeClassName asSymbol -> each ]) asDictionary.
	self
		assert: changesByClass keys asSet
		equals: {sourceClass name.
				targetClass name.
				siblingClass name} asSet.

	sourceChange := changesByClass at: sourceClass name.
	targetChange := changesByClass at: targetClass name.
	siblingChange := changesByClass at: siblingClass name.
	self assert: sourceChange protocol equals: 'fixture initialization'.
	self assert: targetChange protocol equals: 'fixture target initialization'.

	originalSourceStatements := self
			initializerStatementsIn: anOriginalSource sourceCode.
	originalTargetStatements := self
			initializerStatementsIn: anOriginalTarget sourceCode.
	aMovedStatement := originalSourceStatements last.
	self
		assert: (self initializerStatementsIn: sourceChange source)
		equals: originalSourceStatements allButLast.
	self
		assert: (self initializerStatementsIn: targetChange source)
		equals: {originalTargetStatements first.
				aMovedStatement.
				originalTargetStatements second}.
	self
		assert: (self initializerStatementsIn: siblingChange source)
		equals: {originalTargetStatements first.
				aMovedStatement}.

	self assert: sourceClass >> #initializeConstants == anOriginalSource.
	self assert: targetClass >> #initializeConstants == anOriginalTarget.
	self assert: overrideClass >> #initializeConstants == anOriginalOverride.
	self assert: (siblingClass includesSelector: #initializeConstants) not.
	^ aNamespace
]
