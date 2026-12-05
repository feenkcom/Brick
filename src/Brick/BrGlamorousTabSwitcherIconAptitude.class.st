Class {
	#name : #BrGlamorousTabSwitcherIconAptitude,
	#superclass : #BrGlamorousButtonIconAptitude,
	#category : #'Brick-Tabs - Look'
}

{ #category : #private }
BrGlamorousTabSwitcherIconAptitude class >> iconForegroundRoles [
	^ {BlElementState default -> #defaultTextForeground}
]

{ #category : #'instance creation' }
BrGlamorousTabSwitcherIconAptitude class >> newVectorIconColorAptitudeFor: anIconBlock [
	^ BrAptitude new
		addChange: (BrLookChange new
				down: [ :aLook | self restoreIconForegroundOf: anIconBlock value ];
				yourself);
		yourself
]
