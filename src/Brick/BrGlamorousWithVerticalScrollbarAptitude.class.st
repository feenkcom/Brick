"
# Glamorous vertical scrollbar look
Is designed to add a vertical {{gtClass:BrScrollbar}} to a widget with a {{gtClass:TBlScrollable}} content. Due to the fact that the scrollbar should be above the scrollable content it should be added **after** a look that adds a scrollable content.

"
Class {
	#name : #BrGlamorousWithVerticalScrollbarAptitude,
	#superclass : #BrAptitude,
	#instVars : [
		'scrollbar',
		'scrollableName'
	],
	#category : #'Brick-Scrollbar - Look'
}

{ #category : #initialization }
BrGlamorousWithVerticalScrollbarAptitude >> initialize [
	super initialize.

	scrollableName := #scrollable.
	scrollbar := BrScrollbar new
			beVertical;
			thumb: [ BlElement new aptitude: BrGlamorousScrollbarThumbAptitude new ];
			track: [ BlElement new aptitude: BrGlamorousScrollbarTrackAptitude new ];
			aptitude: BrScrollbarAptitude new + (self scrollBarHoverAptitude // #track)
					+ (BrGlamorousScrollbarTrackAptitude hoverVisibilityAptitude // #track)
					+ (self scrollBarHoverAptitude // #thumb)
					+ (BrGlamorousScrollbarThumbAptitude hoverThicknessAptitude // #thumb);
			constraintsDo: [ :c | 
				c ignoreByLayout.
				c margin: (BlInsets right: 2).
				c ignored horizontal alignRight.
				c ignored vertical alignBottom ].

	self
		addChangeAddChildAs: #(content verticalScrollbar)
		with: [ self updateScrollable.
			scrollbar ]
]

{ #category : #initialization }
BrGlamorousWithVerticalScrollbarAptitude >> scrollBarHoverAptitude [
	^ BrLazyStyleCommonAptitude new
		default: [ :s :aTheme | s background: aTheme button fadedBackgroundColor ];
		hovered: [ :s :aTheme | s background: aTheme button hoveredBorderColor ]
]

{ #category : #'private - accessing' }
BrGlamorousWithVerticalScrollbarAptitude >> scrollable [
	^ self widget childNamed: self scrollableName
]

{ #category : #'private - accessing' }
BrGlamorousWithVerticalScrollbarAptitude >> scrollableName [
	^ scrollableName
]

{ #category : #accessing }
BrGlamorousWithVerticalScrollbarAptitude >> scrollableName: aSymbol [
	scrollableName := aSymbol
]

{ #category : #'private - updating' }
BrGlamorousWithVerticalScrollbarAptitude >> updateScrollable [
	scrollbar scrollable: self scrollable.
]
