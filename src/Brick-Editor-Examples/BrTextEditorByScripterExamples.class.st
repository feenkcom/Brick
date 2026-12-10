Class {
	#name : #BrTextEditorByScripterExamples,
	#superclass : #Object,
	#category : #'Brick-Editor-Examples-By scripter'
}

{ #category : #'click - adornment element' }
BrTextEditorByScripterExamples >> click_adornment_element [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterWithElement.
	aScripter
		doStep: [ :s | 
			s
				action: [ :aBrEditor | aBrEditor text: self textWithAdornment ];
				onSelf ].

	aScripter clickStep: [ :s | s id: #adornment ].

	aScripter
		checkStep: [ :s | 
			s
				value: [ :aBrTextEditor | aBrTextEditor cursors positions ] equals: #();
				onBrTextEditor ].

	aScripter
		checkStep: [ :s | 
			s
				satisfies: [ :aBrEditor | aBrEditor isFocused not ];
				onSelf ].

	^ aScripter
]

{ #category : #'click - empty' }
BrTextEditorByScripterExamples >> click_empty [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripterWithElement.

	aScripter clickStep: [ :s | s onSelf ].

	aScripter
		checkStep: [ :s | 
			s
				value: [ :aBrTextEditor | aBrTextEditor cursors positions ] equals: #(0);
				onBrTextEditor ].

	aScripter
		checkStep: [ :s | 
			s
				satisfies: [ :aBrEditor | aBrEditor isFocused ];
				onSelf ].

	^ aScripter
]

{ #category : #'as yet unclassified' }
BrTextEditorByScripterExamples >> doNotIgnoreInputWhenShiftAndPrimaryModifierPressed [
	<gtExample>
	| scripter|
	
	scripter := self scripterWithElement.
	scripter requestFocus play.
	
	scripter type
		text: 'hello';
		modifiers: (BlKeyModifiers primary shift: true);
		play.
	
	self assert: scripter element text asString equals: 'hello'.
	
	^ scripter
]

{ #category : #'paragraph visibility' }
BrTextEditorByScripterExamples >> fullyVisibleParagraphAtBottomWithFractionalClipping [
	<gtExample>
	<return: #BlScripter>
	| aScripter anEditor anEpsilon |
	aScripter := self scripterWithScrollableParagraphs.
	aScripter mouseWheel
		downBy: 100;
		play.
	anEditor := aScripter element.
	anEpsilon := BlElement epsilon.	"Use two offsets large enough to move the paragraphs, leaving half an epsilon of clipping."
	anEditor offsetChildrenVerticallyBy: anEpsilon * 2.
	anEditor offsetChildrenVerticallyBy: anEpsilon * -1.5.
	self assert: (anEditor children last isVisibleFullyInParent: anEditor) not.

	aScripter editor
		assertFullyVisibleParagraphAt: #last hasText: 'Last';
		play.
	aScripter editor
		assertFullyVisibleParagraphAt: #last hasNotText: 'Fourth';
		play.

	anEditor offsetChildrenVerticallyBy: anEpsilon * 2.
	aScripter editor
		assertFullyVisibleParagraphAt: #last hasText: 'Fourth';
		play.
	aScripter editor
		assertFullyVisibleParagraphAt: #last hasNotText: 'Last';
		play.

	^ aScripter
]

{ #category : #'paragraph visibility' }
BrTextEditorByScripterExamples >> fullyVisibleParagraphAtTopWithFractionalClipping [
	<gtExample>
	<return: #BlScripter>
	| aScripter anEditor anEpsilon |
	aScripter := self scripterWithScrollableParagraphs.
	anEditor := aScripter element.
	anEpsilon := BlElement epsilon.	"Use two offsets large enough to move the paragraphs, leaving half an epsilon of clipping."
	anEditor offsetChildrenVerticallyBy: anEpsilon * -2.
	anEditor offsetChildrenVerticallyBy: anEpsilon * 1.5.
	self assert: (anEditor children first isVisibleFullyInParent: anEditor) not.

	aScripter editor
		assertFullyVisibleParagraphAt: #first hasText: 'First';
		play.
	aScripter editor
		assertFullyVisibleParagraphAt: #first hasNotText: 'Second';
		play.

	anEditor offsetChildrenVerticallyBy: anEpsilon * -2.
	aScripter editor
		assertFullyVisibleParagraphAt: #first hasText: 'Second';
		play.
	aScripter editor
		assertFullyVisibleParagraphAt: #first hasNotText: 'First';
		play.

	^ aScripter
]

{ #category : #'as yet unclassified' }
BrTextEditorByScripterExamples >> ignoreInputWhenOnlyPrimaryModifierPressed [
	<gtExample>
	| scripter|
	
	scripter := self scripterWithElement.
	scripter requestFocus play.
	
	scripter type
		text: 'hello';
		modifiers: BlKeyModifiers primary;
		play.
	
	self assert: scripter element text isEmpty.
	
	^ scripter
]

{ #category : #'instance creation' }
BrTextEditorByScripterExamples >> scripter [
	<gtExample>
	<return: #BlScripter>
	^ BlScripter new
]

{ #category : #'instance creation' }
BrTextEditorByScripterExamples >> scripterElement [
	<gtExample>
	<return: #BrEditor>
	^ BrEditor new
		aptitude: BrGlamorousRegularEditorAptitude + BrGlamorousTextAreaSpacingAptitude;
		matchParent;
		text: '' asRopedText
]

{ #category : #'instance creation' }
BrTextEditorByScripterExamples >> scripterWithElement [
	<gtExample>
	<return: #BlScripter>
	| aScripter |
	aScripter := self scripter.
	aScripter element: self scripterElement.

	aScripter
		checkStep: [ :s | 
			s
				value: [ :aBrTextEditor | aBrTextEditor cursors positions ] equals: #();
				onBrTextEditor ].

	aScripter
		checkStep: [ :s | 
			s
				satisfies: [ :aBrEditor | aBrEditor isFocused not ];
				onSelf ].

	^ aScripter
]

{ #category : #'instance creation' }
BrTextEditorByScripterExamples >> scripterWithScrollableParagraphs [
	<gtExample>
	<return: #BlScripter>
	| anEditor |
	anEditor := BrEditor new
			aptitude: BrGlamorousRegularEditorAptitude;
			padding: BlInsets empty;
			matchParent;
			text: ('First' , String cr , 'Second' , String cr , 'Third' , String cr , 'Fourth'
					, String cr , 'Last') asRopedText.
	^ self scripter
		extent: 200 @ 45;
		element: anEditor;
		yourself
]

{ #category : #'click - adornment element' }
BrTextEditorByScripterExamples >> textWithAdornment [
	<gtExample>
	<return: #BlRunRopedText>
	^ 'Hello world
Next line with ' asRopedText
		, ('adornment' asRopedText
				appendingAdornment: [ BlElement new
						size: 200 @ 100;
						background: (Color gray alpha: 0.2);
						id: #adornment ]) , ' element' asRopedText
]
