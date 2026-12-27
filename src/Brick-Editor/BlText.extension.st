Extension { #name : #BlText }

{ #category : #'*Brick-Editor' }
BlText >> lineCount [
	| count |
	count := 0.
	self asString
		lineIndicesDo: [ :start :end :delim | 
			((self attributesAt: delim)
				noneSatisfy: [ :att | att isKindOf: BrTextHideAttribute ])
				ifTrue: [ count := count + 1 ] ].
	^ count
]
