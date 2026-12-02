Extension { #name : #BrWordClassifier }

{ #category : #'*Brick-Editor-Extensions' }
BrWordClassifier >> gtHighlightingFor: aView [
	<gtView>
	^ aView textEditor
		title: 'Highlighting';
		aptitude: BrGlamorousCodeEditorAptitude;
		text: 'wordWithCamelCase_and_underscore
	"Smalltalk comment"

	aSomething := aSomethingElse 
		doWith: [ :a | a value ] 
		andWith: ((Something named: ''something'');
		andThenSometingElse';
		styler: [ BrClassifierStyler for: self ]
]
