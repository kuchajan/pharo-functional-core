"
Successful attempt. Holds the value produced by a computation that did not signal an error.
"
Class {
	#name : 'TrySuccess',
	#superclass : 'Try',
	#category : 'Functional-Core-TryTag',
	#package : 'Functional-Core',
	#tag : 'TryTag'
}

{ #category : 'comparing' }
TrySuccess >> = anObject [
	"Answer whether anObject is a success holding an equal value."

	^ self class = anObject class and: [ val = anObject value ]
]

{ #category : 'accessing' }
TrySuccess >> error [
	"A successful try carries no error."

	^ self error: 'A successful Try carries no error'
]

{ #category : 'converting' }
TrySuccess >> flatMap: aBlock [
	"Answer the try produced by applying aBlock to the success value."

	^ aBlock value: val
]

{ #category : 'testing' }
TrySuccess >> isFailure [
	^ false
]

{ #category : 'testing' }
TrySuccess >> isSuccess [
	^ true
]

{ #category : 'converting' }
TrySuccess >> map: aBlock [
	"Apply aBlock to the success value, capturing any error it raises."

	^ Try block: [ aBlock value: val ]
]

{ #category : 'printing' }
TrySuccess >> printOn: aStream [
	"Print a readable representation of this success."

	aStream nextPutAll: 'Success('.
	val printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'converting' }
TrySuccess >> recover: aBlock [
	"A success has nothing to recover."

	^ self
]

{ #category : 'converting' }
TrySuccess >> recoverWith: aBlock [
	"A success has nothing to recover."

	^ self
]

{ #category : 'accessing' }
TrySuccess >> value [
	"Answer the value of this success."

	^ val
]
