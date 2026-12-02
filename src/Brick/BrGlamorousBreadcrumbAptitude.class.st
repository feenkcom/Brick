Class {
	#name : #BrGlamorousBreadcrumbAptitude,
	#superclass : #BrBreadcrumbLinearAptitude,
	#category : #'Brick-Breadcrumb - Look'
}

{ #category : #initialization }
BrGlamorousBreadcrumbAptitude >> initialize [
	super initialize.
	self
		addChangeProperty: #(widget layout)
		with: [ BlLinearLayout horizontal alignCenterLeft ]
]
