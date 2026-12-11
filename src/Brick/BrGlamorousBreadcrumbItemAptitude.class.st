Class {
	#name : #BrGlamorousBreadcrumbItemAptitude,
	#superclass : #BrGlamorousMetadataLabelAptitude,
	#category : #'Brick-Breadcrumb - Look'
}

{ #category : #initialization }
BrGlamorousBreadcrumbItemAptitude >> initialize [
	super initialize.
	self
		add: (BrLazyStyleCommonAptitude new
				default: [ :aStyle | 
					aStyle
						geometry: (BlRoundedRectangleGeometry cornerRadius: 4);
						border: BlBorder empty ];
				hovered: [ :aStyle :aTheme | aStyle border: aTheme button hoveredBorderColor ])
]
