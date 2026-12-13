Class {
	#name : #BrFileSelectorDropdownExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-File - UI'
}

{ #category : #asserting }
BrFileSelectorDropdownExamples >> assertDropdownClosedIn: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The host removes the file selector after acceptance';
				onSpaceRoot;
				// BrFileSelector;
				notExists ]
]

{ #category : #examples }
BrFileSelectorDropdownExamples >> enterAcceptsCurrentFolderInDirectoryDropdown [
	<gtExample>
	| folder scripter acceptButton |
	folder := FileSystem memory root.
	scripter := self openDropdownOn: folder.
	acceptButton := (scripter root query // #'example-file-selector-accept') anyOne.
	self pressEnterIn: scripter.
	self assertDropdownClosedIn: scripter.
	self
		assert: scripter model asArray
		equals: {{folder.
					acceptButton.
					true}}.
	^ scripter
]

{ #category : #examples }
BrFileSelectorDropdownExamples >> enterAcceptsSelectionAndClosesDropdown [
	<gtExample>
	| folder file scripter acceptButton |
	folder := self folderWithFile.
	file := folder / 'readme.txt'.
	scripter := self
			openDropdownOn: folder
			configure: [ :selector | selector acceptCurrentFolder: false ].
	acceptButton := (scripter root query // #'example-file-selector-accept') anyOne.
	self typeQuery: 'readme' in: scripter.
	self pressEnterIn: scripter.
	self assertDropdownClosedIn: scripter.
	self
		assert: scripter model asArray
		equals: {{file.
					acceptButton.
					true}}.
	^ scripter
]

{ #category : #examples }
BrFileSelectorDropdownExamples >> enterWithNoResultKeepsDropdownOpen [
	<gtExample>
	| folder scripter |
	folder := self folderWithFile.
	scripter := self openDropdownOn: folder.
	self typeQuery: 'missing' in: scripter.
	self pressEnterIn: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'An unmatched query keeps the dropdown in the same folder';
				onSpaceRoot;
				// BrFileSelector;
				value: [ :selector | selector folder ] equals: folder ].
	self assert: scripter model isEmpty.
	self assert: (folder / 'missing') exists not.
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorDropdownExamples >> folderWithFile [
	| folder |
	folder := FileSystem memory root / 'Documents'.
	folder ensureCreateDirectory.
	folder / 'readme.txt' writeStreamDo: [ :stream | stream nextPutAll: 'Notes' ].
	^ folder
]

{ #category : #private }
BrFileSelectorDropdownExamples >> openDropdownOn: aFolder [
	^ self openDropdownOn: aFolder configure: [ :selector |  ]
]

{ #category : #private }
BrFileSelectorDropdownExamples >> openDropdownOn: aFolder configure: aBlock [
	| accepted selector trigger scripter |
	accepted := OrderedCollection new.
	selector := BrFileSelector new
			folder: aFolder;
			exact: 380 @ 280;
			buttonId: #'example-file-selector-accept';
			okAction: [ :file :button | 
				accepted
					add: {file.
							button.
							button isAttachedToSceneGraph}.
				button fireEvent: BrDropdownHideWish new ];
			yourself.
	aBlock value: selector.
	trigger := BrButton new
			aptitude: BrGlamorousButtonWithLabelAptitude
					+ (BrGlamorousWithExplicitDropdownAptitude
							handle: [ BrButton new
									aptitude: BrGlamorousButtonWithLabelAptitude;
									label: 'Choose' ]
							content: [ selector ]);
			label: 'Choose';
			id: #'example-file-selector-dropdown';
			yourself.
	scripter := BlScripter new
			extent: 800 @ 600;
			model: accepted;
			element: (BrFrame new
					matchParent;
					addChild: trigger;
					yourself);
			yourself.
	scripter
		clickStep: [ :step | 
			step
				label: 'Open the file selector dropdown';
				// #'example-file-selector-dropdown' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The query has focus in the dropdown';
				onSpaceRoot;
				// #'file-selector-query';
				hasFocus ].
	^ scripter
]

{ #category : #actions }
BrFileSelectorDropdownExamples >> pressEnterIn: aScripter [
	aScripter
		shortcutStep: [ :step | 
			step
				label: 'Accept with Enter';
				combination: BlKeyCombination return;
				onSpaceRoot;
				// #'file-selector-query' ]
]

{ #category : #actions }
BrFileSelectorDropdownExamples >> typeQuery: aString in: aScripter [
	aScripter
		typeStep: [ :step | 
			step
				label: 'Filter the hosted selector';
				text: aString;
				onSpaceRoot;
				// #'file-selector-query' ]
]
