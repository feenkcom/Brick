Class {
	#name : #BrGlamorousWithExplicitDropdownAptitude,
	#superclass : #BrWithExplicitDropdownAptitude,
	#category : #'Brick-Menu - Aptitude'
}

{ #category : #deprecated }
BrGlamorousWithExplicitDropdownAptitude >> beNotResizable [
	"ignore"

	
]

{ #category : #initialization }
BrGlamorousWithExplicitDropdownAptitude >> defaultElementBuilder [
	^ BrGlamorousMenuElementBuilder new
]
