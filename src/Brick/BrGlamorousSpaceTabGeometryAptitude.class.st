Class {
	#name : #BrGlamorousSpaceTabGeometryAptitude,
	#superclass : #BrLazyStyleCommonAptitude,
	#category : #'Brick-Tabs - Support'
}

{ #category : #accessing }
BrGlamorousSpaceTabGeometryAptitude class >> bottomRadius [
	^ 10
]

{ #category : #accessing }
BrGlamorousSpaceTabGeometryAptitude class >> topRadius [
	^ 10
]

{ #category : #initialization }
BrGlamorousSpaceTabGeometryAptitude >> initialize [
	super initialize.
	self
		default: [ :aStyle | 
			aStyle
				geometry: (BrGlamorousSpaceTabGeometry
						topRadius: self class topRadius
						bottomRadius: self class bottomRadius) ]
]
