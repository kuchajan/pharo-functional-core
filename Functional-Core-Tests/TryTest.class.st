"
Tests for the Try monad.
"
Class {
	#name : 'TryTest',
	#superclass : 'TestCase',
	#category : 'Functional-Core-Tests',
	#package : 'Functional-Core-Tests'
}

{ #category : 'tests' }
TryTest >> testBlockFailure [

	| result |
	result := Try block: [ 1 / 0 ].
	self assert: result isFailure.
	self deny: result isSuccess.
	self assert: (result error isKindOf: ZeroDivide)
]

{ #category : 'tests' }
TryTest >> testBlockSuccess [

	self assert: (Try block: [ 1 + 1 ]) value equals: 2.
	self assert: (Try block: [ 1 + 1 ]) isSuccess.
	self deny: (Try block: [ 1 + 1 ]) isFailure
]

{ #category : 'tests' }
TryTest >> testEqualityAndHash [

	| error |
	error := Error new.
	self assert: (Try success: 5) = (Try success: 5).
	self deny: (Try success: 5) = (Try success: 6).
	self deny: (Try success: 5) = (Try failure: error).
	self assert: (Try failure: error) = (Try failure: error).
	self deny: (Try failure: error) = (Try failure: Error new).
	self assert: (Try success: 5) hash equals: (Try success: 5) hash
]

{ #category : 'tests' }
TryTest >> testErrorOnSuccessSignals [

	self should: [ (Try success: 5) error ] raise: Error
]

{ #category : 'tests' }
TryTest >> testFailureConstruction [

	| result |
	result := Try failure: Error new.
	self assert: result class equals: TryFailure.
	self assert: result isFailure.
	self deny: result isSuccess
]

{ #category : 'tests' }
TryTest >> testFlatMap [

	self assert: ((Try success: 5) flatMap: [ :value | Try success: value + 1 ]) value equals: 6.
	self assert: ((Try failure: Error new) flatMap: [ :value | Try success: value ]) isFailure
]

{ #category : 'tests' }
TryTest >> testGetOrElse [

	self assert: ((Try success: 5) getOrElse: 0) equals: 5.
	self assert: ((Try failure: Error new) getOrElse: 0) equals: 0
]

{ #category : 'tests' }
TryTest >> testIfSuccessIfFailure [

	self assert: ((Try success: 5) ifSuccess: [ :value | value + 1 ]) equals: 6.
	self assert: ((Try success: 5) ifFailure: [ :error | 'recovered' ]) isNil.
	self assert: ((Try failure: Error new) ifSuccess: [ :value | value + 1 ]) isNil.
	self assert: ((Try failure: Error new) ifFailure: [ :error | 'recovered' ]) equals: 'recovered'
]

{ #category : 'tests' }
TryTest >> testMap [

	| failure |
	failure := Try failure: Error new.
	self assert: ((Try success: 5) map: [ :value | value * 2 ]) value equals: 10.
	self assert: ((Try success: 5) map: [ :value | value / 0 ]) isFailure.
	self assert: ((failure map: [ :value | value * 2 ]) == failure)
]

{ #category : 'tests' }
TryTest >> testPrintString [

	self assert: (Try success: 5) printString equals: 'Success(5)'.
	self assert: ((Try failure: (Error new messageText: 'boom'; yourself)) printString beginsWith: 'Failure(')
]

{ #category : 'tests' }
TryTest >> testRecover [

	self assert: ((Try block: [ 1 / 0 ]) recover: [ :error | 0 ]) value equals: 0.
	self assert: ((Try success: 5) recover: [ :error | 0 ]) value equals: 5.
	self assert: ((Try block: [ 1 / 0 ]) recover: [ :error | 1 / 0 ]) isFailure
]

{ #category : 'tests' }
TryTest >> testRecoverWith [

	self assert: ((Try failure: Error new) recoverWith: [ :error | Try success: 1 ]) value equals: 1.
	self assert: ((Try success: 5) recoverWith: [ :error | Try success: 1 ]) value equals: 5
]

{ #category : 'tests' }
TryTest >> testSequence [

	| failure |
	self assert: (Try sequence: { Try success: 1. Try success: 2 }) value equals: #( 1 2 ).
	failure := Try failure: Error new.
	self assert: (Try sequence: { Try success: 1. failure. Try success: 2 }) == failure.
	self assert: (Try sequence: #(  )) value equals: #(  )
]

{ #category : 'tests' }
TryTest >> testSuccessConstruction [

	| result |
	result := Try success: 5.
	self assert: result class equals: TrySuccess.
	self assert: result isSuccess.
	self deny: result isFailure
]

{ #category : 'tests' }
TryTest >> testToEither [

	self assert: (Try success: 5) toEither isLeft.
	self assert: (Try success: 5) toEither value equals: 5.
	self assert: (Try failure: Error new) toEither isRight
]

{ #category : 'tests' }
TryTest >> testToOption [

	self assert: (Try success: 5) toOption value equals: 5.
	self assert: (Try failure: Error new) toOption isEmpty
]

{ #category : 'tests' }
TryTest >> testTraverse [

	self assert: ((Try traverse: #( 1 2 3 ) using: [ :each | Try success: each * 2 ]) value) equals: #( 2 4 6 ).
	self assert: (Try traverse: #( 1 2 3 ) using: [ :each |
				 each = 2
					 ifTrue: [ Try failure: Error new ]
					 ifFalse: [ Try success: each ] ]) isFailure
]

{ #category : 'tests' }
TryTest >> testValueOnFailureSignals [

	self should: [ (Try block: [ 1 / 0 ]) value ] raise: ZeroDivide
]

{ #category : 'tests' }
TryTest >> testZip [

	| failure |
	self assert: ((Try success: 1) zip: (Try success: 2)) value equals: #( 1 2 ).
	failure := Try failure: Error new.
	self assert: ((Try success: 1) zip: failure) == failure.
	self assert: (Try zip: failure with: failure) == failure
]
