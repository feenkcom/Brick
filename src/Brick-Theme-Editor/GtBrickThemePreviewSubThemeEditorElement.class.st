Class {
	#name : #GtBrickThemePreviewSubThemeEditorElement,
	#superclass : #GtBlocSubThemeEditorElement,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #actions }
GtBrickThemePreviewSubThemeEditorElement >> applyRuntimeColorHex: aString toConstant: aConstantKey [
	| aHex |
	aHex := aString trimBoth withoutPrefix: '#'.
	((#(6 8) includes: aHex size)
		and: [ aHex
				allSatisfy: [ :aCharacter | '0123456789abcdefABCDEF' includes: aCharacter ] ])
		ifFalse: [ ^ false ].
	subThemeModel changeConstantNamed: aConstantKey to: (Color fromHexString: aHex).
	subThemeModel notifyThemeModified.
	^ true
]

{ #category : #building }
GtBrickThemePreviewSubThemeEditorElement >> createExpanderExpandedForProperty: aProperty [
	| aContainer aConstantKey |
	aContainer := super createExpanderExpandedForProperty: aProperty.
	aConstantKey := self runtimeColorKeyForProperty: aProperty.
	aConstantKey
		ifNotNil: [ aContainer addChild: (self runtimeColorEditorFor: aConstantKey) at: 2 ].
	^ aContainer
]

{ #category : #building }
GtBrickThemePreviewSubThemeEditorElement >> createProtoHeaderForProperty: aProperty [
	| aHeader aValue |
	aHeader := super createProtoHeaderForProperty: aProperty.
	aValue := aProperty propertyValue.
	((aValue isKindOf: SequenceableCollection)
		and: [ aValue notEmpty and: [ aValue allSatisfy: #isColor ] ])
		ifTrue: [ aValue
				do: [ :aColor | 
					aHeader
						addChild: (BlElement new
								theme: subTheme theme;
								size: 12 @ 12;
								margin: (BlInsets
										top: 4
										left: 2
										bottom: 0
										right: 2);
								background: aColor) ] ].
	^ aHeader
]

{ #category : #private }
GtBrickThemePreviewSubThemeEditorElement >> hexStringForColor: aColor [
	| aHex |
	aHex := '#' , aColor asHexString.
	^ aColor alpha = 1
		ifTrue: [ aHex ]
		ifFalse: [ aHex , (Color hex: aColor alpha) asUppercase ]
]

{ #category : #building }
GtBrickThemePreviewSubThemeEditorElement >> runtimeColorEditorFor: aConstantKey [
	| aColor anEditor aStatus anApply |
	aColor := subTheme constantAt: aConstantKey.
	anEditor := BrEditor new
			id: #'theme-preview--color-hex';
			aptitude: BrGlamorousRegularEditorAptitude + BrGlamorousEditorSpacingAptitude;
			hExact: 112;
			vFitContent;
			text: (self hexStringForColor: aColor).
	aStatus := BrLabel new
			beSmallSize;
			aptitude: BrGlamorousMetadataLabelAptitude;
			text: ''.
	anApply := [ aStatus
			text: ((self applyRuntimeColorHex: anEditor text asString toConstant: aConstantKey)
					ifTrue: [ '' ]
					ifFalse: [ 'Use 6 or 8 hex digits.' ]) ].
	anEditor
		addEditorShortcut: (BlShortcutWithAction new
				combination: BlKeyCombination enter;
				action: [ :anEvent | 
					anEvent consumed: true.
					anApply value ]).
	^ BrHorizontalPane new
		hMatchParent;
		vFitContent;
		alignCenterLeft;
		cellSpacing: 4;
		padding: (BlInsets all: 3);
		addChildren: {anEditor.
				BrButton new
					id: #'theme-preview--apply-color';
					beSmallSize;
					label: 'Apply';
					aptitude: BrGlamorousButtonWithLabelAptitude;
					action: [ anApply value ].
				aStatus}
]

{ #category : #private }
GtBrickThemePreviewSubThemeEditorElement >> runtimeColorKeyForProperty: aProperty [
	| aPattern captures aTarget aKey |
	(aProperty isKindOf: GtBlocThemeableColorProperty) ifFalse: [ ^ nil ].
	aProperty valueAssignments ifEmpty: [ ^ nil ].
	aPattern := RBPatternParser
			parseExpression: 'self color: [ :aTheme | `@target constantAt: `#key ] source: `@source'.
	captures := Dictionary new.
	(aPattern match: aProperty valueAssignments first valueAst inContext: captures)
		ifFalse: [ ^ nil ].
	aTarget := (captures associations
			detect: [ :each | each key name = #'`@target' ]) value.
	('self' = aTarget formattedCode
		or: [ aTarget formattedCode = ('aTheme ' , subThemeModel subThemeName) ])
		ifFalse: [ ^ nil ].
	aKey := (captures associations detect: [ :each | each key name = #'`#key' ])
			value value.
	(([ subTheme constantAt: aKey ] on: KeyNotFound do: [ :anError | nil ])
		isKindOf: Color) ifFalse: [ ^ nil ].
	^ aKey
]
