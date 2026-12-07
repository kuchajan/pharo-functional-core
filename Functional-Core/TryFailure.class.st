"
Failed attempt. Holds the error signalled by a computation.
"
Class {
	#name : 'TryFailure',
	#superclass : 'Try',
	#category : 'Functional-Core-TryTag',
	#package : 'Functional-Core',
	#tag : 'TryTag'
}

{ #category : 'comparing' }
TryFailure >> = anObject [
	"Answer whether anObject is a failure holding an equal error."

	^ self class = anObject class and: [ val = anObject error ]
]

{ #category : 'accessing' }
TryFailure >> error [
	"Answer the error that made this try fail."

	^ val
]

{ #category : 'converting' }
TryFailure >> flatMap: aBlock [
	"A failure stays unchanged."

	^ self
]

{ #category : 'testing' }
TryFailure >> isFailure [
	^ true
]

{ #category : 'testing' }
TryFailure >> isSuccess [
	^ false
]

{ #category : 'converting' }
TryFailure >> map: aBlock [
	"A failure stays unchanged."

	^ self
]

{ #category : 'printing' }
TryFailure >> printOn: aStream [
	"Print a readable representation of this failure."

	aStream nextPutAll: 'Failure('.
	val printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'converting' }
TryFailure >> recover: aBlock [
	"Apply aBlock to the failure error, capturing any error it raises."

	^ Try block: [ aBlock value: val ]
]

{ #category : 'converting' }
TryFailure >> recoverWith: aBlock [
	"Answer the try produced by applying aBlock to the failure error."

	^ aBlock value: val
]

{ #category : 'accessing' }
TryFailure >> value [
	"Signal the error that made this try fail."

	^ val signal
]
