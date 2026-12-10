Class {
	#name : #BaselineOfBrickTools,
	#superclass : #BaselineOf,
	#category : #BaselineOfBrickTools
}

{ #category : #baseline }
BaselineOfBrickTools >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.215/src' ].

		spec package: 'Brick-DevTool' with: [
			spec requires: #(#Brick) ].
		spec package: 'Brick-Theme-Migration' with: [
			spec requires: #(#Brick) ].
		spec package: 'Brick-Theme-Editor' with: [
			spec requires: #(#Brick) ].
	]
]
