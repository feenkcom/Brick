"
BrFileSelector provides a widget for executing a custom action on the selected file.

The list of files displayed, button label and selection action can all be specified, see key messages below.

While the default label of the accept button is 'OK', this should be changed to indicate the actual action that will be taken, e.g. 'Load file'.

## Public API and Key Messages

- fileFilterBlock: 	A one-parameter block that is passed in as the argument to the #select: for filtering the displayed files.  Default = display all files.
- folder: 	The initial directory to display.  Default = working directory. 
- buttonLabel: 	The label to display on the load / select button.  Default = 'OK'.
- loadAction: 	A one-parameter block that is called with the selected file reference when the button is pressed.

   One simple example is simply gorgeous.
 
## Internal Representation and Key Implementation Points.

### Instance Variables

	breadcrumb:			<BrBreadcrumb>
	fileFilterBlock:	<BlockClosure>
	folder:				<FileReference>
	items:					<OrderedCollection>
	okAction:				<BlockClosure>
	okButton:				<BrButton>
	table:					<BrColumnedList>


### Implementation Points

"
Class {
	#name : #BrFileSelector,
	#superclass : #BrVerticalPane,
	#instVars : [
		'folder',
		'table',
		'breadcrumb',
		'fileFilterBlock',
		'okButton',
		'okAction',
		'queryEditor',
		'createFolderButton',
		'creationStatus',
		'folderItems',
		'updatingResults',
		'acceptCurrentFolder',
		'tableViewport',
		'folderSlide'
	],
	#category : #'Brick-File - UI'
}

{ #category : #accessing }
BrFileSelector >> acceptCurrentFolder: aBoolean [
	acceptCurrentFolder := aBoolean.
	self refreshAcceptance
]

{ #category : #private }
BrFileSelector >> acceptSelection [
	self canAcceptSelection ifTrue: [ self executeAction ]
]

{ #category : #initialization }
BrFileSelector >> addShortcut: aCombination named: aName repeatable: isRepeatable do: aBlock to: anElement [
	anElement
		addShortcut: (BlShortcutWithAction new
				name: aName;
				combination: aCombination;
				overrideChildren: true;
				repeatable: isRepeatable;
				action: aBlock)
]

{ #category : #initialization }
BrFileSelector >> buildUI [
	| pathHeader queryRow alignedButton |
	pathHeader := self createPathHeader.
	queryRow := self createQueryRow.
	table := self createTable.
	tableViewport := BrFrame new
			id: #'file-selector-results';
			matchParent;
			clipChildren: true;
			addChild: table;
			yourself.
	alignedButton := self createOkButton.
	self matchParent.
	self
		addChildren: {pathHeader.
				queryRow.
				tableViewport.
				alignedButton}
]

{ #category : #accessing }
BrFileSelector >> buttonId: anId [
	"Set the button's ID"

	okButton id: anId
]

{ #category : #accessing }
BrFileSelector >> buttonLabel: aString [
	"Set the button's label"

	okButton label: aString
]

{ #category : #testing }
BrFileSelector >> canAcceptSelection [
	^ self selectedResult notNil
		or: [ acceptCurrentFolder and: [ self queryText isEmpty ] ]
]

{ #category : #private }
BrFileSelector >> canSlideResults [
	^ tableViewport notNil
		and: [ tableViewport isAttachedToSceneGraph
				and: [ table width > 0 and: [ table height > 0 ] ] ]
]

{ #category : #private }
BrFileSelector >> clearCreationStatus [
	creationStatus visibility: BlVisibility gone
]

{ #category : #private }
BrFileSelector >> clearQuery [
	queryEditor text: self emptyQueryText.
	self clearCreationStatus
]

{ #category : #accessing }
BrFileSelector >> clearSelection [
	table deselectAll
]

{ #category : #private }
BrFileSelector >> computeFolderItems [
	| directories files |
	directories := folder directories sorted: [ :a :b | a basename < b basename ].
	files := (folder files select: fileFilterBlock)
			sorted: [ :a :b | a basename < b basename ].
	^ directories , files
]

{ #category : #private }
BrFileSelector >> computeFolderParents [
	^ folder withParents
]

{ #category : #private }
BrFileSelector >> createBreadcrumb [
	^ BrBreadcrumb new
		fitContent;
		aptitude: (BrGlamorousBreadcrumbAptitude new
				separator: [ BrLabel new
						aptitude: (BrGlamorousMetadataLabelAptitude new
								glamorousRegularSmallSize;
								thin);
						text: '/';
						margin: (BlInsets left: 2 right: 2) ])
]

{ #category : #private }
BrFileSelector >> createFolderFromQuery [
	| target |
	target := self folderToCreate.
	(target isNil or: [ target exists ]) ifTrue: [ ^ self ].
	[ target createDirectory ]
		on: FileException
		do: [ :error | 
			creationStatus
				text: ('Could not create folder: {1}' format: {error messageText});
				visibility: BlVisibility visible.
			self updateCreateFolderButton.
			queryEditor requestFocus.
			^ self ].
	self clearSelection.
	self clearQuery.
	self updateDisplay.
	self selectResultAutomatically: target.
	queryEditor requestFocus
]

{ #category : #private }
BrFileSelector >> createOkButton [
	| alignedButton |
	okButton := BrButton new
			aptitude: BrGlamorousButtonWithLabelAptitude new;
			label: 'OK';
			action: [ self acceptSelection ];
			disable;
			yourself.
	alignedButton := BlElement new
			layout: BlLinearLayout horizontal alignTopRight;
			padding: (BlInsets top: 15);
			constraintsDo: [ :c | 
				c horizontal matchParent.
				c vertical exact: 40 ];
			addChild: okButton.
	^ alignedButton
]

{ #category : #initialization }
BrFileSelector >> createPathHeader [
	breadcrumb := self createBreadcrumb.
	^ self createScrollPane
]

{ #category : #initialization }
BrFileSelector >> createQueryEditor [
	| editor |
	editor := BrEditor new
			id: #'file-selector-query';
			fitContent;
			aptitude: BrGlamorousRegularEditorAptitude;
			padding: (BlInsets
					top: 7
					right: 10
					bottom: 7
					left: 10);
			inputFilter: BrTextEditorNoLineBreakInputFilter new;
			beEditable;
			text: self emptyQueryText;
			yourself.
	editor editor
		when: BrTextEditorModifiedEvent
		do: [ :anEvent | 
			self clearCreationStatus.
			self updateResults ].
	^ editor
]

{ #category : #initialization }
BrFileSelector >> createQueryRow [
	| viewport field |
	queryEditor := self createQueryEditor.
	viewport := self createQueryViewport.
	createFolderButton := BrButton new
			id: #'file-selector-create-folder';
			aptitude: BrGlamorousButtonWithIconAptitude;
			beSmallSize;
			label: 'Create folder';
			icon: BrGlamorousVectorIcons add;
			margin: (BlInsets left: 4);
			constraintsDo: [ :c | c linear vertical alignCenter ];
			action: [ self createFolderFromQuery ];
			visibility: BlVisibility gone;
			yourself.
	creationStatus := BrLabel new
			aptitude: BrGlamorousLabelAptitude;
			visibility: BlVisibility gone;
			yourself.
	field := BrHorizontalPane new
			hMatchParent;
			vFitContent;
			geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
			background: self theme default contentBackground;
			margin: (BlInsets all: 4);
			padding: (BlInsets right: 4);
			addAptitude: BrGlamorousFocusableShadowAptitude;
			addChildren: {viewport.
					createFolderButton};
			yourself.
	^ BrVerticalPane new
		hMatchParent;
		vFitContent;
		addChildren: {field.
				creationStatus};
		yourself
]

{ #category : #initialization }
BrFileSelector >> createQueryViewport [
	| viewport |
	viewport := BlScrollableElement new
			constraintsDo: [ :c | 
				c horizontal matchParent.
				c vertical fitContent ];
			addChild: queryEditor;
			when: BlClickEvent do: [ :anEvent | queryEditor requestFocus ];
			when: BlElementLayoutComputedEvent
				do: [ :anEvent | self revealQueryCursorIn: anEvent currentTarget ];
			yourself.
	self installNavigationShortcutsOn: viewport.
	self
		addShortcut: BlKeyCombination arrowUp
		named: 'Select previous result'
		repeatable: true
		do: [ :anEvent | self selectPreviousResult ]
		to: viewport.
	self
		addShortcut: BlKeyCombination arrowDown
		named: 'Select next result'
		repeatable: true
		do: [ :anEvent | self selectNextResult ]
		to: viewport.
	^ viewport
]

{ #category : #initialization }
BrFileSelector >> createScrollPane [
	| lastFolder lastWidth |
	^ BrScrollPane new
		aptitude: BrScrollPaneAptitude;
		hMatchParent;
		vFitContent;
		content: breadcrumb;
		when: BlElementLayoutComputedEvent
			do: [ :anEvent | 
				| pane width |
				pane := anEvent currentTarget.
				width := pane width.
				(lastFolder ~= folder or: [ lastWidth ~= width ])
					ifTrue: [ lastFolder := folder.
						lastWidth := width.
						pane scrollBy: Float infinity @ 0 ] ];
		yourself
]

{ #category : #private }
BrFileSelector >> createTable [
	| aTable |
	aTable := BrColumnedList new.
	aTable
		rowStencil: (BrGlamorousColumnedListSelectableRowElementStencilBuilder new
				cellSpacing: aTable cellSpacing;
				padding: (BlInsets top: 3 bottom: 3));
		padding: (BlInsets top: 12 bottom: 6);
		matchParent.	"icon column"
	aTable column
		title: 'Icon' translated;
		width: 32;
		stencil: [ :each | 
			each isDirectory
				ifTrue: [ BrGlamorousVectorIcons folder ]
				ifFalse: [ BrGlamorousVectorIcons file ] ].
	aTable column
		title: 'Name' translated;
		weight: 0.48;
		cellStencil: [ :each | BrLabel new aptitude: BrGlamorousLabelAptitude new ];
		dataBinder: [ :aLabel :eachItem | 
			aLabel
				text: ((folder isChildOf: eachItem)
						ifTrue: [ '..' ]
						ifFalse: [ eachItem basename asString ]) ].
	aTable column
		title: 'Size' translated;
		weight: 0.19;
		cellStencil: [ :each | BrLabel new aptitude: BrGlamorousLabelAptitude new ];
		dataBinder: [ :aLabel :eachItem | 
			aLabel
				text: (eachItem isDirectory
						ifTrue: [ '-' ]
						ifFalse: [ [ eachItem humanReadableSize ]
								on: FileException
								do: [ :anException | anException return: '? B' ] ]) ].
	aTable column
		title: 'Modified' translated;
		weight: 0.33;
		cellStencil: [ :each | BrLabel new aptitude: BrGlamorousLabelAptitude new ];
		dataBinder: [ :aLabel :eachItem | 
			aLabel
				text: ([ String
						streamContents: [ :s | 
							eachItem creationTime printYMDOn: s.
							s nextPut: Character space.
							eachItem creationTime printHMSOn: s ] ]
						on: FileException
						do: [ :anException | anException return: '?' ]) ].

	aTable
		when: BrSelectionDoubleClicked
		do: [ :anEvent | self openSelectedFolder ].
	aTable
		when: BrSelectionChanged
		do: [ :anEvent | self isUpdatingResults ifFalse: [ self refreshAcceptance ] ].
	aTable withHeaders.
	self installNavigationShortcutsOn: aTable.
	^ aTable
]

{ #category : #private }
BrFileSelector >> emptyQueryText [
	| hint |
	hint := 'filter or create' asRopedText.
	hint foreground: self theme label metadataTextForeground.
	^ '' asRopedText attribute: (BrGhostTextAttribute for: hint)
]

{ #category : #private }
BrFileSelector >> executeAction [
	^ self okAction cull: (self selectedResult ifNil: [ folder ]) cull: okButton
]

{ #category : #private }
BrFileSelector >> existingPathFrom: aString [
	| path |
	aString ifEmpty: [ ^ nil ].
	[ path := (aString beginsWith: '~/')
			ifTrue: [ (FileLocator home / (aString allButFirst: 2)) asFileReference ]
			ifFalse: [ aString asFileReference ].
	(path isAbsolute or: [ aString includes: $/ ]) ifFalse: [ ^ nil ].
	path exists ifTrue: [ ^ path ] ] on: FileException do: [ :error | ^ nil ].
	^ nil
]

{ #category : #accessing }
BrFileSelector >> file: aFileReference [
	| aFile |
	aFileReference isFile ifFalse: [ ^ self ].
	aFile := aFileReference asAbsolute canonicalize.
	self folder: aFile parent.
	self queryText
		ifNotEmpty: [ self clearQuery.
			self updateResults ].
	self clearSelection.
	self selectResult: aFile
]

{ #category : #accessing }
BrFileSelector >> fileFilterBlock [
	^ fileFilterBlock
]

{ #category : #accessing }
BrFileSelector >> fileFilterBlock: aBlockClosure [

	fileFilterBlock := aBlockClosure.
	self updateDisplay.
]

{ #category : #private }
BrFileSelector >> finishFolderSlide [
	folderSlide := nil.
	table transformDo: [ :transform | transform translateBy: 0 @ 0 ].
	tableViewport removeChildNamed: #'file-selector-outgoing-results'
]

{ #category : #accessing }
BrFileSelector >> folder [
	^ folder
]

{ #category : #accessing }
BrFileSelector >> folder: aFileReference [
	| destination |
	aFileReference isDirectory ifFalse: [ ^ self ].
	destination := aFileReference asAbsolute canonicalize.
	folder = destination ifTrue: [ ^ self ].
	self stopFolderSlide.
	folder := destination.
	folderItems := #().
	self clearQuery.
	self clearSelection.
	self updateBreadcrumb.
	self updateDisplay
]

{ #category : #private }
BrFileSelector >> folderToCreate [
	| name path |
	name := self queryText.
	(name isEmpty
		or: [ name = '.'
				or: [ name = '..' or: [ (name includes: $/) or: [ name includes: Character null ] ] ] ])
		ifTrue: [ ^ nil ].
	path := folder fileSystem pathFromString: name.
	(path isAbsolute or: [ path segments size ~= 1 ]) ifTrue: [ ^ nil ].
	^ folder / name
]

{ #category : #initialization }
BrFileSelector >> initialize [
	super initialize.
	fileFilterBlock := [ :entry | true ].
	okAction := [ :anElement |  ].
	folderItems := #().
	updatingResults := false.
	acceptCurrentFolder := true.
	self buildUI.
	self matchParent.
	self folder: '.' asFileReference.
	queryEditor requestFocus
]

{ #category : #initialization }
BrFileSelector >> installNavigationShortcutsOn: anElement [
	self
		addShortcut: BlKeyCombination primaryArrowRight
		named: 'Open selected folder'
		repeatable: false
		do: [ :anEvent | self openSelectedFolder ]
		to: anElement.
	self
		addShortcut: BlKeyCombination primaryArrowLeft
		named: 'Open parent folder'
		repeatable: false
		do: [ :anEvent | self openParentFolder ]
		to: anElement.
	self
		addShortcut: BlKeyCombination primaryReturn
		named: 'Create folder'
		repeatable: false
		do: [ :anEvent | self createFolderFromQuery ]
		to: anElement.
	self
		addShortcut: BlKeyCombination return
		named: 'Accept selection'
		repeatable: false
		do: [ :anEvent | self acceptSelection ]
		to: anElement.
	self
		addShortcut: BlKeyCombination primaryV
		named: 'Paste path or filter text'
		repeatable: false
		do: [ :anEvent | self onPaste: anEvent ]
		to: anElement
]

{ #category : #testing }
BrFileSelector >> isUpdatingResults [
	^ updatingResults
]

{ #category : #private }
BrFileSelector >> navigateToFolder: aFolder [
	| destination direction outgoing |
	destination := aFolder asAbsolute canonicalize.
	(destination ~= folder and: [ destination isDirectory ])
		ifTrue: [ self stopFolderSlide.
			direction := self slideDirectionToFolder: destination.
			(direction isZero not and: [ self canSlideResults ])
				ifTrue: [ outgoing := (SkiaImage fromForm: table asSpartaForm) asElement.
					outgoing preventMeAndChildrenMouseEvents ].
			self folder: destination.
			(folder = destination and: [ outgoing notNil ])
				ifTrue: [ self slideInResultsFrom: direction withOutgoing: outgoing ] ].
	queryEditor requestFocus
]

{ #category : #accessing }
BrFileSelector >> okAction [
	^ okAction
]

{ #category : #accessing }
BrFileSelector >> okAction: anObject [
	okAction := anObject
]

{ #category : #private }
BrFileSelector >> onPaste: anEvent [
	| path |
	path := self existingPathFrom: Clipboard clipboardText asString trimBoth.
	path ifNil: [ ^ anEvent consumed: false ].
	path isDirectory
		ifTrue: [ self navigateToFolder: path ]
		ifFalse: [ self file: path.
			queryEditor requestFocus ]
]

{ #category : #private }
BrFileSelector >> openParentFolder [
	| child |
	folder isRoot ifTrue: [ ^ self ].
	child := folder.
	self navigateToFolder: folder parent.
	self selectResultAutomatically: child
]

{ #category : #private }
BrFileSelector >> openSelectedFolder [
	self selectedResult
		ifNotNil: [ :entry | entry isDirectory ifTrue: [ self navigateToFolder: entry ] ]
]

{ #category : #private }
BrFileSelector >> queryText [
	^ queryEditor text asString trimBoth
]

{ #category : #private }
BrFileSelector >> refreshAcceptance [
	self canAcceptSelection
		ifTrue: [ okButton enable ]
		ifFalse: [ okButton disable ]
]

{ #category : #private }
BrFileSelector >> resultsMatching: aQuery [
	aQuery
		ifNotEmpty: [ ^ folderItems
				select: [ :each | each basename includesSubstring: aQuery caseSensitive: false ] ].
	folder isRoot ifTrue: [ ^ folderItems ].
	^ {folder parent} , folderItems
]

{ #category : #private }
BrFileSelector >> revealQueryCursorIn: aViewport [
	| cursor cursorBounds viewportBounds |
	queryEditor hasFocus ifFalse: [ ^ self ].
	cursor := queryEditor withAllChildrenBreadthFirst
			detect: [ :each | each isKindOf: BrCursorElement ]
			ifNone: [ ^ self ].
	cursorBounds := cursor boundsInSpace.
	viewportBounds := aViewport boundsInSpace.
	cursorBounds right > viewportBounds right
		ifTrue: [ ^ aViewport scrollBy: (cursorBounds right - viewportBounds right) @ 0 ].
	cursorBounds left < viewportBounds left
		ifTrue: [ aViewport scrollBy: (cursorBounds left - viewportBounds left) @ 0 ]
]

{ #category : #private }
BrFileSelector >> selectNextResult [
	table items ifEmpty: [ ^ self ].
	table
		selectNext;
		scrollToSelection
]

{ #category : #private }
BrFileSelector >> selectPreviousResult [
	table items ifEmpty: [ ^ self ].
	table
		selectPrevious;
		scrollToSelection
]

{ #category : #private }
BrFileSelector >> selectResult: aFileReference [
	| index |
	index := table items indexOf: aFileReference.
	index isZero ifTrue: [ ^ self ].
	table
		selectOne: index;
		scrollToSelection
]

{ #category : #private }
BrFileSelector >> selectResultAutomatically: anEntry [
	updatingResults := true.
	[ self selectResult: anEntry ] ensure: [ updatingResults := false ].
	self refreshAcceptance
]

{ #category : #private }
BrFileSelector >> selectedResult [
	table selectedItemDo: [ :entry | ^ entry ].
	^ nil
]

{ #category : #private }
BrFileSelector >> slideAnimationFor: anElement to: aPoint [
	^ (BlTransformAnimation translate: aPoint)
		absolute;
		target: anElement;
		duration: 200 milliseconds;
		easing: BlDecelerateInterpolator default;
		yourself
]

{ #category : #private }
BrFileSelector >> slideDirectionToFolder: aFolder [
	(aFolder withParents includes: folder) ifTrue: [ ^ 1 ].
	(folder withParents includes: aFolder) ifTrue: [ ^ -1 ].
	^ 0
]

{ #category : #private }
BrFileSelector >> slideInResultsFrom: aDirection withOutgoing: anElement [
	| offset slide |
	offset := (tableViewport width * aDirection) @ 0.
	table transformDo: [ :transform | transform translateBy: offset ].
	tableViewport addChild: anElement as: #'file-selector-outgoing-results'.
	slide := BlParallelAnimation
			with: {self slideAnimationFor: table to: 0 @ 0.
					self slideAnimationFor: anElement to: offset negated}.
	folderSlide := slide.
	slide onFinishedDo: [ folderSlide == slide ifTrue: [ self finishFolderSlide ] ].
	tableViewport addAnimation: slide
]

{ #category : #private }
BrFileSelector >> stopFolderSlide [
	| slide |
	slide := folderSlide ifNil: [ ^ self ].
	self finishFolderSlide.
	tableViewport dequeueTask: slide.
	slide stopIfRunning
]

{ #category : #private }
BrFileSelector >> updateBreadcrumb [
	breadcrumb removeAllItems.
	self computeFolderParents
		do: [ :eachSegment | 
			breadcrumb
				addItem: (BrEditor new
						aptitude: (BrGlamorousRegularEditorAptitude new
								glamorousRegularSmallSize;
								foreground: self theme label metadataTextForeground)
								+ (BrStyleCommonAptitude new
										default: [ :aStyle | aStyle border: BlBorder empty ];
										hovered: [ :aStyle | 
											aStyle
												border: (BlBorder paint: BrGlamorousColors focusedEditorBorderColor width: 1) ]);
						padding: (BlInsets
								top: 2
								left: 5
								bottom: 2
								right: 5);
						geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
						text: eachSegment basename;
						beReadOnlyWithoutSelection;
						when: BlClickEvent
							do: [ :anEvent | 
								anEvent modifiers isPrimaryModifier
									ifFalse: [ anEvent consumed: true.
										self navigateToFolder: eachSegment ] ]) ]
]

{ #category : #private }
BrFileSelector >> updateCreateFolderButton [
	| target |
	self queryText isEmpty
		ifTrue: [ createFolderButton visibility: BlVisibility gone.
			^ self ].
	createFolderButton visibility: BlVisibility visible.
	target := self folderToCreate.
	(target notNil and: [ target exists not ])
		ifTrue: [ createFolderButton enable ]
		ifFalse: [ createFolderButton disable ]
]

{ #category : #private }
BrFileSelector >> updateDisplay [
	folderItems := self computeFolderItems.
	self updateResults
]

{ #category : #private }
BrFileSelector >> updateResults [
	| previous query results |
	previous := self selectedResult.
	query := self queryText.
	results := self resultsMatching: query.
	updatingResults := true.
	[ table deselectAll.
	table items: results.
	(results includes: previous)
		ifTrue: [ self selectResult: previous ]
		ifFalse: [ (query notEmpty and: [ results notEmpty ])
				ifTrue: [ table
						selectFirst;
						scrollToSelection ] ] ] ensure: [ updatingResults := false ].
	self updateCreateFolderButton.
	self refreshAcceptance
]
