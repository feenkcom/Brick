Class {
	#name : #GtExampleWithResultExamples,
	#superclass : #Object,
	#category : #'Brick-Examples-Extensions-Examples'
}

{ #category : #examples }
GtExampleWithResultExamples >> erroredExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| anExampleWithResult |
	anExampleWithResult := self notRunExample.
	anExampleWithResult
		result: (GtExampleResult new returnValue: GtExampleResultErrorValue new).
	self
		assert: anExampleWithResult statusIconColor
		equals: BlTheme default status errorBorderColor.
	^ anExampleWithResult
]

{ #category : #examples }
GtExampleWithResultExamples >> failedExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| anExampleWithResult |
	anExampleWithResult := self notRunExample.
	anExampleWithResult
		result: (GtExampleResult new returnValue: GtExampleResultFailureValue new).
	self
		assert: anExampleWithResult statusIconColor
		equals: BlTheme default status failureBorderColor.
	^ anExampleWithResult
]

{ #category : #examples }
GtExampleWithResultExamples >> iconElement [
	<gtExample>
	<return: #BlElement>
	| anExampleWithResult anElement |
	anExampleWithResult := self successfulExample.
	anElement := anExampleWithResult asIconElement.
	self assert: anElement geometry class equals: BlEllipseGeometry.
	self
		assert: anElement background paint color
		equals: anExampleWithResult statusIconColor asBlBackground paint color.
	^ anElement
]

{ #category : #examples }
GtExampleWithResultExamples >> notRunExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| anExampleWithResult |
	anExampleWithResult := (self class >> #passingExample) gtExample
			asExampleWithResult.
	self
		assert: anExampleWithResult statusIconColor
		equals: BlTheme default status notExecutedBackgroundColor.
	^ anExampleWithResult
]

{ #category : #examples }
GtExampleWithResultExamples >> passingExample [
	<gtExample>
	<return: #Boolean>
	^ true
]

{ #category : #examples }
GtExampleWithResultExamples >> successfulExample [
	<gtExample>
	<return: #GtExampleWithResult>
	| anExampleWithResult |
	anExampleWithResult := self notRunExample.
	anExampleWithResult run.
	self
		assert: anExampleWithResult statusIconColor
		equals: BlTheme default status successBorderColor.
	^ anExampleWithResult
]
