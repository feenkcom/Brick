Class {
	#name : #GtBrickThemePreviewColorEditorElement,
	#superclass : #GtBlocThemeEditorElement,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #initialization }
GtBrickThemePreviewColorEditorElement >> createForSubThemeEditor: aSubThemeModel subTheme: aSubTheme [
	^ GtBrickThemePreviewSubThemeEditorElement new
		subThemeModel: aSubThemeModel
		subTheme: aSubTheme
]

{ #category : #initialization }
GtBrickThemePreviewColorEditorElement >> editTheme: aBlTheme [
	themeModel := GtBrickThemePreviewThemeModel theme: aBlTheme.
	editorsPane removeChildren.
	editorsPane
		addChildren: (themeModel subThemesAndModels
				collect: [ :each | self createForSubThemeEditor: each value subTheme: each key ])
]

{ #category : #initialization }
GtBrickThemePreviewColorEditorElement >> editThemeClass: aThemeClass [
	^ self editTheme: aThemeClass new
]

{ #category : #accessing }
GtBrickThemePreviewColorEditorElement >> newThemeForPreview [
	^ themeModel newThemeForPreview
]
