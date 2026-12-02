Extension { #name : #String }

{ #category : #'*Brick' }
String >> asHexColor [
	^ Color fromHexString: self
]

{ #category : #'*Brick' }
String >> asThemedIcon [
	^ BrGlamorousVectorIcons perform: self asSymbol
]
