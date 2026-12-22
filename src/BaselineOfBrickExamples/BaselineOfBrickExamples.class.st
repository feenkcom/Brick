Class {
	#name : #BaselineOfBrickExamples,
	#superclass : #BaselineOf,
	#category : #BaselineOfBrickExamples
}

{ #category : #baseline }
BaselineOfBrickExamples >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.232/src' ].
		spec
			baseline: 'BrickTools' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.232/src' ].
		spec
			baseline: 'BlocExamples' with: [
				spec repository: 'github://feenkcom/Bloc:v0.9.159/src' ].
		spec
			baseline: 'BlocPacExamples' with: [
				spec repository: 'github://feenkcom/bloc-pac:v0.7.168/src' ].
		spec
			baseline: 'GToolkitExamplesReturnPragmas' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.164/src' ].

		spec package: 'Brick-Examples-Extensions' with: [
			spec requires: #(#BlocExamples #Brick #GToolkitExamplesReturnPragmas) ].
		spec package: 'Brick-Examples' with: [
			spec requires: #(#BlocExamples #Brick) ].
		spec package: 'Brick-Theme-Examples' with: [
			spec requires: #(#Brick) ].
		spec package: 'Brick-Editor-Examples' with: [
			spec requires: #(#Brick) ].
	]
]
