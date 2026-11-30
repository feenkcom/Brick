Class {
	#name : #GtBlocThemeConstantPlacementOverridingSibling,
	#superclass : #GtBlocThemeConstantPlacementFixture,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #'fixture override initialization' }
GtBlocThemeConstantPlacementOverridingSibling >> initializeConstants [
	super initializeConstants.
	self constantAt: #placementColor put: 'D02080'.
	self constantAt: #fixtureSiblingUntouched put: 73
]
