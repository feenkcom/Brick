Class {
	#name : #BaselineOfBrickExamples,
	#superclass : #BaselineOf,
	#category : #BaselineOfBrickExamples
}

{ #category : #baseline }
BaselineOfBrickExamples >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ spec
				baseline: 'Brick'
					with: [ spec repository: 'github://feenkcom/Brick:main/src' ];
				baseline: 'BrickTools'
					with: [ spec repository: 'github://feenkcom/Brick:main/src' ];
				baseline: 'BlocExamples'
					with: [ spec repository: 'github://feenkcom/Bloc:main/src' ];
				baseline: 'BlocPacExamples'
					with: [ spec repository: 'github://feenkcom/bloc-pac:main/src' ];
				baseline: 'GToolkitExamplesReturnPragmas'
					with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
			spec
				package: #'Brick-Examples-Extensions'
					with: [ spec requires: #('BlocExamples' #Brick 'GToolkitExamplesReturnPragmas') ];
				package: #'Brick-Examples'
					with: [ spec requires: #('BlocExamples' #Brick) ];
				package: #'Brick-Theme-Examples' with: [ spec requires: #(#Brick) ];
				package: #'Brick-Editor-Examples' with: [ spec requires: #(#Brick) ] ]
]
