"
Attempt container. Instances of this class are either <TrySuccess> holding a value or <TryFailure> holding an error.
"
Class {
	#name : 'Try',
	#superclass : 'Object',
	#instVars : [
		'val'
	],
	#category : 'Functional-Core-TryTag',
	#package : 'Functional-Core',
	#tag : 'TryTag'
}

{ #category : 'instance creation' }
Try class >> block: aBlock [
	"Evaluate aBlock, answering a success with its result or a failure with the
	signalled Error."

	^ [ self success: aBlock value ]
		  on: Error
		  do: [ :error | self failure: error ]
]

{ #category : 'instance creation' }
Try class >> failure: anError [
	"Answer a failed try holding anError."

	^ TryFailure new val: anError
]

{ #category : 'instance creation' }
Try class >> sequence: aCollection [
	"Answer a success holding the values of aCollection when every element is a
	success, otherwise the first failure."

	| values |
	values := OrderedCollection new.
	aCollection do: [ :each |
			each isSuccess ifFalse: [ ^ each ].
			values add: each value ].
	^ self success: values asArray
]

{ #category : 'instance creation' }
Try class >> success: aValue [
	"Answer a successful try holding aValue."

	^ TrySuccess new val: aValue
]

{ #category : 'instance creation' }
Try class >> traverse: aCollection using: aBlock [
	"Apply aBlock to every element and answer a success holding the results when
	every application answers a success, otherwise the first failure."

	^ self sequence: (aCollection collect: aBlock)
]

{ #category : 'instance creation' }
Try class >> zip: aTry with: anotherTry [
	"Answer a success holding both values when both tries succeeded, otherwise the
	first failure."

	aTry isSuccess ifFalse: [ ^ aTry ].
	anotherTry isSuccess ifFalse: [ ^ anotherTry ].
	^ self success: (Array with: aTry value with: anotherTry value)
]

{ #category : 'comparing' }
Try >> = anObject [
	"Answer whether anObject is a try of the same kind with the same content."

	self subclassResponsibility
]

{ #category : 'accessing' }
Try >> error [
	"Answer the error that made this try fail."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> flatMap: aBlock [
	"Answer the try produced by applying aBlock to the success value."

	self subclassResponsibility
]

{ #category : 'accessing' }
Try >> getOrElse: aDefault [
	"Answer the success value, otherwise aDefault."

	^ self isSuccess ifTrue: [ self value ] ifFalse: [ aDefault ]
]

{ #category : 'comparing' }
Try >> hash [
	"Answer a hash consistent with =."

	^ self class hash bitXor: val hash
]

{ #category : 'matching' }
Try >> ifFailure: aBlock [
	"Evaluate aBlock with the failure error. Answer its result, or nil."

	^ self isFailure ifTrue: [ aBlock value: self error ] ifFalse: [ nil ]
]

{ #category : 'matching' }
Try >> ifSuccess: aBlock [
	"Evaluate aBlock with the success value. Answer its result, or nil."

	^ self isSuccess ifTrue: [ aBlock value: self value ] ifFalse: [ nil ]
]

{ #category : 'testing' }
Try >> isFailure [
	"Answer whether this try failed."

	self subclassResponsibility
]

{ #category : 'testing' }
Try >> isSuccess [
	"Answer whether this try holds a value."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> map: aBlock [
	"Apply aBlock to the success value, capturing any error it raises."

	self subclassResponsibility
]

{ #category : 'printing' }
Try >> printOn: aStream [
	"Print a readable representation of this try."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> recover: aBlock [
	"Evaluate aBlock with the failure error, capturing any error it raises."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> recoverWith: aBlock [
	"Answer the try produced by applying aBlock to the failure error."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> toEither [
	"Answer a Left with the success value, or a Right with the failure error."

	^ self isSuccess
		  ifTrue: [ Either left: self value ]
		  ifFalse: [ Either right: self error ]
]

{ #category : 'converting' }
Try >> toOption [
	"Answer a Some with the success value, or None for a failure."

	^ self isSuccess ifTrue: [ Option some: self value ] ifFalse: [ Option none ]
]

{ #category : 'accessing' }
Try >> val [
	<private>

	^ val
]

{ #category : 'accessing' }
Try >> val: anObject [
	<private>

	val := anObject
]

{ #category : 'accessing' }
Try >> value [
	"Answer the success value. A failure signals its error."

	self subclassResponsibility
]

{ #category : 'converting' }
Try >> zip: aTry [
	"Answer a success holding both values when both tries succeeded, otherwise the
	first failure."

	^ self class zip: self with: aTry
]
