"
I am BaselineOfFunctionalCore, the Metacello baseline of pharo-functional-core.
"
Class {
	#name : 'BaselineOfFunctionalCore',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfFunctionalCore',
	#package : 'BaselineOfFunctionalCore'
}

{ #category : 'baselines' }
BaselineOfFunctionalCore >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec package: 'Functional-Core'.
			spec package: 'Functional-Core-Tests' with: [ spec requires: #( 'Functional-Core' ) ].
			spec
				group: 'default' with: #( 'Functional-Core' );
				group: 'tests' with: #( 'Functional-Core' 'Functional-Core-Tests' ) ]
]
