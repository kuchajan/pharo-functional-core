"
Tests for the Validation applicative.
"
Class {
	#name : 'ValidationTest',
	#superclass : 'TestCase',
	#category : 'Functional-Core-Tests',
	#package : 'Functional-Core-Tests'
}

{ #category : 'tests' }
ValidationTest >> testEqualityAndHash [

	self assert: (Validation valid: 1) = (Validation valid: 1).
	self deny: (Validation valid: 1) = (Validation valid: 2).
	self deny: (Validation valid: 1) = (Validation invalid: 1).
	self assert: (Validation invalid: 'a') = (Validation invalid: 'a').
	self deny: (Validation invalid: 'a') = (Validation invalid: 'b').
	self assert: (Validation invalid: 'a') hash equals: (Validation invalid: 'a') hash
]

{ #category : 'tests' }
ValidationTest >> testFlatMap [

	self assert: ((Validation valid: 5) flatMap: [ :value | Validation valid: value + 1 ]) value equals: 6.
	self assert: ((Validation valid: 5) flatMap: [ :value | Validation invalid: 'bad' ]) isInvalid.
	self assert: ((Validation invalid: 'a') flatMap: [ :value | Validation valid: value ]) errors equals: #( 'a' )
]

{ #category : 'tests' }
ValidationTest >> testGetOrElse [

	self assert: ((Validation valid: 5) getOrElse: 0) equals: 5.
	self assert: ((Validation invalid: 'a') getOrElse: 0) equals: 0
]

{ #category : 'tests' }
ValidationTest >> testIfValidIfInvalid [

	self assert: ((Validation valid: 5) ifValid: [ :value | value + 1 ]) equals: 6.
	self assert: ((Validation valid: 5) ifInvalid: [ :errors | 0 ]) isNil.
	self assert: ((Validation invalid: 'a') ifValid: [ :value | value + 1 ]) isNil.
	self assert: ((Validation invalid: 'a') ifInvalid: [ :errors | errors ]) equals: #( 'a' )
]

{ #category : 'tests' }
ValidationTest >> testInvalidAll [

	self assert: (Validation invalidAll: #( 'a' 'b' )) errors equals: #( 'a' 'b' ).
	self assert: (Validation invalidAll: #( 'a' 'b' )) isInvalid
]

{ #category : 'tests' }
ValidationTest >> testInvalidConstruction [

	| result |
	result := Validation invalid: 'bad'.
	self assert: result class equals: ValidationInvalid.
	self assert: result isInvalid.
	self deny: result isValid.
	self assert: result errors equals: #( 'bad' )
]

{ #category : 'tests' }
ValidationTest >> testMap [

	| invalid |
	invalid := Validation invalid: 'bad'.
	self assert: ((Validation valid: 5) map: [ :value | value * 2 ]) value equals: 10.
	self assert: ((invalid map: [ :value | value * 2 ]) == invalid)
]

{ #category : 'tests' }
ValidationTest >> testMapErrors [

	self assert: ((Validation invalidAll: #( 'a' 'b' )) mapErrors: [ :errors |
				 errors collect: [ :each | each asUppercase ] ]) errors equals: #( 'A' 'B' ).
	self assert: ((Validation valid: 5) mapErrors: [ :errors | #(  ) ]) value equals: 5
]

{ #category : 'tests' }
ValidationTest >> testPrintString [

	self assert: (Validation valid: 5) printString equals: 'Valid(5)'.
	self assert: (Validation invalidAll: #( 'a' 'b' )) printString equals: 'Invalid(''a'', ''b'')'
]

{ #category : 'tests' }
ValidationTest >> testSequenceAccumulatesErrors [

	| result |
	result := Validation sequence: { Validation valid: 1. Validation valid: 2 }.
	self assert: result isValid.
	self assert: result value equals: #( 1 2 ).
	result := Validation sequence: {
			          (Validation invalid: 'a').
			          (Validation valid: 1).
			          (Validation invalid: 'b') }.
	self assert: result isInvalid.
	self assert: result errors equals: #( 'a' 'b' )
]

{ #category : 'tests' }
ValidationTest >> testToEither [

	self assert: (Validation valid: 5) toEither isLeft.
	self assert: (Validation valid: 5) toEither value equals: 5.
	self assert: (Validation invalid: 'a') toEither isRight.
	self assert: (Validation invalid: 'a') toEither value equals: #( 'a' )
]

{ #category : 'tests' }
ValidationTest >> testToOption [

	self assert: (Validation valid: 5) toOption value equals: 5.
	self assert: (Validation invalid: 'a') toOption isEmpty
]

{ #category : 'tests' }
ValidationTest >> testTraverse [

	self assert: ((Validation traverse: #( 1 2 3 ) using: [ :each | Validation valid: each * 2 ]) value) equals: #( 2 4 6 ).
	self assert: (Validation traverse: #( 1 2 3 ) using: [ :each |
				 each even
					 ifTrue: [ Validation valid: each ]
					 ifFalse: [ Validation invalid: each ] ]) errors equals: #( 1 3 )
]

{ #category : 'tests' }
ValidationTest >> testValidConstruction [

	| result |
	result := Validation valid: 5.
	self assert: result class equals: ValidationValid.
	self assert: result isValid.
	self deny: result isInvalid.
	self assert: result errors isEmpty
]

{ #category : 'tests' }
ValidationTest >> testValueOnInvalidSignals [

	self should: [ (Validation invalid: 'bad') value ] raise: Error
]

{ #category : 'tests' }
ValidationTest >> testZipAccumulatesErrors [

	| result |
	result := (Validation invalid: 'a') zip: (Validation invalid: 'b').
	self assert: result isInvalid.
	self assert: result errors equals: #( 'a' 'b' ).
	result := (Validation invalid: 'a') zip: (Validation valid: 1).
	self assert: result errors equals: #( 'a' )
]

{ #category : 'tests' }
ValidationTest >> testZipWithValid [

	| result |
	self assert: ((Validation valid: 1) zip: (Validation valid: 2)) value equals: #( 1 2 ).
	result := Validation zip: (Validation valid: 1) with: (Validation invalid: 'b').
	self assert: result isInvalid.
	self assert: result errors equals: #( 'b' )
]
