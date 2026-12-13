Class {
	#name : #BrFileSelectorSaveExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-File - UI'
}

{ #category : #asserting }
BrFileSelectorSaveExamples >> assertFileName: aString in: aScripter [
	aScripter
		assertStep: [ :step | 
			step
				label: 'The save field contains the expected filename';
				value: [ :field | field text asString ] equals: aString;
				// #'file-selector-file-name' ]
]

{ #category : #examples }
BrFileSelectorSaveExamples >> clickingHighlightedFileFillsSaveName [
	<gtExample>
	| scripter |
	scripter := self scripterWithHighlightedFile.
	scripter
		clickStep: [ :step | 
			step
				label: 'Choose the highlighted file';
				// BrColumnedList;
				onChildFromBlock: [ :table | 
					table withAllChildrenBreadthFirst
						detect: [ :each | (each isKindOf: BrLabel) and: [ each text asString = 'notes.txt' ] ] ] ].
	self assertFileName: 'notes.txt' in: scripter.
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorSaveExamples >> enterFileName: aString in: aScripter [
	aScripter
		clickStep: [ :step | 
			step
				label: 'Focus the file name field';
				// #'file-selector-file-name' ].
	aScripter
		typeStep: [ :step | 
			step
				label: 'Enter the file name';
				text: aString;
				// #'file-selector-file-name' ]
]

{ #category : #examples }
BrFileSelectorSaveExamples >> exportUsesItsOwnAction [
	<gtExample>
	| scripter accepted |
	scripter := self scripterFor: BrSlideImageExport.
	scripter element
		okAction: [ :folder :name | 
			accepted := {folder.
					name} ].
	self enterFileName: 'images' in: scripter.
	scripter
		shortcutStep: [ :step | 
			step
				label: 'Accept the filename edit with Enter';
				combination: BlKeyCombination enter;
				// #'file-selector-file-name' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The filename editor accepts its edit and leaves the export action idle';
				satisfies: [ :editor | editor isEditable not and: [ accepted isNil ] ];
				// #'file-selector-file-name' ].
	scripter
		clickStep: [ :step | 
			step
				label: 'Confirm the export';
				// #'file-selector-confirm' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The export action receives the folder and the name';
				value: [ :selector | accepted ]
					equals: {scripter element folder.
							'images'} ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorSaveExamples >> fileSelectionFillsSaveName [
	<gtExample>
	| scripter |
	scripter := self scripterWithHighlightedFile.
	scripter
		doStep: [ :step | 
			step
				label: 'Select an existing file';
				action: [ :selector | selector file: selector folder / 'notes.txt' ] ].
	self assertFileName: 'notes.txt' in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'A selected filename enables confirmation';
				satisfies: [ :button | button isEnabled ];
				// #'file-selector-confirm' ].
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorSaveExamples >> pressEnterInQueryOf: aScripter [
	aScripter
		clickStep: [ :step | 
			step
				label: 'Focus the file filter';
				// #'file-selector-query' ].
	aScripter
		shortcutStep: [ :step | 
			step
				label: 'Press Enter from the file filter';
				combination: BlKeyCombination enter;
				// #'file-selector-query' ]
]

{ #category : #examples }
BrFileSelectorSaveExamples >> saveAcceptsOnlyWhenNamed [
	<gtExample>
	| scripter acceptedFile acceptedButton |
	scripter := self scripterFor: BrFileSelectOrCreate.
	scripter element
		okAction: [ :file :button | 
			acceptedFile := file.
			acceptedButton := button ].
	self pressEnterInQueryOf: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Enter without a filename leaves the save action idle';
				value: [ :selector | acceptedFile ] equals: nil ].
	self enterFileName: 'draft.txt' in: scripter.
	self pressEnterInQueryOf: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'Enter with a filename supplies the destination file reference';
				value: [ :selector | acceptedFile ]
					equals: scripter element folder / 'draft.txt' ].
	self assertFileName: '' in: scripter.
	scripter
		assertStep: [ :step | 
			step
				label: 'The save action receives the confirmation button, which is disabled again';
				satisfies: [ :button | button == acceptedButton and: [ button isEnabled not ] ];
				// #'file-selector-confirm' ].
	^ scripter
]

{ #category : #examples }
BrFileSelectorSaveExamples >> saveNameSurvivesFilteringAndNavigation [
	<gtExample>
	| scripter |
	scripter := self scripterWithHighlightedFile.
	scripter
		doStep: [ :step | 
			step
				label: 'Navigate to another folder';
				action: [ :selector | selector folder: selector folder / 'Artworks' ] ].
	self assertFileName: 'draft.txt' in: scripter.
	^ scripter
]

{ #category : #examples }
BrFileSelectorSaveExamples >> saveNameSurvivesFolderCreation [
	<gtExample>
	| scripter parent created |
	scripter := self scripterFor: BrFileSelectOrCreate.
	parent := scripter element folder.
	created := parent / 'Published'.
	self enterFileName: 'draft.txt' in: scripter.
	scripter
		clickStep: [ :step | 
			step
				label: 'Focus the filter field';
				// #'file-selector-query' ].
	scripter
		typeStep: [ :step | 
			step
				label: 'Name the new folder';
				text: 'Published';
				// #'file-selector-query' ].
	scripter
		clickStep: [ :step | 
			step
				label: 'Create the folder beside the current files';
				// #'file-selector-create-folder' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The new folder is selected in its parent';
				satisfies: [ :selector | 
					created isDirectory
						and: [ selector folder = parent and: [ selector selectedResult = created ] ] ] ].
	self assertFileName: 'draft.txt' in: scripter.
	^ scripter
]

{ #category : #fixtures }
BrFileSelectorSaveExamples >> scripterFor: aSelectorClass [
	| folder selector |
	folder := FileSystem memory / 'Projects'.
	(folder / 'Artworks') ensureCreateDirectory.
	folder / 'notes.txt' writeStreamDo: [ :stream | stream nextPutAll: 'Notes' ].
	selector := aSelectorClass new
			folder: folder;
			buttonId: #'file-selector-confirm';
			yourself.
	(selector withAllChildrenBreadthFirst
		detect: [ :each | each isKindOf: BrEditableLabel ])
		id: #'file-selector-file-name'.
	^ BlScripter new
		extent: 480 @ 360;
		element: selector;
		yourself
]

{ #category : #fixtures }
BrFileSelectorSaveExamples >> scripterWithHighlightedFile [
	| scripter |
	scripter := self scripterFor: BrFileSelectOrCreate.
	self enterFileName: 'draft.txt' in: scripter.
	scripter
		clickStep: [ :step | 
			step
				label: 'Focus the file filter';
				// #'file-selector-query' ].
	scripter
		typeStep: [ :step | 
			step
				label: 'Filter to an existing file';
				text: 'notes';
				// #'file-selector-query' ].
	scripter
		assertStep: [ :step | 
			step
				label: 'The filter automatically highlights the matching file';
				satisfies: [ :table | 
					table selectedIndices
						ifEmpty: [ false ]
						ifNotEmpty: [ :indices | (table items at: indices first) basename = 'notes.txt' ] ];
				// BrColumnedList ].
	self assertFileName: 'draft.txt' in: scripter.
	^ scripter
]
