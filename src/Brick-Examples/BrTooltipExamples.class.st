Class {
	#name : #BrTooltipExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Tooltip'
}

{ #category : #accessing }
BrTooltipExamples >> aptitude [
	<gtExample>
	<return: #BrWithTooltipAptitude>
	| look |
	look := BrWithTooltipAptitude new.
	self assert: look visible equals: false.
	self assert: (look stencil asElement isKindOf: BlElement).
	^ look
]

{ #category : #examples }
BrTooltipExamples >> clickBeforeButtonTooltipAppears [
	<gtExample>
	<return: #BlScripter>
	| scripter button tooltip clickCount |
	scripter := BrGlamorousButtonIconAptitudeExamples new lightTheme.
	button := (scripter element query // #button) anyOne.
	tooltip := button aptitude
			findActor: BrGlamorousButtonWithLabelTooltipAptitude2.
	tooltip showDelay: 1 second.
	clickCount := 0.
	button action: [ clickCount := clickCount + 1 ].

	scripter mouseMoveOver
		label: 'Hover over the button without waiting for the tooltip';
		// #button;
		playNoPulse.
	self assert: tooltip visible not.
	scripter click
		label: 'Click before the tooltip appears';
		// #button;
		play.

	self assert: clickCount equals: 1.
	scripter assert
		label: 'The tooltip stays hidden after clicking';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	scripter mouseMove
		label: 'Move within the button';
		to: button bounds inSpace center + (1 @ 0);
		play.
	scripter assert
		label: 'The tooltip stays hidden within the same hover';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	scripter mouseMove
		label: 'Leave the button';
		to: 0 @ 0;
		play.
	scripter mouseMoveOver
		label: 'Hover over the button again';
		// #button;
		play.
	scripter assert
		label: 'The tooltip appears on a new hover';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.
	^ scripter
]

{ #category : #examples }
BrTooltipExamples >> clickWhileButtonTooltipIsVisible [
	<gtExample>
	<return: #BlScripter>
	| scripter button clickCount |
	scripter := BrGlamorousButtonIconAptitudeExamples new lightTheme.
	button := (scripter element query // #button) anyOne.
	clickCount := 0.
	button action: [ clickCount := clickCount + 1 ].

	scripter mouseMoveOver
		label: 'Hover until the tooltip appears';
		// #button;
		play.
	scripter assert
		label: 'The tooltip is visible before clicking';
		exists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.

	scripter click
		label: 'Click the button with its tooltip visible';
		// #button;
		play.
	self assert: clickCount equals: 1.
	scripter assert
		label: 'The visible tooltip closes on click';
		notExists;
		onSpaceRoot;
		// BrMenuSteppedElement;
		play.
	^ scripter
]

{ #category : #accessing }
BrTooltipExamples >> element [
	<gtExample>
	<return: #BlElement>
	^ BlElement new
		background: Color red;
		yourself
]

{ #category : #accessing }
BrTooltipExamples >> elementWithModelAndLook [
	<gtExample>
	<return: #BlElement>
	| element look |
	element := self element.
	look := self aptitude.

	element aptitude: look.	"self assert: look stencil equals: model stencil."
	^ element
]

{ #category : #accessing }
BrTooltipExamples >> removingAnchor [
	"Removing an anchor with a tooltip while the tooltip is scheduled to show later, but an expensive task is running during before the removal effectively finishing after the show later delay lead to an assertion failure due to the assertion being too weak, assuming the widget of the look being still attached to the scene. This example exercises the race condition, yet there is now no assertion failure anymore."

	<gtExample>
	<return: #BlElement>
	| container1 container2 button |
	container1 := BlElement new
			layout: BlLinearLayout horizontal;
			constraintsDo: [ :c | 
				c horizontal fitContent.
				c vertical fitContent ];
			padding: (BlInsets all: 20);
			aptitude: BrShadowAptitude;
			background: Color white;
			yourself.
	container2 := BlElement new
			layout: BlLinearLayout horizontal;
			constraintsDo: [ :c | 
				c horizontal fitContent.
				c vertical fitContent ];
			padding: (BlInsets all: 20);
			aptitude: BrShadowAptitude;
			background: Color white;
			yourself.
	button := BrButton new
			aptitude: BrGlamorousButtonWithIconAptitude;
			icon: BrGlamorousVectorIcons remove;
			label: 'Click to remove me';
			action: [  "this task takes more than 1000ms, the default show delay on a tooltip"500000
					timesRepeat: [ BlElement new ].
				container1 removeFromParent ];
			yourself.
	container1 addChild: container2.
	container2 addChild: button.
	^ container1
]
