Extension { #name : #BrGlamorousTheme }

{ #category : #'*Brick-Theme-Editor' }
BrGlamorousTheme >> gtThemeEditorFor: aView [
	<gtView>
	
	^ aView explicit
		title: 'Theme';
		priority: 5;
		stencil: [ GtBlocThemeEditorElement new editTheme: self ];
		actionUpdateButton
]

{ #category : #'*Brick-Theme-Editor' }
BrGlamorousTheme class >> gtThemePreviewEditorFor: aView [
	<gtView>
	<gtClassView>
	self = BrGlamorousTheme ifTrue: [ ^ aView empty ].
	^ aView explicit
		title: 'Theme preview';
		priority: 10;
		question: 'How do the colors defined by this theme class look in a World scene?';
		stencil: [ GtBrickThemePreviewEditorElement new editThemeClass: self ]
]
