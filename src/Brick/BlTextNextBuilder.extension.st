Extension { #name : #BlTextNextBuilder }

{ #category : #'*Brick' }
BlTextNextBuilder >> with: aBlock [
	| previewAttribute |
	previewAttribute := BrGlamorousTriangleExpanderTextAttribute new
			attributesCreatingBlock: aBlock.
	attributesBuilder attribute: previewAttribute
]
