Extension { #name : #GtExampleWithResult }

{ #category : #'*Brick-Examples-Extensions' }
GtExampleWithResult >> color [
	<return: #Color>
	^ self result
		ifNotNil: [ :anExampleResult | anExampleResult color ]
		ifNil: [ Color fromHexString: #'f0f0f0' ]
]

{ #category : #'*Brick-Examples-Extensions' }
GtExampleWithResult >> gtExampleFor: aView [
	<gtView>
	
	^ aView forward
		title: 'Example';
		priority: 10;
		object: [ example ];
		view: #gtLiveFor:
]

{ #category : #'*Brick-Examples-Extensions' }
GtExampleWithResult >> gtLiveFor: aView [
	<gtView>
	^ aView explicit
		title: 'Result';
		priority: 15;
		stencil: [ (result returnValue gtViewsFor: aView)
				asElementDo: [ :e | 
					e
						margin: (BlInsets all: 10);
						background: Color white;
						addAptitude: BrShadowAptitude new ] ];
		actionButtonIcon: BrGlamorousVectorIcons inspect
			action: [ :b | b phlow spawnObject: result returnValue ]
]

{ #category : #'*Brick-Examples-Extensions' }
GtExampleWithResult >> icon [
	<return: #Form>
	^ self result
		ifNotNil: [ :anExampleResult | anExampleResult icon ]
		ifNil: [ ThemeIcons current iconNamed: #testNotRun ]
]
