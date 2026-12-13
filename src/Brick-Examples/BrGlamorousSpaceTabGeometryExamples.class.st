Class {
	#name : #BrGlamorousSpaceTabGeometryExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Tab'
}

{ #category : #examples }
BrGlamorousSpaceTabGeometryExamples >> narrowTabWithOutwardLowerCorners [
	<gtExample>
	<return: #BlElement>
	| aTab aGeometry aCanvas |
	aTab := self tabWithOutwardLowerCorners.
	aGeometry := aTab geometry.
	aCanvas := Bloc preferableSpartaCanvas offscreen.
	self
		assert: (aGeometry
				containsPoint: 44 @ 18
				in: aTab
				on: aCanvas).
	aTab size: 10 @ 8.
	aTab forceLayout.
	self assert: aTab geometryBounds equals: (-3 @ 0 corner: 13 @ 8).
	self
		assert: (aGeometry
				containsPoint: 44 @ 18
				in: aTab
				on: aCanvas) not.
	self
		assert: (aGeometry
				containsPoint: -1 @ 7.75
				in: aTab
				on: aCanvas).
	self assert: (aTab containsPoint: -1 @ 7.75) not.
	^ aTab
]

{ #category : #examples }
BrGlamorousSpaceTabGeometryExamples >> tabWithOutwardLowerCorners [
	<gtExample>
	<return: #BlElement>
	| aTab aGeometry aCanvas |
	aGeometry := BrGlamorousSpaceTabGeometry topRadius: 8 bottomRadius: 8.
	aTab := BlElement new
			size: 88 @ 36;
			geometry: aGeometry;
			background: Color lightGray;
			yourself.
	aTab forceLayout.
	aCanvas := Bloc preferableSpartaCanvas offscreen.
	self assert: aTab geometryBounds equals: (-8 @ 0 corner: 96 @ 36).
	self assert: (aTab containsPoint: 44 @ 18).
	self assert: (aTab containsPoint: 1 @ 1) not.
	self assert: (aTab containsPoint: -2 @ 35) not.
	self assert: (aTab containsPoint: 90 @ 35) not.
	self
		assert: (aGeometry
				containsPoint: -2 @ 35
				in: aTab
				on: aCanvas).
	self
		assert: (aGeometry
				containsPoint: 90 @ 35
				in: aTab
				on: aCanvas).
	self
		assert: (aGeometry
				containsPoint: -7 @ 29
				in: aTab
				on: aCanvas) not.
	self
		assert: (aGeometry
				containsPoint: 95 @ 29
				in: aTab
				on: aCanvas) not.
	^ aTab
]
