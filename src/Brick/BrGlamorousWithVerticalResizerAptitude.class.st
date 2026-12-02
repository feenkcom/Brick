Class {
	#name : #BrGlamorousWithVerticalResizerAptitude,
	#superclass : #BrGlamorousWithResizerAptitude,
	#category : #'Brick-Resizer - Aptitude'
}

{ #category : #'api - location' }
BrGlamorousWithVerticalResizerAptitude >> beBottom [
	resizer beBottom
]

{ #category : #'api - location' }
BrGlamorousWithVerticalResizerAptitude >> beTop [
	resizer beTop
]

{ #category : #initialization }
BrGlamorousWithVerticalResizerAptitude >> initialize [
	super initialize.

	self beBottom.
]
