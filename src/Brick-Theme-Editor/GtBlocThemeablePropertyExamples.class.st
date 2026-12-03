"
I show how GtBlocThemeableProperty finds the theme property that the source block of a themeable color reads.
"
Class {
	#name : #GtBlocThemeablePropertyExamples,
	#superclass : #Object,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #examples }
GtBlocThemeablePropertyExamples >> propertyNameOfThemeAccessBlock [
	"The References view of a themeable color looks for the senders of this property name"

	<gtExample>
	<return: #ByteSymbol>
	| aName |
	aName := GtBlocThemeableColorProperty
			computePropertyNameSourceBlock: [ :aTheme | aTheme status successBackgroundColor ].
	self assert: aName equals: #successBackgroundColor.
	^ aName
]
