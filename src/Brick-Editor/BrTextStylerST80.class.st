Class {
	#name : #BrTextStylerST80,
	#superclass : #BlTextStyler,
	#instVars : [
		'classOrMetaClass',
		'workspace',
		'isForWorkspace',
		'parser',
		'environment'
	],
	#classInstVars : [
		'styleTable',
		'textAttributesByPixelHeight',
		'textAttributes'
	],
	#category : #'Brick-Editor-Styler'
}

{ #category : #private }
BrTextStylerST80 class >> attributeArrayForColor: aColorOrNil emphasis: anEmphasisArray [
	"Return a collection of text or font attributes for given color (or nil)
	and array of requested emphasis styles (#bold, #italic, #oblique or #normal)"
	<return: #Array of: #BlTextAttribute>

	^ Array streamContents: [ :aStream |
		aColorOrNil ifNotNil: [ :aColor |
			aStream nextPut: (self foregroundAttribute: aColor) ].
		anEmphasisArray do: [ :anEmphasis | aStream nextPut: (self emphasisAttribute: anEmphasis) ] ]
]

{ #category : #private }
BrTextStylerST80 class >> attributesFor: aSymbol [
	"Return a collection of text or font attributes for a given style name"
	<return: #Array of: #BlTextAttribute>
	
	^ self textAttributes
		at: aSymbol
		ifAbsent: [ #() ]
]

{ #category : #cleanup }
BrTextStylerST80 class >> cleanUp [
	super cleanUp.

	styleTable := nil.
	textAttributes := nil.
]

{ #category : #'style tables' }
BrTextStylerST80 class >> defaultStyleTable [
	"color can be a valid argument to Color class>>colorFrom: , or nil to use the editor text color.
	Multiple emphases can be specified using an array e.g. #(bold italic).
	If emphasis is not specified, #normal will be used."
	<return: #Array>

 	^ self glamorousStyleTable
]

{ #category : #attributes }
BrTextStylerST80 class >> emphasisAttribute: anEmphasisAsSymbol [
	"Create and return a text emphasis attribute for a given emphasis.
	anEmphasisAsSymbol can be either #bold #italic #oblique or #normal"
	<return: #BlTextAttribute>
	
	anEmphasisAsSymbol = #bold
		ifTrue: [ ^ BlFontWeightAttribute bold ].
	
	anEmphasisAsSymbol = #italic
		ifTrue: [ ^ BlFontEmphasisAttribute italic ].
		
	anEmphasisAsSymbol = #oblique
		ifTrue: [ ^ BlFontEmphasisAttribute oblique ].
		
	anEmphasisAsSymbol = #normal
		ifTrue: [ ^ BlFontEmphasisAttribute normal ].
	
	anEmphasisAsSymbol = #light
		ifTrue: [ ^ BlFontWeightAttribute light ].

	self error: 'Unknown emphasis: ', anEmphasisAsSymbol asString
]

{ #category : #attributes }
BrTextStylerST80 class >> foregroundAttribute: aPaint [
	"Create and return a text foreground attribute for a given paint.
	aPaint can be a color, gradient or any other object that represents a paint
	and is polymorphic with a canvas-specific paint or that knows how to convert
	itself to an actual paint using double dispatch (e.g. asSpartaPaintOn:)"
	<return: #BlTextForegroundAttribute>

	^ BlTextForegroundAttribute paint: aPaint
]

{ #category : #'style tables' }
BrTextStylerST80 class >> glamorousStyleTable [
	<styleTable: 'Glamorous'>
	| aTheme anEditorTheme aDefaultForeground someNestingColors |
	aTheme := BlTheme default.
	anEditorTheme := aTheme editor.
	aDefaultForeground := anEditorTheme defaultTextForeground.
	someNestingColors := aTheme default distinctTenStrongColors.
	^ {{#default.
			aDefaultForeground}.
		{#invalid.
			anEditorTheme pharoErrorTokenForeground}.
		{#excessCode.
			anEditorTheme pharoErrorTokenForeground}.
		{#comment.
			anEditorTheme pharoCommentForeground}.
		{#unfinishedComment.
			anEditorTheme pharoErrorTokenForeground}.
		{#'$'.
			anEditorTheme pharoCharacterLiteralForeground}.
		{#character.
			anEditorTheme pharoCharacterLiteralForeground}.
		{#integer.
			anEditorTheme pharoNumberLiteralForeground}.
		{#number.
			anEditorTheme pharoNumberLiteralForeground}.
		{#-.
			anEditorTheme pharoNumberLiteralForeground}.
		{#symbol.
			anEditorTheme pharoSymbolLiteralForeground}.
		{#stringSymbol.
			anEditorTheme pharoSymbolLiteralForeground}.
		{#literalArray.
			anEditorTheme pharoSymbolLiteralForeground}.
		{#string.
			anEditorTheme pharoStringLiteralForeground.
			#normal}.
		{#unfinishedString.
			anEditorTheme pharoErrorTokenForeground.
			#normal}.
		{#assignment.
			nil}.
		{#ansiAssignment.
			nil}.
		{#literal.
			nil.
			#italic}.
		{#keyword.
			aDefaultForeground}.
		{#binary.
			aDefaultForeground}.
		{#unary.
			aDefaultForeground}.
		{#incompleteIdentifier.
			anEditorTheme pharoUndeclaredVariableForeground}.
		{#incompleteKeyword.
			anEditorTheme pharoCommentForeground}.
		{#incompleteBinary.
			anEditorTheme pharoCommentForeground}.
		{#incompleteUnary.
			anEditorTheme pharoCommentForeground}.
		{#undefinedIdentifier.
			anEditorTheme pharoUndeclaredVariableForeground}.
		{#undefinedKeyword.
			anEditorTheme pharoErrorTokenForeground}.
		{#undefinedBinary.
			anEditorTheme pharoErrorTokenForeground}.
		{#undefinedUnary.
			anEditorTheme pharoErrorTokenForeground}.
		{#patternKeyword.
			nil.
			#bold}.
		{#patternBinary.
			nil.
			#bold}.
		{#patternUnary.
			nil.
			#bold}.
		{#self.
			anEditorTheme pharoSelfVariableForeground}.
		{#super.
			anEditorTheme pharoSuperVariableForeground}.
		{#true.
			anEditorTheme pharoBooleanLiteralForeground}.
		{#false.
			anEditorTheme pharoBooleanLiteralForeground}.
		{#nil.
			anEditorTheme pharoNilLiteralForeground}.
		{#thisContext.
			anEditorTheme pharoThisContextVariableForeground}.
		{#return.
			anEditorTheme pharoReturnArrowForeground}.
		{#patternArg.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#methodArg.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#blockPatternArg.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#blockArg.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#argument.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#blockArgColon.
			aDefaultForeground}.
		{#leftParenthesis.
			aDefaultForeground}.
		{#rightParenthesis.
			aDefaultForeground}.
		{#leftParenthesis1.
			someNestingColors at: 2}.
		{#rightParenthesis1.
			someNestingColors at: 2}.
		{#leftParenthesis2.
			someNestingColors at: 3}.
		{#rightParenthesis2.
			someNestingColors at: 3}.
		{#leftParenthesis3.
			someNestingColors at: 4}.
		{#rightParenthesis3.
			someNestingColors at: 4}.
		{#leftParenthesis4.
			someNestingColors at: 5}.
		{#rightParenthesis4.
			someNestingColors at: 5}.
		{#leftParenthesis5.
			someNestingColors at: 6}.
		{#rightParenthesis5.
			someNestingColors at: 6}.
		{#leftParenthesis6.
			someNestingColors at: 7}.
		{#rightParenthesis6.
			someNestingColors at: 7}.
		{#leftParenthesis7.
			someNestingColors at: 8}.
		{#rightParenthesis7.
			someNestingColors at: 8}.
		{#blockStart.
			aDefaultForeground}.
		{#blockEnd.
			aDefaultForeground}.
		{#blockStart1.
			someNestingColors at: 2}.
		{#blockEnd1.
			someNestingColors at: 2}.
		{#blockStart2.
			someNestingColors at: 3}.
		{#blockEnd2.
			someNestingColors at: 3}.
		{#blockStart3.
			someNestingColors at: 4}.
		{#blockEnd3.
			someNestingColors at: 4}.
		{#blockStart4.
			someNestingColors at: 5}.
		{#blockEnd4.
			someNestingColors at: 5}.
		{#blockStart5.
			someNestingColors at: 6}.
		{#blockEnd5.
			someNestingColors at: 6}.
		{#blockStart6.
			someNestingColors at: 7}.
		{#blockEnd6.
			someNestingColors at: 7}.
		{#blockStart7.
			someNestingColors at: 8}.
		{#blockEnd7.
			someNestingColors at: 8}.
		{#arrayStart.
			aDefaultForeground}.
		{#arrayEnd.
			aDefaultForeground}.
		{#arrayStart1.
			aDefaultForeground}.
		{#arrayEnd1.
			aDefaultForeground}.
		{#leftBrace.
			aDefaultForeground}.
		{#rightBrace.
			aDefaultForeground}.
		{#cascadeSeparator.
			aDefaultForeground}.
		{#statementSeparator.
			aDefaultForeground}.
		{#externalCallType.
			aDefaultForeground}.
		{#externalCallTypePointerIndicator.
			aDefaultForeground}.
		{#primitiveOrExternalCallStart.
			aDefaultForeground.
			#bold}.
		{#primitiveOrExternalCallEnd.
			aDefaultForeground.
			#bold}.
		{#methodTempBar.
			aDefaultForeground}.
		{#blockTempBar.
			aDefaultForeground}.
		{#blockArgsBar.
			aDefaultForeground}.
		{#primitive.
			anEditorTheme pharoPragmaForeground}.
		{#pragmaKeyword.
			anEditorTheme pharoPragmaForeground}.
		{#pragmaUnary.
			anEditorTheme pharoPragmaForeground}.
		{#pragmaBinary.
			anEditorTheme pharoPragmaForeground}.
		{#externalFunctionCallingConvention.
			anEditorTheme pharoPragmaForeground.
			#bold}.
		{#module.
			anEditorTheme pharoPragmaForeground.
			#bold}.
		{#blockTempVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#blockPatternTempVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#instVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#workspaceVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#tempVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#patternTempVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#poolConstant.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#classVar.
			anEditorTheme pharoDeclaredVariableForeground}.
		{#globalVar.
			anEditorTheme pharoDeclaredVariableForeground}}
]

{ #category : #initialization }
BrTextStylerST80 class >> initialTextAttributes [
	| theAttributes |

	theAttributes := IdentityDictionary new.

	self styleTable do: [ :aStyleRow |
		| aStyle emphasis attrArray color |

		aStyle := aStyleRow first.
		color := Color colorFrom: (aStyleRow at: 2 ifAbsent: [ nil ]).
		emphasis := (Array with: (aStyleRow at: 3 ifAbsent: [ #normal ])) flattened.

		attrArray := self
			attributeArrayForColor: color
			emphasis: emphasis.

		theAttributes at: aStyle put: attrArray ].

	^ theAttributes
]

{ #category : #initialization }
BrTextStylerST80 class >> initialize [
	"self initialize"
	styleTable := nil.
	textAttributes := nil.
]

{ #category : #accessing }
BrTextStylerST80 class >> styleTable [
	"Return a style table used by default by all stylers"
	<return: #Array>

	^ styleTable ifNil: [ styleTable := self defaultStyleTable ]
]

{ #category : #accessing }
BrTextStylerST80 class >> styleTable: anArray [ 
	"Set a style table that should be used by default by text stylers"

	styleTable := anArray.
	textAttributes := nil
]

{ #category : #accessing }
BrTextStylerST80 class >> textAttributes [
	"Return a dictionary of text attributes as assocciations of style name and an array of attributes"
	<return: #Dictionary>

	^ textAttributes ifNil: [ textAttributes := self initialTextAttributes ]
]

{ #category : #converting }
BrTextStylerST80 >> addAttributesFrom: attributeRuns satisfying: aTestBlock to: aText [

	attributeRuns withStartStopAndValueDo: [:start :stop :attributes | 
		attributes 
			select: aTestBlock 
			thenDo: [ :selectedAttribute| 
				aText
					addAttribute: selectedAttribute
					from: start
					to: stop ]].
		
	^ aText
]

{ #category : #private }
BrTextStylerST80 >> addLinkAttributesFor: ranges in: aText to: charAttributes [
	| links |
	"TODO: put this on class side"
	links := Dictionary new.
	
	"see SHTextStylerST80 class >> #defaultStyleTable for more types"
	links at: #instVar put: [ :aString| BlTextVariableLink variableName: aString ].
	links at: #globalVar put: [ :aString| BlTextClassLink className: aString ].
	#(binary unary  keyword) do: [ :type|
		links at: type put: [ :aString| BlTextMethodLink selector: aString ]].
	#(pragmaUnary pragmaBinary patternBinary patternUnary patternKeyword) do: [ :type|
		links at: type put: [ :aString| BlTextMethodLink selector: aString senders: true]].
	links at: #true put: [ :aString| BlTextClassLink class: True ].
	links at: #false put: [ :aString| BlTextClassLink class: False ].
	links at: #nil put: [ :aString| BlTextClassLink class: UndefinedObject ].
	links at: #character put: [ :aString| BlTextClassLink class: Character ].
	
	"set the attrinbutes on the text"
	ranges do: [ :range|
		links at: range type ifPresent: [ :action| |attributes|
			attributes := charAttributes at: range start.
			attributes := attributes, { action cull: (range stringIn: aText) }.
			charAttributes 
				from: range start
				to: range end
				put: attributes ]]
]

{ #category : #private }
BrTextStylerST80 >> attributesFor: aSymbol [
	"Return a collection of text attributes for a given name"
	<return: #Array>

	^ self class attributesFor: aSymbol
]

{ #category : #accessing }
BrTextStylerST80 >> classOrMetaClass: aBehavior [ 
	classOrMetaClass := aBehavior
]

{ #category : #accessing }
BrTextStylerST80 >> environment: anObject [ 
	environment := anObject
]

{ #category : #accessing }
BrTextStylerST80 >> isForWorkspace [
	^ isForWorkspace ifNil: [ workspace notNil ]
]

{ #category : #accessing }
BrTextStylerST80 >> isForWorkspace: aBoolean [
	isForWorkspace := aBoolean
]

{ #category : #accessing }
BrTextStylerST80 >> isScripting [
	^workspace
		ifNil: [ isForWorkspace ifNil: [ false ]]
		ifNotNil: [ workspace isScripting ]
]

{ #category : #accessing }
BrTextStylerST80 >> workspace [
	^ workspace
]

{ #category : #accessing }
BrTextStylerST80 >> workspace: aWorkspace [ 
	workspace := aWorkspace
]
