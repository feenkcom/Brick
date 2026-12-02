Class {
	#name : #GtBlocThemeConstantNotAssignedIssue,
	#superclass : #GtBlocThemeIssue,
	#instVars : [
		'typedThemeProperty',
		'subThemeClass',
		'subThemeModel'
	],
	#category : #'Brick-Theme-Editor-Issues'
}

{ #category : #'as yet unclassified' }
GtBlocThemeConstantNotAssignedIssue >> canFixIt [
	^ self initializerChange isNotNil
]

{ #category : #accessing }
GtBlocThemeConstantNotAssignedIssue >> description [
	^ 'Constant is not assigned in {1}' format: { subThemeClass name }
]

{ #category : #'as yet unclassified' }
GtBlocThemeConstantNotAssignedIssue >> fixItForTheme: aTheme [
	^ self initializerChange
]

{ #category : #private }
GtBlocThemeConstantNotAssignedIssue >> initializerChange [
	| aConstantAssignment aSourceClass aSourceMethod aSourceAst aKey someAssignments anAssignment aMethod aTargetAst aSuperCall aValue aProtocol |
	typedThemeProperty constantAssignments size = 1 ifFalse: [ ^ nil ].
	aConstantAssignment := typedThemeProperty constantAssignments first.
	aSourceClass := aConstantAssignment subThemeClass.
	aSourceMethod := aSourceClass
			compiledMethodAt: #initializeConstants
			ifAbsent: [ ^ nil ].
	aSourceAst := GtBlocSubThemeModel constantInitializerAstFor: aSourceMethod.
	aKey := aConstantAssignment propertyName.
	someAssignments := GtBlocSubThemeModel
			constantAssignmentsIn: aSourceAst
			for: aKey.
	someAssignments size = 1 ifFalse: [ ^ nil ].
	anAssignment := someAssignments first.
	anAssignment parent == aSourceAst body ifFalse: [ ^ nil ].

	aMethod := subThemeClass
			compiledMethodAt: #initializeConstants
			ifAbsent: [ nil ].
	aTargetAst := GtBlocSubThemeModel constantInitializerAstFor: aMethod.
	aSuperCall := GtBlocSubThemeModel leadingSuperInitializerIn: aTargetAst.
	aSuperCall ifNil: [ ^ nil ].
	(GtBlocSubThemeModel constantAssignmentsIn: aTargetAst for: aKey)
		ifNotEmpty: [ ^ nil ].
	aValue := anAssignment arguments second.
	((GtBlocSubThemeModel
		initializerValue: aValue
		isPortableIn: aSourceClass
		body: aSourceAst body)
		and: [ GtBlocSubThemeModel
				initializerValue: aValue
				isPortableIn: subThemeClass
				body: aTargetAst body ]) ifFalse: [ ^ nil ].

	aTargetAst body addNode: anAssignment copy after: aSuperCall.
	aProtocol := aMethod
			ifNil: [ aSourceMethod protocolName ]
			ifNotNil: [ :v | v protocolName ].
	^ GtBlocThemeCompositeChange new
		compile: aTargetAst formattedCode
			in: subThemeClass
			selector: #initializeConstants
			classified: aProtocol;
		yourself
]

{ #category : #accessing }
GtBlocThemeConstantNotAssignedIssue >> subThemeClass: anObject [
	subThemeClass := anObject
]

{ #category : #accessing }
GtBlocThemeConstantNotAssignedIssue >> subThemeModel: anObject [
	subThemeModel := anObject
]

{ #category : #accessing }
GtBlocThemeConstantNotAssignedIssue >> typedThemeProperty: anObject [
	typedThemeProperty := anObject
]
