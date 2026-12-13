Class {
	#name : #BrFileSelectorExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-File - UI'
}

{ #category : #asserting }
BrFileSelectorExamples >> assertNewFolderButtonVisibleIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The Add directory button is fully visible';
				satisfies: [ :selector | 
						| button |
						button := selector withAllChildrenBreadthFirst
								detect: [ :each | (each isKindOf: BrButton) and: [ each label asString = 'Add directory' ] ]
								ifNone: [ nil ].
						button isNotNil
							and: [ button isVisibleInSpace
									and: [ button withAllParents
											allSatisfy: [ :parent | button isVisibleFullyInParent: parent ] ] ] ]
					description: [ :selector | 'The Add directory button must fit within the visible header' ] ]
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

{ #category : #examples }
BrFileSelectorExamples >> folderCreatedInNarrowSelector [
	<gtExample>
	| scripter expectedFolder |
	scripter := self folderNameEnteredInNarrowSelector.
	expectedFolder := scripter element folder / 'Artwork exports'.
	scripter
		clickStep: [ :step | 
			step
				label: 'Create the named folder';
				// BrFolderCreateWidget;
				/ BrButton ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The selector opens the folder it just created';
				satisfies: [ :selector | expectedFolder isDirectory and: [ selector folder = expectedFolder ] ] ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The new folder editor closes';
				notExists;
				// BrFolderCreateWidget ].
	self assertNewFolderButtonVisibleIn: scripter.
	self assertPathScrolledToRightIn: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderCreatorInNarrowSelector [
	<gtExample>
	| scripter |
	scripter := self newFolderButtonVisibleOnOpen.
	scripter
		clickStep: [ :step | 
			step
				label: 'Open the new folder editor';
				onChildFromBlock: [ :selector | 
					selector withAllChildrenBreadthFirst
						detect: [ :each | (each isKindOf: BrButton) and: [ each label asString = 'Add directory' ] ] ] ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The folder name editor is visible and focused';
				satisfies: [ :label | label isVisibleInSpace and: [ label isFocused ] ];
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> folderNameEnteredInNarrowSelector [
	<gtExample>
	| scripter |
	scripter := self folderCreatorInNarrowSelector.
	scripter
		shortcutStep: [ :step | 
			step
				label: 'Select the suggested folder name';
				combination: BlKeyCombination primaryA;
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	scripter
		typeStep: [ :step | 
			step
				label: 'Enter the new folder name';
				text: 'Artwork exports';
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The folder name editor contains the typed name';
				value: [ :label | label text asString ] equals: 'Artwork exports';
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorExamples >> longFolderNameEnteredInNarrowSelector [
	<gtExample>
	| scripter creator originalHeight name viewport offsetAtEnd |
	scripter := self folderCreatorInNarrowSelector.
	creator := scripter element withAllChildrenBreadthFirst
			detect: [ :each | each isKindOf: BrFolderCreateWidget ].
	originalHeight := creator height.
	viewport := creator label parent.
	name := String new: 80 withAll: $W.
	scripter
		doStep: [ :step | 
			step
				label: 'Narrow the selector while editing';
				block: [ :selector :userData :script | script extent: 180 @ 260 ] ].
	scripter
		shortcutStep: [ :step | 
			step
				label: 'Select the suggested folder name';
				combination: BlKeyCombination primaryA;
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	scripter
		typeStep: [ :step | 
			step
				label: 'Enter a name wider than the folder name editor';
				text: name;
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The folder editor still fits on one line';
				satisfies: [ :widget | widget height <= (originalHeight + 1) ];
				// BrFolderCreateWidget ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The confirmation button remains fully visible';
				satisfies: [ :button | 
					button isVisibleInSpace
						and: [ button withAllParents
								allSatisfy: [ :parent | button isVisibleFullyInParent: parent ] ] ];
				// BrFolderCreateWidget;
				/ BrButton ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The folder name field scrolls to show the caret at the end';
				satisfies: [ :caret | viewport scrollPosition x < 0 and: [ caret isVisibleFullyInParent: viewport ] ];
				// BrFolderCreateWidget;
				// BrCursorElement ].
	offsetAtEnd := viewport scrollPosition x.
	scripter
		shortcutStep: [ :step | 
			step
				label: 'Move the caret to the start of the long folder name';
				combination: BlKeyCombination primaryArrowLeft;
				// BrFolderCreateWidget;
				// BrEditableLabel ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The folder name field follows the caret back to the start';
				satisfies: [ :caret | 
					viewport scrollPosition x > offsetAtEnd
						and: [ caret isVisibleFullyInParent: viewport ] ];
				// BrFolderCreateWidget;
				// BrCursorElement ].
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
	self assertNewFolderButtonVisibleIn: scripter.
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

{ #category : #regressions }
BrFileSelectorExamples >> newFolderButtonVisibleOnOpen [
	<gtExample>
	| scripter |
	scripter := self longPathInNarrowSelector.
	self assertNewFolderButtonVisibleIn: scripter.
	^ scripter
]

{ #category : #regressions }
BrFileSelectorExamples >> newFolderButtonVisibleWhileBrowsingAncestors [
	<gtExample>
	| scripter |
	scripter := self longPathScrolledLeft.
	self assertNewFolderButtonVisibleIn: scripter.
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
	self assertNewFolderButtonVisibleIn: scripter.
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
	self assertNewFolderButtonVisibleIn: scripter.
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
