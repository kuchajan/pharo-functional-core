"
I am BaselineOfFunctionalCore, the Metacello baseline of pharo-functional-core.
"
Class {
	#name : #BaselineOfFunctionalCore,
	#superclass : #BaselineOf,
	#category : #BaselineOfFunctionalCore,
	#package : 'BaselineOfFunctionalCore'
}

{ #category : #baselines }
BaselineOfFunctionalCore >> baseline: spec [

	<baseline>
	spec
		for: #common
		do: [ spec package: 'Functional-Core' ]
]
