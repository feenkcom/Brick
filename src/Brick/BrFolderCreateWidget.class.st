Class {
	#name : #BrFolderCreateWidget,
	#superclass : #BrWidgetContainer,
	#traits : 'TBrLayoutAlignable',
	#classTraits : 'TBrLayoutAlignable classTrait',
	#instVars : [
		'folder',
		'container',
		'label',
		'button',
		'onFolderCreated'
	],
	#category : #Brick
}

{ #category : #accessing }
BrFolderCreateWidget >> createButton [
	^ BrButton new
				icon: BrGlamorousVectorIcons accept;
				aptitude: (BrGlamorousButtonRectangularAptitude new + BrGlamorousButtonIconAptitude new+BrGlamorousButtonExteriorAptitude new);
				disable
]

{ #category : #accessing }
BrFolderCreateWidget >> createLabel [
	^ BrEditableLabel new
		aptitude: BrGlamorousEditableLabelAptitude new glamorousRegularFontAndSize;
		switchToEditor;
		addShortcut: (BlShortcutWithAction new
				name: 'Accept';
				description: 'Accepts the current edition.';
				combination: BlKeyCombination enter;
				action: [ :anEvent | anEvent target acceptEdition ]);
		text: 'Double click me'
]

{ #category : #initialization }
BrFolderCreateWidget >> createLabelViewport [
	^ BlScrollableElement new
		constraintsDo: [ :c | 
			c horizontal matchParent.
			c vertical fitContent ];
		addChild: label;
		when: BlElementLayoutComputedEvent
			do: [ :anEvent | self revealLabelCursorIn: anEvent currentTarget ];
		yourself
]

{ #category : #accessing }
BrFolderCreateWidget >> defaultFolderName: anObject [ 
	label text: anObject.
	(folder / anObject) exists ifFalse: [button enable]; ifTrue:[button disable].
]

{ #category : #accessing }
BrFolderCreateWidget >> folder: aFolderReference [
	folder := aFolderReference
]

{ #category : #accessing }
BrFolderCreateWidget >> initialize [
	super initialize.

	self viewModel: BrWidgetModel new.
	self layout: BlLinearLayout horizontal.
	self aptitude: BrLayoutAlignmentStatelessAptitude new.

	self hMatchParent.
	self vFitContent.
	self alignCenter.

	label := self createLabel.
	button := self createButton.
	self addChild: self createLabelViewport.
	self addChild: button.
	label editor
		when: BrTextEditorModifiedEvent
		do: [ :anEvent | self onTextEditorModifiedEvent: anEvent ].
	button
		action: [ (folder / label text asString) ensureCreateDirectory.
			button disable.
			onFolderCreated
				ifNotNil: [ onFolderCreated cull: folder / label text asString ] ]
]

{ #category : #accessing }
BrFolderCreateWidget >> label [
	^ label
]

{ #category : #accessing }
BrFolderCreateWidget >> label: anObject [
	label := anObject
]

{ #category : #accessing }
BrFolderCreateWidget >> onFolderCreated: aBlock [
	onFolderCreated := aBlock.
]

{ #category : #'private - event handling' }
BrFolderCreateWidget >> onTextEditorModifiedEvent: anEvent [
	| newDirectoryName |
	newDirectoryName := anEvent text asString trimBoth.

	(folder fileSystem pathFromString: newDirectoryName) isAbsolute
		ifTrue: [ button disable.
			^ self ].

	^ (folder / newDirectoryName) exists
		ifTrue: [ button disable ];
		ifFalse: [ button enable ]
]

{ #category : #accessing }
BrFolderCreateWidget >> requestLabelFocus [
	label requestFocus.
]

{ #category : #private }
BrFolderCreateWidget >> revealLabelCursorIn: aViewport [
	| cursor cursorBounds viewportBounds |
	label hasFocus ifFalse: [ ^ self ].
	cursor := label withAllChildrenBreadthFirst
			detect: [ :each | each isKindOf: BrCursorElement ]
			ifNone: [ ^ self ].
	cursorBounds := cursor boundsInSpace.
	viewportBounds := aViewport boundsInSpace.
	cursorBounds right > viewportBounds right
		ifTrue: [ ^ aViewport scrollBy: (cursorBounds right - viewportBounds right) @ 0 ].
	cursorBounds left < viewportBounds left
		ifTrue: [ aViewport scrollBy: (cursorBounds left - viewportBounds left) @ 0 ]
]
