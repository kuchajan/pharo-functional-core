"
Either container. Instances of this class are either <EitherLeft>, which typically contains a desired value, or <EitherRight>, which typically contains an error value. This implementation tries to be orientation agnostic.
"
Class {
	#name : 'Either',
	#superclass : 'Object',
	#instVars : [
		'val'
	],
	#category : 'Functional-Core-EitherTag',
	#package : 'Functional-Core',
	#tag : 'EitherTag'
}

{ #category : 'instance creation' }
Either class >> left: aVal [

	^ EitherLeft new val: aVal
]

{ #category : 'instance creation' }
Either class >> right: aVal [

	^ EitherRight new val: aVal
]

{ #category : 'comparing' }
Either >> = anObject [
	"Answer whether anObject is the same side of Either with an equal value."

	^ self class = anObject class and: [ val = anObject value ]
]

{ #category : 'converting' }
Either >> flatMap: aBlock [
	"Map the desired (left) value to another either. A right side is returned unchanged."

	^ self flatMapLeft: aBlock
]

{ #category : 'converting' }
Either >> flatMapLeft: aBlock [
	"Maps the value via the block if this is instance of <EitherLeft> and returns the result, otherwise returns itself with no changes."
	^ self subclassResponsibility.
]

{ #category : 'converting' }
Either >> flatMapRight: aBlock [
	"Maps the value via the block if this is instance of <EitherRight> and returns the result, otherwise returns itself with no changes."
	^ self subclassResponsibility.
]

{ #category : 'converting' }
Either >> foldLeft: leftBlock right: rightBlock [
	"Fold this either by applying the block matching its side."

	^ self isLeft
		  ifTrue: [ leftBlock value: val ]
		  ifFalse: [ rightBlock value: val ]
]

{ #category : 'accessing' }
Either >> getOrElse: aDefault [
	"Answer the value of the desired (left) side, otherwise aDefault."

	^ self isLeft
		  ifTrue: [ val ]
		  ifFalse: [ aDefault ]
]

{ #category : 'comparing' }
Either >> hash [
	"Answer a hash consistent with =."

	^ self class hash bitXor: val hash
]

{ #category : 'testing' }
Either >> isLeft [
	"Returns true if <Either> is a <EitherLeft>, false otherwise"
	^ self subclassResponsibility.
]

{ #category : 'testing' }
Either >> isRight [
	"Returns true if <Either> is a <EitherRight>, false otherwise"
	^ self subclassResponsibility.
]

{ #category : 'converting' }
Either >> map: aBlock [
	"Map the desired (left) value. A right side is returned unchanged."

	^ self mapLeft: aBlock
]

{ #category : 'converting' }
Either >> mapLeft: aBlock [
	"Maps the value via the block if this is instance of <EitherLeft> and returns a new instance of <EitherLeft>, otherwise returns itself with no changes."
	^ self subclassResponsibility.
]

{ #category : 'converting' }
Either >> mapRight: aBlock [
	"Maps the value via the block if this is instance of <EitherRight> and returns a new instance of <EitherRight> with result value, otherwise returns itself with no changes."
	^ self subclassResponsibility.
]

{ #category : 'printing' }
Either >> printOn: aStream [
	"Print a readable representation of this either side."

	self subclassResponsibility
]

{ #category : 'converting' }
Either >> toOption [
	"Answer a Some with the left value, or None for a right side."

	^ self isLeft
		  ifTrue: [ Option some: val ]
		  ifFalse: [ Option none ]
]

{ #category : 'accessing' }
Either >> val: anObject [

	<private>
	val := anObject
]

{ #category : 'accessing' }
Either >> value [
	"Return the value contained in this either side."

	^ val
]
