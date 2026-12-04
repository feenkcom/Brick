"
I am a tab switcher look with a label.
I expect to be attached to {{gtClass:BrTab}}.
See examples at {{gtClass:BrGlamorousTabGroupSwitcherAptitude}} and {{gtClass:BrGlamorousTabGroupSwitcherWithHiddenSelectedTabAptitude}}.


"
Class {
	#name : #BrGlamorousTabSwitcherWithIconAptitude,
	#superclass : #BrGlamorousTabSwitcherAptitude,
	#category : #'Brick-Tabs - Look'
}

{ #category : #initialization }
BrGlamorousTabSwitcherWithIconAptitude >> createCommonStyleAptitude [
	^ super createCommonStyleAptitude
		default: [ :aStyle :aTheme | aStyle background: aTheme button defaultBackground ];
		yourself
]

{ #category : #initialization }
BrGlamorousTabSwitcherWithIconAptitude >> initialize [
	super initialize.

	self add: BrGlamorousTabSwitcherIconAptitude new.
	self addChangeProperty: #(widget geometry) with: [ BlCircleGeometry new ]
]
