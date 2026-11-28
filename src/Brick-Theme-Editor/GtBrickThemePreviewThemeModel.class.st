Class {
	#name : #GtBrickThemePreviewThemeModel,
	#superclass : #GtBlocThemeModel,
	#category : #'Brick-Theme-Editor-Previewer'
}

{ #category : #initialization }
GtBrickThemePreviewThemeModel >> addSubTheme: aSubTheme named: aName lookup: aLookupBlock [
	subThemeModels
		at: aSubTheme
		ifAbsentPut: [ GtBrickThemePreviewSubThemeModel new
				subTheme: aSubTheme name: aName;
				subThemeLookup: aLookupBlock ]
]

{ #category : #initialization }
GtBrickThemePreviewThemeModel >> initializeForTheme: aBlTheme [
	| accessors |
	theme := aBlTheme.
	themeClass := aBlTheme class.
	subThemeModels := OrderedDictionary new.
	themeClass allInstVarNames
		do: [ :aName | 
			| aSubTheme |
			aSubTheme := aBlTheme instVarNamed: aName.
			(aSubTheme isKindOf: BlSubTheme)
				ifTrue: [ self
						addSubTheme: aSubTheme
						named: aName
						lookup: [ :eachTheme | eachTheme instVarNamed: aName ] ] ].
	accessors := self registeredSubThemeAccessors.
	self initializeRegisteredSubThemesIn: aBlTheme.
	(aBlTheme subThemes keys
		sorted: [ :first :second | first asString <= second asString ])
		do: [ :aKey | 
			self
				addSubTheme: (aBlTheme subThemes at: aKey)
				named: (accessors at: aKey ifAbsent: [ aKey asString ])
				lookup: [ :eachTheme | eachTheme subThemes at: aKey ifAbsent: [ nil ] ] ]
]

{ #category : #initialization }
GtBrickThemePreviewThemeModel >> initializeRegisteredSubThemesIn: aTheme [
	self registeredSubThemeAccessors
		valuesDo: [ :aSelector | (aTheme respondsTo: aSelector) ifTrue: [ aTheme perform: aSelector ] ]
]

{ #category : #accessing }
GtBrickThemePreviewThemeModel >> newThemeForPreview [
	| aTheme hasEdits |
	aTheme := themeClass new.
	self initializeRegisteredSubThemesIn: aTheme.
	hasEdits := false.
	self subThemeModels
		do: [ :aSubThemeModel | (aSubThemeModel applyConstantEditsToTheme: aTheme) ifTrue: [ hasEdits := true ] ].
	hasEdits ifTrue: [ aTheme themeModified ].
	^ aTheme
]

{ #category : #accessing }
GtBrickThemePreviewThemeModel >> registeredSubThemeAccessors [
	^ {#brColumnedListTheme -> #columnedList.
		#brGlamorousMarkupTheme -> #markup.
		#gtDiffElementTheme -> #diffElement} asOrderedDictionary
]
