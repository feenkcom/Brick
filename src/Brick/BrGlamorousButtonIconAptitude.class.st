Class {
	#name : #BrGlamorousButtonIconAptitude,
	#superclass : #BrIconAptitude,
	#category : #'Brick-Button - Support'
}

{ #category : #private }
BrGlamorousButtonIconAptitude class >> iconForegroundRoles [
	^ {BlElementState disabled -> #disabledTextColor.
		BlElementState selected -> #hoveredTextColor.
		BlElementState pressed -> #pressedTextColor.
		BlElementState hovered -> #hoveredTextColor.
		BlElementState default -> #defaultTextForeground}
]

{ #category : #private }
BrGlamorousButtonIconAptitude class >> iconPaintActionsFor: anIcon [
	| aBlackBackground |
	aBlackBackground := Color black asBlBackground.
	^ Array
		streamContents: [ :aStream | 
			anIcon
				withAllChildrenBreadthFirstDo: [ :anElement | 
					| aBackground aBorder |
					aBackground := anElement background.
					aBackground = aBlackBackground
						ifTrue: [ aStream
								nextPut: [ :aPaint | anElement background: (aPaint ifNil: [ aBackground ]) ] ].
					aBorder := anElement border.
					aBorder paint = aBlackBackground paint
						ifTrue: [ aStream
								nextPut: [ :aPaint | 
									anElement
										border: (aPaint ifNil: [ aBorder ] ifNotNil: [ aBorder copyWithPaint: aPaint ]) ] ].
					((anElement isKindOf: BlTextElement)
						and: [ anElement defaultTextForeground = Color black ])
						ifTrue: [ aStream
								nextPut: [ :aPaint | anElement defaultTextForeground: (aPaint ifNil: [ Color black ]) ] ] ] ]
]

{ #category : #'instance creation' }
BrGlamorousButtonIconAptitude class >> newVectorIconColorAptitudeFor: anIconBlock [
	| anAptitude aThemeHandler |
	anAptitude := BrAptitude new.
	aThemeHandler := BlEventHandler
			on: BlElementThemeChanged
			do: [ self updateIconForegroundOf: anIconBlock value in: anAptitude widget ].
	anAptitude
		addChange: (BrLookChange new
				up: [ :aLook | 
					| aWidget |
					aWidget := aLook widget.
					self iconForegroundRoles
						do: [ :aRole | 
							aRole key
								optionalEventHandlerDo: [ :aHandler | 
									(aWidget hasEventHandler: aHandler)
										ifFalse: [ aWidget addEventHandler: aHandler ] ] ].
					aWidget states announcer
						when: #statesChanged
						do: [ self updateIconForegroundOf: anIconBlock value in: aWidget ]
						for: aLook.
					aWidget addEventHandler: aThemeHandler ];
				down: [ :aLook | 
					aLook widget states announcer unsubscribe: aLook.
					aLook widget removeEventHandler: aThemeHandler.
					self restoreIconForegroundOf: anIconBlock value ];
				yourself).
	^ anAptitude
]

{ #category : #private }
BrGlamorousButtonIconAptitude class >> restoreIconForegroundOf: anIcon [
	anIcon userData
		at: #brIconForegroundPaintActions
		ifPresent: [ :somePaintActions | 
			somePaintActions do: [ :anAction | anAction value: nil ].
			anIcon userData removeKey: #brIconForegroundPaintActions ]
]

{ #category : #private }
BrGlamorousButtonIconAptitude class >> updateIconForegroundOf: anIcon in: aButton [
	| somePaintActions someStates aColorRole aForeground |
	somePaintActions := anIcon userData
			at: #brIconForegroundPaintActions
			ifAbsentPut: [ self iconPaintActionsFor: anIcon ].
	somePaintActions ifEmpty: [ ^ self ].

	someStates := aButton states allStates.
	aColorRole := self iconForegroundRoles
			detect: [ :aRole | aRole key matches: someStates ].
	aForeground := aButton theme button perform: aColorRole value.
	somePaintActions do: [ :anAction | anAction value: aForeground ]
]

{ #category : #initialization }
BrGlamorousButtonIconAptitude >> initialize [
	super initialize.

	self
		add: (BrSizeAdjustmentAptitude new
				@ [ self icon ];
				huge: [ :aStyle | aStyle scaleBy: 2 ];
				large: [ :aStyle | aStyle scaleBy: 1.5 ];
				normal: [ :aStyle | aStyle scaleBy: 1 ];
				small: [ :aStyle | aStyle scaleBy: 0.75 ];
				tiny: [ :aStyle | aStyle scaleBy: 0.75 ];
				mini: [ :aStyle | aStyle scaleBy: 0.5 ]).
	self add: (self class newVectorIconColorAptitudeFor: [ self icon ])
]

{ #category : #private }
BrGlamorousButtonIconAptitude >> updateIcon [
	self
		widgetDo: [ :aWidget | 
			self widgetContent
				childNamed: #icon
				ifFound: [ :anInstalledIcon | 
					anInstalledIcon == self icon
						ifFalse: [ self class restoreIconForegroundOf: anInstalledIcon ] ]
				ifNone: [  ].
			super updateIcon.
			self class updateIconForegroundOf: self icon in: aWidget ]
]
