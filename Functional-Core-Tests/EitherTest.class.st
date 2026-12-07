"
Tests for the Either monad.
"
Class {
	#name : 'EitherTest',
	#superclass : 'TestCase',
	#category : 'Functional-Core-Tests',
	#package : 'Functional-Core-Tests'
}

{ #category : 'tests' }
EitherTest >> testEquality [
	self assert: (Either left: 5) = (Either left: 5).
	self deny: (Either left: 5) = (Either left: 6).
	self deny: (Either left: 5) = (Either right: 5).
	self deny: (Either left: 5) = 5.
	self assert: (Either right: 'error') = (Either right: 'error')

]

{ #category : 'tests' }
EitherTest >> testFlatMap [
	self assert: ((Either left: 5) flatMap: [ :v | Either left: v + 1 ]) value equals: 6.
	self assert: ((Either right: 'error') flatMap: [ :v | Either left: v + 1 ]) isRight

]

{ #category : 'tests' }
EitherTest >> testFlatMapLeftAndFlatMapRight [
	self assert: ((Either left: 5) flatMapLeft: [ :v | Either left: v + 1 ]) value equals: 6.
	self assert: ((Either right: 'error') flatMapLeft: [ :v | Either left: v + 1 ]) isRight.
	self assert: ((Either right: 'error') flatMapRight: [ :e | Either right: e , '!' ]) value equals: 'error!'.
	self assert: ((Either left: 5) flatMapRight: [ :e | Either right: e , '!' ]) isLeft

]

{ #category : 'tests' }
EitherTest >> testFold [
	self assert: ((Either left: 5) foldLeft: [ :v | v + 1 ] right: [ :e | 0 ]) equals: 6.
	self assert: ((Either right: 'error') foldLeft: [ :v | v + 1 ] right: [ :e | 'err: ' , e ]) equals: 'err: error'

]

{ #category : 'tests' }
EitherTest >> testGetOrElse [

	self assert: ((Either left: 5) getOrElse: 0) equals: 5.
	self assert: ((Either right: 'error') getOrElse: 0) equals: 0
]

{ #category : 'tests' }
EitherTest >> testHash [
	self assert: (Either left: 5) hash equals: (Either left: 5) hash.
	self assert: (Either right: 'error') hash equals: (Either right: 'error') hash

]

{ #category : 'tests' }
EitherTest >> testLeftConstruction [
	| left |
	left := Either left: 5.
	self assert: left class equals: EitherLeft.
	self assert: left isLeft.
	self deny: left isRight

]

{ #category : 'tests' }
EitherTest >> testMap [
	self assert: ((Either left: 5) map: [ :v | v + 1 ]) value equals: 6.
	self assert: ((Either right: 'error') map: [ :v | v + 1 ]) value equals: 'error'.
	self assert: ((Either right: 'error') map: [ :v | v + 1 ]) isRight

]

{ #category : 'tests' }
EitherTest >> testMapLeftAndMapRight [
	self assert: ((Either left: 5) mapLeft: [ :v | v + 1 ]) value equals: 6.
	self assert: ((Either right: 'error') mapLeft: [ :v | v + 1 ]) isRight.
	self assert: ((Either right: 'error') mapRight: [ :e | e , '!' ]) value equals: 'error!'.
	self assert: ((Either left: 5) mapRight: [ :e | e , '!' ]) isLeft

]

{ #category : 'tests' }
EitherTest >> testPrintString [
	self assert: (Either left: 5) printString equals: 'Left(5)'.
	self assert: (Either right: 'error') printString equals: 'Right(''error'')'

]

{ #category : 'tests' }
EitherTest >> testRightConstruction [
	| right |
	right := Either right: 'error'.
	self assert: right class equals: EitherRight.
	self assert: right isRight.
	self deny: right isLeft

]

{ #category : 'tests' }
EitherTest >> testSequence [

	| result |
	result := Either sequence: {
			          (Either left: 1).
			          (Either left: 2) }.
	self assert: result isLeft.
	self assert: result value equals: #( 1 2 ).
	self
		assert: (Either sequence: {
					 (Either left: 1).
					 (Either right: 'first').
					 (Either right: 'second') }) value
		equals: 'first'.
	self assert: (Either sequence: #(  )) value equals: #(  )
]

{ #category : 'tests' }
EitherTest >> testToOption [
	self assert: ((Either left: 5) toOption) value equals: 5.
	self assert: (Either right: 'error') toOption isEmpty

]

{ #category : 'tests' }
EitherTest >> testTraverse [

	self assert: (Either traverse: #( 1 2 3 ) using: [ :each | Either left: each * 2 ]) value equals: #( 2 4 6 ).
	self
		assert: (Either traverse: #( 1 2 3 ) using: [ :each |
					 each = 2
						 ifTrue: [ Either right: 'odd' ]
						 ifFalse: [ Either left: each ] ]) value
		equals: 'odd'
]

{ #category : 'tests' }
EitherTest >> testValue [
	self assert: (Either left: 5) value equals: 5.
	self assert: (Either right: 'error') value equals: 'error'

]

{ #category : 'tests' }
EitherTest >> testZip [

	self assert: ((Either left: 1) zip: (Either left: 2)) value equals: #( 1 2 ).
	self assert: ((Either left: 1) zip: (Either right: 'error')) value equals: 'error'.
	self assert: ((Either right: 'first') zip: (Either right: 'second')) value equals: 'first'
]
