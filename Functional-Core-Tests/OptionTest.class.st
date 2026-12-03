"
Tests for the Option monad.
"
Class {
	#name : 'OptionTest',
	#superclass : 'TestCase',
	#category : 'Functional-Core-Tests',
	#package : 'Functional-Core-Tests'
}

{ #category : 'tests' }
OptionTest >> testContains [
	self assert: ((Option some: 5) contains: 5).
	self deny: ((Option some: 5) contains: 6).
	self deny: (Option none contains: 5)

]

{ #category : 'tests' }
OptionTest >> testEquality [
	self assert: (Option some: 5) = (Option some: 5).
	self deny: (Option some: 5) = (Option some: 6).
	self deny: (Option some: 5) = Option none.
	self deny: (Option some: 5) = 5.
	self assert: Option none = Option none.
	self deny: Option none = nil

]

{ #category : 'tests' }
OptionTest >> testExists [
	self assert: ((Option some: 5) exists: [ :v | v > 0 ]).
	self deny: ((Option some: 5) exists: [ :v | v < 0 ]).
	self deny: (Option none exists: [ :v | true ])

]

{ #category : 'tests' }
OptionTest >> testFilter [
	self assert: ((Option some: 5) filter: [ :v | v > 0 ]) value equals: 5.
	self assert: ((Option some: 5) filter: [ :v | v < 0 ]) isEmpty.
	self assert: (Option none filter: [ :v | true ]) isEmpty

]

{ #category : 'tests' }
OptionTest >> testFilterNot [
	self assert: ((Option some: 5) filterNot: [ :v | v < 0 ]) value equals: 5.
	self assert: ((Option some: 5) filterNot: [ :v | v > 0 ]) isEmpty

]

{ #category : 'tests' }
OptionTest >> testFlat [
	self assert: ((Option some: (Option some: 5)) flat value) equals: 5.
	self assert: (Option some: 5) flat isEmpty

]

{ #category : 'tests' }
OptionTest >> testFlatMap [
	self assert: (((Option some: 5) flatMap: [ :v | Option some: v + 1 ]) value) equals: 6.
	self assert: (Option none flatMap: [ :v | Option some: v + 1 ]) isEmpty

]

{ #category : 'tests' }
OptionTest >> testFold [
	self assert: ((Option some: 5) fold: [ :v | v + 1 ] ifEmpty: [ 0 ]) equals: 6.
	self assert: (Option none fold: [ :v | v + 1 ] ifEmpty: [ 0 ]) equals: 0

]

{ #category : 'tests' }
OptionTest >> testGetOrDefault [

	self assert: ((Option some: 5) getOrDefault: 0) equals: 5.
	self assert: (Option none getOrDefault: 0) equals: 0
]

{ #category : 'tests' }
OptionTest >> testGetOrElse [

	self assert: ((Option some: 5) getOrElse: 0) equals: 5.
	self assert: (Option none getOrElse: 0) equals: 0
]

{ #category : 'tests' }
OptionTest >> testHash [
	self assert: (Option some: 5) hash equals: (Option some: 5) hash.
	self assert: Option none hash equals: Option none hash

]

{ #category : 'tests' }
OptionTest >> testIfNone [
	self assert: ((Option some: 5) ifNone: [ 0 ]) isNil.
	self assert: (Option none ifNone: [ 0 ]) equals: 0

]

{ #category : 'tests' }
OptionTest >> testIfSome [
	self assert: ((Option some: 5) ifSome: [ :v | v + 1 ]) equals: 6.
	self assert: (Option none ifSome: [ :v | v + 1 ]) isNil

]

{ #category : 'tests' }
OptionTest >> testIsDefinedAndIsEmpty [
	self assert: (Option some: 5) isDefined.
	self deny: (Option some: 5) isEmpty.
	self deny: Option none isDefined.
	self assert: Option none isEmpty

]

{ #category : 'tests' }
OptionTest >> testMap [
	self assert: ((Option some: 5) map: [ :v | v + 1 ]) value equals: 6.
	self assert: (Option none map: [ :v | v + 1 ]) isEmpty

]

{ #category : 'tests' }
OptionTest >> testMatchSomeNone [
	self assert: ((Option some: 5) matchSome: [ :v | v + 1 ] none: [ 0 ]) equals: 6.
	self assert: (Option none matchSome: [ :v | v + 1 ] none: [ 0 ]) equals: 0

]

{ #category : 'tests' }
OptionTest >> testNoneIsSingleton [
	self assert: Option none == Option none.
	self assert: None new == Option none

]

{ #category : 'tests' }
OptionTest >> testNoneValueRaises [
	self should: [ Option none value ] raise: Error

]

{ #category : 'tests' }
OptionTest >> testPrintString [
	self assert: (Option some: 5) printString equals: 'Some(5)'.
	self assert: Option none printString equals: 'None'

]

{ #category : 'tests' }
OptionTest >> testSomeConstruction [
	| some |
	some := Option some: 5.
	self assert: some class equals: Some.
	self assert: some isDefined.
	self deny: some isEmpty

]

{ #category : 'tests' }
OptionTest >> testToEither [
	self assert: ((Option some: 5) toEither: 'error') isLeft.
	self assert: ((Option some: 5) toEither: 'error') value equals: 5.
	self assert: (Option none toEither: 'error') isRight.
	self assert: (Option none toEither: 'error') value equals: 'error'

]

{ #category : 'tests' }
OptionTest >> testValue [
	self assert: (Option some: 5) value equals: 5

]
