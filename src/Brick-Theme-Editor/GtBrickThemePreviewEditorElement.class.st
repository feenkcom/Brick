Class {
	#name : #GtBrickThemePreviewEditorElement,
	#superclass : #BrHorizontalPane,
	#instVars : [
		'scenes',
		'sceneSelectors',
		'selectedSelector',
		'pickerButton',
		'previewPane',
		'colorEditor'
	],
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #accessing }
GtBrickThemePreviewEditorElement >> editThemeClass: aThemeClass [
	sceneSelectors := scenes selectorsForThemeClass: aThemeClass.
	selectedSelector := sceneSelectors
			detect: [ :aSelector | aSelector = #methodCoderPrintResultColors ]
			ifNone: [ sceneSelectors ifEmpty: [ nil ] ifNotEmpty: [ sceneSelectors first ] ].
	colorEditor := GtBrickThemePreviewColorEditorElement new
			id: #'brick-theme-preview-colors';
			editThemeClass: aThemeClass;
			constraintsDo: [ :c | c linear weight: 2 ].

	self removeChildren.
	self
		addChildren: {self newPreviewSide.
				colorEditor}.
	self refreshPreview.
	^ self
]

{ #category : #initialization }
GtBrickThemePreviewEditorElement >> initialize [
	super initialize.
	scenes := GtBrickThemePreviewScenes new.
	self
		matchParent;
		cellSpacing: 8;
		background: self theme default backdropBackground
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> newPreviewSide [
	| aToolbar aRefreshButton |
	pickerButton := self newScenePicker.
	aRefreshButton := BrButton new
			id: #'brick-theme-preview-refresh';
			beSmallSize;
			label: 'Refresh preview';
			aptitude: BrGlamorousButtonWithIconAptitude;
			icon: BrGlamorousVectorIcons refresh;
			enabled: selectedSelector isNotNil;
			action: [ self refreshPreview ].
	aToolbar := BrHorizontalPane new
			hMatchParent;
			vFitContent;
			alignCenterLeft;
			padding: (BlInsets all: 6);
			cellSpacing: 6;
			addChildren: {pickerButton.
					aRefreshButton}.
	previewPane := BrAsyncWidget new
			id: #'brick-theme-preview-scene';
			matchParent;
			clipChildren: true;
			background: self theme default contentBackground;
			margin: (BlInsets
					top: 0
					left: 6
					bottom: 6
					right: 6);
			addAptitude: BrShadowAptitude.
	previewPane asyncFuture
		whenPending: [ :aPane | 
			aPane removeChildren.
			aPane addChild: (self previewMessage: 'Rendering preview…') ].
	^ BrVerticalPane new
		matchParent;
		constraintsDo: [ :c | c linear weight: 3 ];
		addChildren: {aToolbar.
				previewPane}
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> newScenePicker [
	^ self newScenePickerHandle
		aptitude: BrGlamorousButtonWithIconAndLabelAptitude;
		id: #'brick-theme-preview-picker';
		enabled: selectedSelector isNotNil;
		addAptitude: (BrGlamorousWithExplicitDropdownAptitude
				handle: [ self newScenePickerHandle
						id: #'brick-theme-preview-picker-handle';
						aptitude: BrGlamorousButtonWithIconAndLabelAptitude - BrGlamorousButtonExteriorAptitude ]
				menu: [ self newScenePickerMenu ]);
		yourself
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> newScenePickerHandle [
	^ BrButton new
		beSmallSize;
		icon: BrGlamorousVectorIcons smallDownwards;
		label: self scenePickerLabel
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> newScenePickerMenu [
	| aMenu |
	aMenu := BrMenuItems new.
	sceneSelectors
		do: [ :aSelector | 
			aMenu
				addItemId: ('brick-theme-preview-item--' , aSelector asString) asSymbol
				label: aSelector asString
				action: [ self selectScene: aSelector ] ].
	^ BrMenuDecoratoringModel new
		menuModel: aMenu;
		decorator: [ :aMenuElement | 
			aMenuElement
				vExact: 320;
				addAptitude: BrGlamorousPopoverResizableAptitude new ]
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> previewMessage: aString [
	^ BrLabel new
		matchParent;
		alignCenter;
		aptitude: BrGlamorousLabelAptitude;
		text: aString
]

{ #category : #actions }
GtBrickThemePreviewEditorElement >> refreshPreview [
	| aSelector aTheme |
	aSelector := selectedSelector.
	aSelector
		ifNil: [ previewPane removeChildren.
			previewPane addChild: (self previewMessage: 'No World scenes for this theme').
			^ self ].

	aTheme := colorEditor newThemeForPreview.
	previewPane
		stencil: [ | aScripter aPreview |
			aScripter := scenes scripterForSelector: aSelector theme: aTheme.
			aPreview := aScripter root gtPreviewElement.
			aPreview asScalableElement
				clipChildren: false;
				margin: (BlInsets all: 10);
				yourself ]
]

{ #category : #building }
GtBrickThemePreviewEditorElement >> scenePickerLabel [
	^ selectedSelector
		ifNil: [ 'Choose scene' ]
		ifNotNil: [ :aSelector | aSelector asString ]
]

{ #category : #actions }
GtBrickThemePreviewEditorElement >> selectScene: aSelector [
	selectedSelector = aSelector ifTrue: [ ^ self ].
	selectedSelector := aSelector.
	pickerButton label: self scenePickerLabel.
	self refreshPreview
]
