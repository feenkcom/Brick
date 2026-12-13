Class {
	#name : #BrFileSelectorExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-File - UI'
}

{ #category : #asserting }
BrFileSelectorExamples >> assertColumnsAlignedIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The headings and rows share column bounds and the headings fit side by side';
				satisfies: [ :table | 
					| headers row cells adjacentTitlesFit |
					headers := (table query // #'column-header') anyOne children.
					row := ((table query // BrLabel) all
							detect: [ :label | label text asString = 'Report notes' ]) parent.
					cells := row children.
					adjacentTitlesFit := (1 to: headers size - 1)
							allSatisfy: [ :index | 
								(headers at: index) children first boundsInSpace right
									<= ((headers at: index + 1) boundsInSpace left + 1) ].
					adjacentTitlesFit
						and: [ headers size = cells size
								and: [ (1 to: headers size)
										allSatisfy: [ :index | 
											| headerBounds cellBounds |
											headerBounds := (headers at: index) boundsInSpace.
											cellBounds := (cells at: index) boundsInSpace.
											(cellBounds left - headerBounds left) abs < 1
												and: [ (cellBounds right - headerBounds right) abs < 1 ] ] ] ] ];
				// BrColumnedList ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertCreateFolderHiddenIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'A blank query conceals the Create folder button';
				satisfies: [ :selector | 
					(selector query // #'file-selector-create-folder') result
						noneSatisfy: [ :button | button isVisibleInSpace ] ] ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertCreateFolderVisibleIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The Create folder icon stays visible inside the field';
				satisfies: [ :button | 
					button label asString = 'Create folder'
						and: [ button isVisibleInSpace
								and: [ button withAllParents
										allSatisfy: [ :parent | button isVisibleFullyInParent: parent ] ] ] ];
				// #'file-selector-create-folder' ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertNewlyCreatedFolder: expectedFolder in: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The new directory exists and the selector stays in its parent';
				satisfies: [ :selector | expectedFolder isDirectory and: [ selector folder = expectedFolder parent ] ] ].
	self assertQueryEmptyAndFocusedIn: aScripter.
	self assertCreateFolderHiddenIn: aScripter.
	self assertSelected: expectedFolder in: aScripter.
	aScripter
		assertStep: [ :step | 
			step
				label: 'The newly selected directory is scrolled into view';
				satisfies: [ :table | self table: table showsRowNamed: expectedFolder basename ];
				// BrColumnedList ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertPathScrolledToRightIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The breadcrumb is wider than its viewport';
				satisfies: [ :selector | (self pathViewportIn: selector) scrollMinimum x < 0 ] ].
	aScripter
		assertStep: [ :step | 
			step
				label: 'The breadcrumb is scrolled to its right edge';
				satisfies: [ :selector | 
						| viewport |
						viewport := self pathViewportIn: selector.
						(viewport scrollPosition x - viewport scrollMinimum x) abs <= 1 ]
					description: [ :selector | 
						| viewport |
						viewport := self pathViewportIn: selector.
						'Expected horizontal position {1}, got {2}'
							format: {viewport scrollMinimum x.
									viewport scrollPosition x} ] ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertQueryEmptyAndFocusedIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The query is empty and focused';
				satisfies: [ :editor | editor text isEmpty and: [ editor hasFocus ] ];
				// #'file-selector-query' ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertQueryShadowFocused: aBoolean in: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The field shadow reflects keyboard focus';
				satisfies: [ :editor | 
					| field effect expectedColor |
					field := editor parent parent.
					effect := field effect.
					expectedColor := aBoolean
							ifTrue: [ field theme default focusedShadowColor ]
							ifFalse: [ field theme default defaultShadowColor ].
					(effect isKindOf: BlGaussianShadowEffect)
						and: [ (effect color pixelValueForDepth: 32) = (expectedColor pixelValueForDepth: 32) ] ];
				// #'file-selector-query' ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertRows: fileReferences in: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The rows reflect the query';
				value: [ :table | table items asArray ] equals: fileReferences;
				// BrColumnedList ]
]

{ #category : #asserting }
BrFileSelectorExamples >> assertSelected: aFileReference in: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The list selects the expected entry';
				satisfies: [ :table | 
					| selection |
					selection := table selectedIndices.
					selection size = 1
						and: [ (table items at: selection first) = aFileReference ] ];
				// BrColumnedList ]
]

{ #category : #examples }
BrFileSelectorExamples >> columnHeadersAlignWithRowsAfterResize [
	<gtExample>
	| scripter |
	scripter := self queryFiltersDirectoriesAndAllowedFiles.
	self assertColumnsAlignedIn: scripter.
	scripter
		doStep: [ :step | 
			step
				label: 'Narrow the selector to fit a small popup';
				action: [ :selector | scripter extent: 220 @ 320 ] ].
	scripter pulseUntilReady.
	self assertColumnsAlignedIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> createFolderIconIsInsideQueryField [
	<gtExample>
	| scripter |
	scripter := self longQueryFitsInNarrowSelector.
	scripter
		assertStep: [ :step | 
			step
				label: 'The shaded field contains the query and an icon-only folder action';
				satisfies: [ :selector | 
					| editor viewport field button |
					editor := (selector query // #'file-selector-query') anyOne.
					viewport := editor parent.
					field := viewport parent.
					button := (selector query // #'file-selector-create-folder') anyOne.
					(field effect isKindOf: BlGaussianShadowEffect)
						and: [ button parent == field
								and: [ button icon isNotNil
										and: [ (button withAllChildrenBreadthFirst
												anySatisfy: [ :child | child isKindOf: BrLabel ]) not
												and: [ viewport boundsInSpace right <= button boundsInSpace left ] ] ] ] ] ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> createFolderVisibleWhileBrowsingAncestors [
	<gtExample>
	| scripter |
	scripter := self longPathScrolledLeft.
	self typeQuery: 'Artwork exports' in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> enterAcceptsCurrentFolderByDefault [
	<gtExample>
	| scripter folder accepted |
	scripter := self shortPath.
	folder := scripter element folder.
	accepted := OrderedCollection new.
	scripter element okAction: [ :anEntry | accepted add: anEntry ].
	(scripter keyPress: BlKeyboardKey return) play.
	self assert: accepted asArray equals: {folder}.
	scripter element acceptCurrentFolder: false.
	(scripter keyPress: BlKeyboardKey return) play.
	self assert: accepted asArray equals: {folder}.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> enterAcceptsTheSelectedFile [
	<gtExample>
	| folder file scripter accepted |
	folder := self shortFolder.
	file := folder / 'Report.pdf'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'contents' ].
	scripter := self scripterForFolder: folder extent: 540 @ 320.
	scripter element okAction: [ :aFile | accepted := aFile ].
	self typeQuery: 'report' in: scripter.
	(scripter keyPress: BlKeyboardKey arrowDown) play.
	self assertSelected: file in: scripter.
	(scripter keyPress: BlKeyboardKey return) play.
	scripter
		assertStep: [ :step | 
			step
				label: 'Enter passes the selected file to the caller';
				satisfies: [ :selector | accepted = file and: [ selector folder = folder ] ] ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> enterAcceptsWithResultListFocused [
	<gtExample>
	| folder file scripter accepted |
	folder := self shortFolder.
	file := folder / 'Report.pdf'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'contents' ].
	scripter := self scripterForFolder: folder extent: 540 @ 320.
	scripter element okAction: [ :aFile | accepted := aFile ].
	self typeQuery: 'report' in: scripter.
	scripter
		doStep: [ :step | 
			step
				label: 'Move keyboard focus to the results';
				action: [ :table | table requestFocus ];
				// BrColumnedList ].
	(scripter keyPress: BlKeyboardKey return) play.
	scripter
		assertStep: [ :step | 
			step
				label: 'Enter in the list accepts the selected file';
				satisfies: [ :selector | accepted = file ] ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> enterWithNoMatchesDoesNotAccept [
	<gtExample>
	| folder file scripter accepted |
	folder := self shortFolder.
	file := folder / 'Report.pdf'.
	file writeStreamDo: [ :stream | stream nextPutAll: 'contents' ].
	scripter := self scripterForFolder: folder extent: 540 @ 320.
	scripter element okAction: [ :aFile | accepted := aFile ].
	self typeQuery: 'report' in: scripter.
	(scripter keyPress: BlKeyboardKey arrowDown) play.
	self assertSelected: file in: scripter.
	self pressPrimaryKey: BlKeyboardKey a in: scripter.
	self typeQuery: 'missing' in: scripter.
	self assertRows: #() in: scripter.
	(scripter keyPress: BlKeyboardKey return) play.
	scripter
		assertStep: [ :step | 
			step
				label: 'Enter leaves the selector open when nothing matches';
				satisfies: [ :selector | accepted isNil and: [ selector folder = folder ] ] ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> exactExistingNameDisablesFolderCreation [
	<gtExample>
	| scripter existingFolder |
	existingFolder := (self shortFolder / 'Reports') ensureCreateDirectory.
	scripter := self scripterForFolder: existingFolder parent extent: 540 @ 320.
	self typeQuery: '  Reports  ' in: scripter.
	self assertRows: {existingFolder} in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'An existing name disables creation';
				satisfies: [ :button | button isDisabled ];
				// #'file-selector-create-folder' ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderCreatedInNarrowSelector [
	<gtExample>
	| scripter expectedFolder |
	scripter := self folderNameEnteredInNarrowSelector.
	expectedFolder := scripter element folder / 'Artwork exports'.
	scripter
		clickStep: [ :step | 
			step
				label: 'Click Create folder';
				// #'file-selector-create-folder' ].
	self assertNewlyCreatedFolder: expectedFolder in: scripter.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderCreatedWithPrimaryEnter [
	<gtExample>
	| folder children scripter expectedFolder |
	folder := self shortFolder.
	children := ($a to: $t)
			collect: [ :letter | (folder / ('Report ' , letter asString)) ensureCreateDirectory ].
	scripter := self scripterForFolder: folder extent: 540 @ 240.
	scripter
		assertStep: [ :step | 
			step
				label: 'The last row starts outside the visible list';
				satisfies: [ :table | (self table: table showsRowNamed: children last basename) not ];
				// BrColumnedList ].
	expectedFolder := folder / 'Summary exports'.
	self typeQuery: '  Summary exports  ' in: scripter.
	self pressPrimaryKey: BlKeyboardKey return in: scripter.
	self assertNewlyCreatedFolder: expectedFolder in: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderNameEnteredInNarrowSelector [
	<gtExample>
	| scripter |
	scripter := self longPathInNarrowSelector.
	self assertQueryEmptyAndFocusedIn: scripter.
	self assertCreateFolderHiddenIn: scripter.
	self typeQuery: 'Artwork exports' in: scripter.
	self assertRows: #() in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderNavigationSlidesInBothDirections [
	<gtExample>
	| scripter parent child table origin initial intermediate |
	parent := self shortFolder.
	child := (parent / 'Artwork exports') ensureCreateDirectory.
	scripter := self scripterForFolder: parent extent: 540 @ 320.
	self typeQuery: 'artwork' in: scripter.
	self assertSelected: child in: scripter.
	table := (scripter element query // BrColumnedList) anyOne.
	origin := table boundsInSpace left.
	scripter space time: BlTime simulated.
	[ self pressPrimaryKeyForSlide: BlKeyboardKey arrowRight in: scripter.
	self assert: scripter element folder equals: child.
	initial := table boundsInSpace left - origin.
	self assert: initial > 0.

	scripter time wait: 80 milliseconds.
	scripter pulse.
	intermediate := table boundsInSpace left - origin.
	self assert: (intermediate > 0 and: [ intermediate < initial ]).

	scripter time wait: 1 second.
	scripter pulse.
	self assert: (table boundsInSpace left closeTo: origin).

	self pressPrimaryKeyForSlide: BlKeyboardKey arrowLeft in: scripter.
	self assert: scripter element folder equals: parent.
	initial := table boundsInSpace left - origin.
	self assert: initial < 0.

	scripter time wait: 80 milliseconds.
	scripter pulse.
	intermediate := table boundsInSpace left - origin.
	self assert: (intermediate < 0 and: [ intermediate > initial ]).

	scripter time wait: 1 second.
	scripter pulse.
	self assert: (table boundsInSpace left closeTo: origin) ]
		ensure: [ scripter time wait: 1 second.
			scripter pulse.
			scripter space time: BlTime real ].
	self
		assert: (scripter element query // #'file-selector-results') anyOne children asArray
		equals: {table}.
	self assertSelected: child in: scripter.
	self assertQueryEmptyAndFocusedIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> keyboardNavigationOpensChildAndReturnsToIt [
	<gtExample>
	| scripter parent child |
	parent := self shortFolder.
	child := (parent / 'Artwork exports') ensureCreateDirectory.
	(parent / 'Documents') ensureCreateDirectory.
	scripter := self scripterForFolder: parent extent: 540 @ 320.
	self typeQuery: 'artwork' in: scripter.
	self assertRows: {child} in: scripter.
	(scripter keyPress: BlKeyboardKey arrowDown) play.
	self assertSelected: child in: scripter.
	self pressPrimaryKey: BlKeyboardKey arrowRight in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Primary plus Right opens the selected child';
				value: [ :selector | selector folder ] equals: child ].
	self assertQueryEmptyAndFocusedIn: scripter.
	self assertRows: {parent} in: scripter.

	self typeQuery: 'no matching child' in: scripter.
	self pressPrimaryKey: BlKeyboardKey arrowLeft in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Primary plus Left opens the parent';
				value: [ :selector | selector folder ] equals: parent ].
	self assertQueryEmptyAndFocusedIn: scripter.
	self assertSelected: child in: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> keyboardParentAtRootIsANoOp [
	<gtExample>
	| root child scripter |
	root := FileSystem memory root.
	child := (root / 'Projects') ensureCreateDirectory.
	scripter := self scripterForFolder: root extent: 540 @ 320.
	self assertRows: {child} in: scripter.
	self pressPrimaryKey: BlKeyboardKey arrowLeft in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Primary plus Left keeps the selector at the root';
				value: [ :selector | selector folder ] equals: root ].
	self assertQueryEmptyAndFocusedIn: scripter.
	self assertRows: {child} in: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> keyboardSelectionScrollsIntoView [
	<gtExample>
	| folder children scripter lastChild |
	folder := self shortFolder.
	children := ($a to: $t)
			collect: [ :letter | (folder / ('Report ' , letter asString)) ensureCreateDirectory ].
	lastChild := children last.
	scripter := self scripterForFolder: folder extent: 540 @ 240.
	self typeQuery: 'Report' in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'The last filtered row starts outside the visible list';
				satisfies: [ :table | (self table: table showsRowNamed: lastChild basename) not ];
				// BrColumnedList ].
	children size
		timesRepeat: [ (scripter keyPress: BlKeyboardKey arrowDown) play ].
	self assertSelected: lastChild in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Keyboard selection scrolls the last row into view';
				satisfies: [ :table | self table: table showsRowNamed: lastChild basename ];
				// BrColumnedList ].
	(scripter keyPress: BlKeyboardKey arrowUp) play.
	self assertSelected: (children at: children size - 1) in: scripter.
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorExamples >> longFolderUnder: aFolder [
	| folder |
	folder := aFolder / 'A very long project workspace'
			/ 'Shared design documentation' / 'Published design references'
			/ 'Current release'.
	folder ensureCreateDirectory.
	^ folder
]

{ #category : #examples }
BrFileSelectorExamples >> longPathAfterNavigation [
	<gtExample>
	| scripter folder |
	scripter := self shortPath.
	folder := self longFolderUnder: scripter element folder.
	scripter
		doStep: [ :step | 
			step
				label: 'Navigate from the short path to the long path';
				action: [ :selector | selector folder: folder ] ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The selector has opened the nested folder';
				value: [ :selector | selector folder ] equals: folder ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> longPathAfterResize [
	<gtExample>
	| scripter |
	scripter := self longPathInWideSelector.
	scripter
		doStep: [ :step | 
			step
				label: 'Narrow the selector until the path overflows';
				action: [ :selector | scripter extent: 320 @ 260 ] ].
	scripter pulseUntilReady.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> longPathInNarrowSelector [
	<gtExample>
	^ self
		scripterForFolder: (self longFolderUnder: self shortFolder)
		extent: 320 @ 260
]

{ #category : #examples }
BrFileSelectorExamples >> longPathInWideSelector [
	<gtExample>
	| scripter |
	scripter := self
			scripterForFolder: (self longFolderUnder: self shortFolder)
			extent: 960 @ 260.
	scripter
		assertStep: [ :step | 
			step
				label: 'The long path fits before resizing';
				satisfies: [ :selector | (self pathViewportIn: selector) scrollMinimum x isZero ] ].
	self assertCreateFolderHiddenIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> longPathScrolledLeft [
	<gtExample>
	| scripter |
	scripter := self longPathInNarrowSelector.
	scripter
		doStep: [ :step | 
			step
				label: 'Scroll to the current folder';
				action: [ :selector | (self pathViewportIn: selector) scrollBy: Float infinity @ 0 ] ].
	scripter
		doStep: [ :step | 
			step
				label: 'Scroll left to browse the ancestors';
				action: [ :selector | (self pathViewportIn: selector) scrollBy: Float infinity negated @ 0 ] ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The overflowing path stays at the left while browsing ancestors';
				satisfies: [ :selector | 
					| viewport |
					viewport := self pathViewportIn: selector.
					viewport scrollMinimum x < 0 and: [ viewport scrollPosition x isZero ] ] ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> longQueryFitsInNarrowSelector [
	<gtExample>
	| scripter editor viewport queryRow queryRowHeight name |
	scripter := self scripterForFolder: self shortFolder extent: 220 @ 280.
	editor := (scripter element query // #'file-selector-query') anyOne.
	viewport := editor parent.
	queryRow := viewport parent.
	queryRowHeight := queryRow height.
	name := String new: 80 withAll: $W.
	self typeQuery: name in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'The full query is entered and the query row stays on one line';
				satisfies: [ :queryEditor | 
					queryEditor text asString = name
						and: [ queryRow height <= (queryRowHeight + 1) ] ];
				// #'file-selector-query' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The narrow query viewport scrolls to show the caret at the end';
				satisfies: [ :caret | viewport scrollPosition x < 0 and: [ caret isVisibleFullyInParent: viewport ] ];
				// #'file-selector-query';
				// BrCursorElement ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> nestedNameDoesNotCreateFolders [
	<gtExample>
	| scripter folder |
	scripter := self shortPath.
	folder := scripter element folder.
	self typeQuery: 'Nested/Child' in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'A query with multiple path segments disables Create folder';
				satisfies: [ :button | button isDisabled ];
				// #'file-selector-create-folder' ].
	self pressPrimaryKey: BlKeyboardKey return in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Primary plus Return leaves the current directory intact';
				satisfies: [ :selector | selector folder = folder and: [ (folder / 'Nested') exists not ] ] ].
	^ scripter
]

{ #category : #regressions }
BrFileSelectorExamples >> pathScrolledToRightAfterNavigation [
	<gtExample>
	| scripter |
	scripter := self longPathAfterNavigation.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #regressions }
BrFileSelectorExamples >> pathScrolledToRightAfterResize [
	<gtExample>
	| scripter |
	scripter := self longPathAfterResize.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #regressions }
BrFileSelectorExamples >> pathScrolledToRightOnOpen [
	<gtExample>
	| scripter |
	scripter := self longPathInNarrowSelector.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #accessing }
BrFileSelectorExamples >> pathViewportIn: aSelector [
	| breadcrumb |
	breadcrumb := aSelector withAllChildrenBreadthFirst
			detect: [ :each | each isKindOf: BrBreadcrumb ].
	^ breadcrumb withAllParents
		detect: [ :each | each isKindOf: BlScrollableElement ]
]

{ #category : #private }
BrFileSelectorExamples >> pressPrimaryKey: aKey in: aScripter [
	| primary |
	primary := OSPlatform current primaryModifier asBufferKeys anyOne.
	(aScripter keyDown: primary) play.
	[ aScripter
		keyPressStep: [ :step | 
			step
				key: aKey;
				modifiers: BlKeyModifiers primary ] ]
		ensure: [ (aScripter keyUp: primary) play ]
]

{ #category : #helper }
BrFileSelectorExamples >> pressPrimaryKeyForSlide: aKey in: aScripter [
	| primary |
	primary := OSPlatform current primaryModifier asBufferKeys anyOne.
	(aScripter keyDown: primary) playPulseOnce.
	[ aScripter keyPress
		key: aKey;
		modifiers: BlKeyModifiers primary;
		playPulseOnce ] ensure: [ (aScripter keyUp: primary) playPulseOnce ]
]

{ #category : #examples }
BrFileSelectorExamples >> queryFieldShadowFollowsFocus [
	<gtExample>
	| scripter |
	scripter := self queryFiltersDirectoriesAndAllowedFiles.
	self assertQueryShadowFocused: true in: scripter.
	scripter
		doStep: [ :step | 
			step
				label: 'Move focus from the query to the results';
				action: [ :table | table requestFocus ];
				// BrColumnedList ].
	self assertQueryShadowFocused: false in: scripter.
	scripter
		doStep: [ :step | 
			step
				label: 'Return focus to the query';
				action: [ :editor | editor requestFocus ];
				// #'file-selector-query' ].
	self assertQueryShadowFocused: true in: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> queryFiltersDirectoriesAndAllowedFiles [
	<gtExample>
	| folder matchingDirectory otherDirectory matchingFile rejectedFile otherFile scripter |
	folder := self shortFolder.
	matchingDirectory := (folder / 'Report notes') ensureCreateDirectory.
	otherDirectory := (folder / 'Artwork') ensureCreateDirectory.
	matchingFile := folder / 'Annual Report.pdf'.
	rejectedFile := folder / 'Rejected report.tmp'.
	otherFile := folder / 'Budget.pdf'.
	{matchingFile.
		rejectedFile.
		otherFile}
		do: [ :file | file writeStreamDo: [ :stream | stream nextPutAll: 'contents' ] ].
	scripter := self scripterForFolder: folder extent: 540 @ 320.
	scripter
		doStep: [ :step | 
			step
				label: 'Allow PDF files';
				action: [ :selector | selector fileFilterBlock: [ :file | file extension = 'pdf' ] ] ].
	self
		assertRows: {folder parent.
				otherDirectory.
				matchingDirectory.
				matchingFile.
				otherFile}
		in: scripter.
	self typeQuery: '  rEpOrT  ' in: scripter.
	self
		assertRows: {matchingDirectory.
				matchingFile}
		in: scripter.
	self assertCreateFolderVisibleIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> recognizesExistingPastedPaths [
	<gtExample>
	| selector directory |
	selector := BrFileSelector new folder: self shortFolder.
	directory := FileLocator imageDirectory asFileReference.
	self assert: (selector existingPathFrom: directory fullName) equals: directory.
	self assert: (selector existingPathFrom: 'Annual report') isNil.
	self assert: (selector existingPathFrom: '') isNil.
	^ selector
]

{ #category : #examples }
BrFileSelectorExamples >> refreshKeepsQueryAndSelectedReference [
	<gtExample>
	| folder first selected added scripter |
	folder := self shortFolder.
	first := (folder / 'Report Alpha') ensureCreateDirectory.
	selected := (folder / 'Report Beta') ensureCreateDirectory.
	added := folder / 'Report 00'.
	scripter := self scripterForFolder: folder extent: 540 @ 320.
	self typeQuery: 'report' in: scripter.
	self assertSelected: first in: scripter.
	(scripter keyPress: BlKeyboardKey arrowDown) play.
	self assertSelected: selected in: scripter.
	scripter
		doStep: [ :step | 
			step
				label: 'Refresh after an entry appears before the selection';
				action: [ :selector | 
					added ensureCreateDirectory.
					selector updateDisplay ] ].
	self
		assertRows: {added.
				first.
				selected}
		in: scripter.
	self assertSelected: selected in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'The typed query survives refreshing';
				value: [ :editor | editor text asString ] equals: 'report';
				// #'file-selector-query' ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> reversingFolderNavigationReplacesSlide [
	<gtExample>
	| scripter parent child table origin |
	parent := self shortFolder.
	child := (parent / 'Artwork exports') ensureCreateDirectory.
	scripter := self scripterForFolder: parent extent: 540 @ 320.
	self typeQuery: 'artwork' in: scripter.
	self assertSelected: child in: scripter.
	table := (scripter element query // BrColumnedList) anyOne.
	origin := table boundsInSpace left.
	scripter space time: BlTime simulated.
	[ self pressPrimaryKeyForSlide: BlKeyboardKey arrowRight in: scripter.
	scripter time wait: 80 milliseconds.
	scripter pulse.
	self assert: table boundsInSpace left > origin.

	self pressPrimaryKeyForSlide: BlKeyboardKey arrowLeft in: scripter.
	self assert: scripter element folder equals: parent.
	self assert: table boundsInSpace left < origin.

	scripter time wait: 140 milliseconds.
	scripter pulse.
	self assert: table boundsInSpace left < origin.

	scripter time wait: 1 second.
	scripter pulse.
	self assert: (table boundsInSpace left closeTo: origin) ]
		ensure: [ scripter time wait: 1 second.
			scripter pulse.
			scripter space time: BlTime real ].
	self
		assert: (scripter element query // #'file-selector-results') anyOne children asArray
		equals: {table}.
	self assertSelected: child in: scripter.
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorExamples >> scripterForFolder: aFolder extent: anExtent [
	^ BlScripter new
		extent: anExtent;
		element: (BrFileSelector new folder: aFolder);
		yourself
]

{ #category : #fixtures }
BrFileSelectorExamples >> shortFolder [
	| folder |
	folder := FileSystem memory root / 'Projects'.
	folder ensureCreateDirectory.
	^ folder
]

{ #category : #examples }
BrFileSelectorExamples >> shortPath [
	<gtExample>
	| scripter |
	scripter := self scripterForFolder: self shortFolder extent: 320 @ 260.
	self assertQueryEmptyAndFocusedIn: scripter.
	self assertCreateFolderHiddenIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> slideImageExportWithLongPath [
	<gtExample>
	<return: #BlScripter>
	| scripter |
	scripter := BlScripter new
			extent: 440 @ 320;
			element: (BrSlideImageExport new folder: (self longFolderUnder: self shortFolder));
			yourself.
	self assertPathScrolledToRightIn: scripter.
	self assertCreateFolderHiddenIn: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'The export settings show their defaults';
				value: [ :export | 
						{export imageFormat.
							export imageWidth.
							export imageHeight.
							export exportRange} ]
					equals: #('JPEG' '1920' '1080' 'All') ].
	^ scripter
]

{ #category : #private }
BrFileSelectorExamples >> table: aTable showsRowNamed: aName [
	^ aTable withAllChildrenBreadthFirst
		anySatisfy: [ :each | 
			(each isKindOf: BrLabel)
				and: [ each text asString = aName
						and: [ each withAllParents
								allSatisfy: [ :parent | each isVisibleFullyInParent: parent ] ] ] ]
]

{ #category : #private }
BrFileSelectorExamples >> typeQuery: aString in: aScripter [
	aScripter
		typeStep: [ :step | 
			step
				label: 'Type a name in the query';
				text: aString;
				// #'file-selector-query' ]
]
