Class {
	#name : #BaselineOfBrickTools,
	#superclass : #BaselineOf,
	#category : #BaselineOfBrickTools
}

{ #category : #baseline }
BaselineOfBrickTools >> baseline: spec [
	<baseline>
	spec
		for: #common
		do: [ 
			spec
				baseline: 'Brick'
				with: [ spec repository: 'github://feenkcom/Brick:main/src' ].
			spec 
				baseline: 'GToolkitExamplesTools' 
				with: [ spec repository: 'github://feenkcom/gtoolkit-examples:main/src' ].
		
			spec
				package: #'Brick-DevTool'
					with: [ spec requires: #(#Brick #GToolkitExamplesTools) ];
				package: #'Brick-Theme-Migration'
					with: [ spec requires: #(#'Brick') ];
				package: #'Brick-Theme-Editor'
					with: [  spec requires: #(#'Brick') ] ]
]
