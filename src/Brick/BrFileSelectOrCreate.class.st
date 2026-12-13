Class {
	#name : #BrFileSelectOrCreate,
	#superclass : #BrFileSelector,
	#instVars : [
		'fileInputField'
	],
	#category : #'Brick-File - UI'
}

{ #category : #accessing }
BrFileSelectOrCreate >> buildUI [
	| fileInputFieldContainer |
	super buildUI.
	fileInputFieldContainer := self createFileInputField.
	table
		when: BrSelectionChanged
		do: [ :anEvent | self onFileSelectionChanged: anEvent ].
	table
		addEventFilterOn: BlClickEvent
		do: [ :anEvent | self onFileRowClicked: anEvent ].
	self addChild: fileInputFieldContainer after: tableViewport
]

{ #category : #private }
BrFileSelectOrCreate >> canAcceptSelection [
	^ fileInputField isNotNil and: [ fileInputField text asString isNotEmpty ]
]

{ #category : #accessing }
BrFileSelectOrCreate >> createFileInputField [
	fileInputField := BrEditableLabel new
			aptitude: BrGlamorousEditableLabelAptitude;
			hMatchParent;
			switchToEditor;
			yourself.
	fileInputField editor
		when: BrTextEditorModifiedEvent
		do: [ :anEvent | self refreshAcceptance ].
	^ BrHorizontalPane new
		hMatchParent;
		vFitContent;
		margin: (BlInsets top: 10);
		addChild: self createFileInputFieldLabel;
		addChild: fileInputField;
		yourself
]

{ #category : #accessing }
BrFileSelectOrCreate >> createFileInputFieldLabel [
	^ BrLabel new text:'New file name:'; 
		addAptitude: (BrGlamorousLabelAptitude new foreground: Color gray);
		fitContent;
		margin: (BlInsets right: 5).
]

{ #category : #accessing }
BrFileSelectOrCreate >> executeAction [
	| newFile |
	newFile := folder / fileInputField text asString.
	self updateDisplay.
	self updateFileInputWith: ''.
	^ self okAction cull: newFile cull: okButton
]

{ #category : #private }
BrFileSelectOrCreate >> onFileRowClicked: anEvent [
	| holder name |
	holder := table aptitude listElement
			childHolderContainingItemElement: anEvent target.
	holder ifNil: [ ^ self ].
	(table isSelectedAt: holder dataSourcePosition) ifFalse: [ ^ self ].
	name := holder rowValue basename.
	name = fileInputField text asString ifFalse: [ self updateFileInputWith: name ]
]

{ #category : #private }
BrFileSelectOrCreate >> onFileSelectionChanged: anEvent [
	self isUpdatingResults ifTrue: [ ^ self ].
	anEvent indices
		ifNotEmpty: [ :indices | self updateFileInputWith: (table viewModel itemAt: indices first) basename ]
]

{ #category : #private }
BrFileSelectOrCreate >> updateFileInputWith: aString [
	fileInputField text: aString.
	self refreshAcceptance
]
