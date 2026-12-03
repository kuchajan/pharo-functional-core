"
Invalid validation. Holds a collection of errors.
"
Class {
	#name : 'ValidationInvalid',
	#superclass : 'Validation',
	#category : 'Functional-Core-ValidationTag',
	#package : 'Functional-Core',
	#tag : 'ValidationTag'
}

{ #category : 'comparing' }
ValidationInvalid >> = anObject [
	"Answer whether anObject is an invalid validation holding equal errors."

	^ self class = anObject class and: [ val = anObject errors ]
]

{ #category : 'accessing' }
ValidationInvalid >> errors [
	"Answer the errors carried by this invalid validation."

	^ val
]

{ #category : 'converting' }
ValidationInvalid >> flatMap: aBlock [
	"An invalid validation stays unchanged."

	^ self
]

{ #category : 'testing' }
ValidationInvalid >> isValid [
	^ false
]

{ #category : 'converting' }
ValidationInvalid >> map: aBlock [
	"An invalid validation stays unchanged."

	^ self
]

{ #category : 'converting' }
ValidationInvalid >> mapErrors: aBlock [
	"Apply aBlock to the collected errors."

	^ self class invalidAll: (aBlock value: val)
]

{ #category : 'printing' }
ValidationInvalid >> printOn: aStream [
	"Print a readable representation of this invalid validation."

	aStream nextPutAll: 'Invalid('.
	val
		do: [ :each | each printOn: aStream ]
		separatedBy: [ aStream nextPutAll: ', ' ].
	aStream nextPut: $)
]

{ #category : 'accessing' }
ValidationInvalid >> value [
	"An invalid validation has no value."

	^ self error: 'An invalid validation has no value'
]

{ #category : 'converting' }
ValidationInvalid >> zip: aValidation [
	"Answer an invalid validation collecting every error of both sides."

	^ aValidation isInvalid
		  ifTrue: [ self class invalidAll: val , aValidation errors ]
		  ifFalse: [ self ]
]
