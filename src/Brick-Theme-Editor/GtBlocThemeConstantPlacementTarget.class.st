Class {
	#name : #GtBlocThemeConstantPlacementTarget,
	#superclass : #GtBlocThemeConstantPlacementFixture,
	#category : #'Brick-Theme-Editor-Examples'
}

{ #category : #'fixture target initialization' }
GtBlocThemeConstantPlacementTarget >> initializeConstants [
	super initializeConstants.
	self constantAt: #fixtureTargetUntouched put: 42
]
