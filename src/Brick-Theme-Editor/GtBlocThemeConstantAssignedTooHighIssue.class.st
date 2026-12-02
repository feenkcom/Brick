Class {
	#name : #GtBlocThemeConstantAssignedTooHighIssue,
	#superclass : #GtBlocThemeIssue,
	#instVars : [
		'typedThemeProperty',
		'constantAssignment',
		'subThemeModel'
	],
	#category : #'Brick-Theme-Editor-Issues'
}

{ #category : #'as yet unclassified' }
GtBlocThemeConstantAssignedTooHighIssue >> canFixIt [
	^ self constantMovePlan isNotNil
]

{ #category : #accessing }
GtBlocThemeConstantAssignedTooHighIssue >> constantAssignment: anObject [
	constantAssignment := anObject
]

{ #category : #private }
GtBlocThemeConstantAssignedTooHighIssue >> constantMovePlan [
	| aSourceClass aMethod aMethodAst anAssignment aPlan |
	aSourceClass := constantAssignment subThemeClass.
	(aSourceClass isAbstract
		and: [ subThemeModel subThemeClass inheritsFrom: aSourceClass ])
		ifFalse: [ ^ nil ].
	aMethod := aSourceClass
			compiledMethodAt: #initializeConstants
			ifAbsent: [ ^ nil ].
	aMethodAst := RBParser parseMethod: aMethod sourceCode.
	anAssignment := self movableAssignmentIn: aMethodAst.
	anAssignment ifNil: [ ^ nil ].
	(GtBlocSubThemeModel
		initializerValue: anAssignment arguments second
		isPortableIn: aSourceClass
		body: aMethodAst body) ifFalse: [ ^ nil ].

	aPlan := OrderedDictionary new.
	(aSourceClass subclasses sorted: [ :first :second | first name <= second name ])
		do: [ :aClass | 
			(self
				planMoveOf: anAssignment
				into: aClass
				protocol: aMethod protocolName
				on: aPlan) ifFalse: [ ^ nil ] ].
	aMethodAst body removeNode: anAssignment.
	aPlan
		at: aSourceClass
		put: {aMethodAst formattedCode.
				aMethod protocolName}.
	^ aPlan
]

{ #category : #accessing }
GtBlocThemeConstantAssignedTooHighIssue >> description [
	^ 'Constant assigned too high in the hierarchy'
]

{ #category : #'as yet unclassified' }
GtBlocThemeConstantAssignedTooHighIssue >> fixItForTheme: aTheme [
	| aPlan aNamespace |
	aPlan := self constantMovePlan.
	aPlan ifNil: [ ^ nil ].

	aNamespace := RBNamespace new.
	aPlan
		keysAndValuesDo: [ :aClass :anEdit | 
			aNamespace
				compile: anEdit first
				in: aClass
				classified: anEdit second ].
	^ aNamespace
]

{ #category : #private }
GtBlocThemeConstantAssignedTooHighIssue >> movableAssignmentIn: aMethodAst [
	| someAssignments anAssignment |
	someAssignments := GtBlocSubThemeModel
			constantAssignmentsIn: aMethodAst
			for: constantAssignment propertyName.
	someAssignments size = 1 ifFalse: [ ^ nil ].
	anAssignment := someAssignments first.
	aMethodAst body statements last == anAssignment ifFalse: [ ^ nil ].
	aMethodAst nodesDo: [ :each | each isReturn ifTrue: [ ^ nil ] ].
	^ anAssignment
]

{ #category : #private }
GtBlocThemeConstantAssignedTooHighIssue >> planMoveOf: anAssignment into: aClass protocol: aSourceProtocol on: aPlan [
	| aMethod aMethodAst aBody aSuperCall someOverrides aValue aProtocol |
	aMethod := aClass compiledMethodAt: #initializeConstants ifAbsent: [ nil ].
	aMethodAst := GtBlocSubThemeModel constantInitializerAstFor: aMethod.
	aBody := aMethodAst body.
	aSuperCall := GtBlocSubThemeModel leadingSuperInitializerIn: aMethodAst.
	aSuperCall ifNil: [ ^ false ].

	aValue := anAssignment arguments second.
	someOverrides := GtBlocSubThemeModel
			constantAssignmentsIn: aMethodAst
			for: constantAssignment propertyName.
	someOverrides
		ifNotEmpty: [ ^ someOverrides size = 1
				and: [ aBody statements second == someOverrides first
						and: [ aValue isLiteralNode
								and: [ GtBlocSubThemeModel
										initializerValue: someOverrides first arguments second
										isPortableIn: aClass
										body: aBody ] ] ] ].

	(GtBlocSubThemeModel
		initializerValue: aValue
		isPortableIn: aClass
		body: aBody) ifFalse: [ ^ false ].
	aBody addNode: anAssignment copy after: aSuperCall.
	aProtocol := aMethod
			ifNil: [ aSourceProtocol ]
			ifNotNil: [ :v | v protocolName ].
	aPlan
		at: aClass
		put: {aMethodAst formattedCode.
				aProtocol}.
	^ true
]

{ #category : #accessing }
GtBlocThemeConstantAssignedTooHighIssue >> subThemeModel: anObject [
	subThemeModel := anObject
]

{ #category : #accessing }
GtBlocThemeConstantAssignedTooHighIssue >> typedThemeProperty: anObject [
	typedThemeProperty := anObject
]
