"
Valid validation. Holds a value and no errors.
"
Class {
	#name : 'ValidationValid',
	#superclass : 'Validation',
	#category : 'Functional-Core-ValidationTag',
	#package : 'Functional-Core',
	#tag : 'ValidationTag'
}

{ #category : 'comparing' }
ValidationValid >> = anObject [
	"Answer whether anObject is a valid validation holding an equal value."

	^ self class = anObject class and: [ val = anObject value ]
]

{ #category : 'accessing' }
ValidationValid >> errors [
	"A valid validation carries no errors."

	^ #()
]

{ #category : 'converting' }
ValidationValid >> flatMap: aBlock [
	"Answer the validation produced by applying aBlock to the valid value."

	^ aBlock value: val
]

{ #category : 'testing' }
ValidationValid >> isValid [
	^ true
]

{ #category : 'converting' }
ValidationValid >> map: aBlock [
	"Apply aBlock to the valid value."

	^ self class valid: (aBlock value: val)
]

{ #category : 'converting' }
ValidationValid >> mapErrors: aBlock [
	"A valid validation carries no errors to map."

	^ self
]

{ #category : 'printing' }
ValidationValid >> printOn: aStream [
	"Print a readable representation of this valid validation."

	aStream nextPutAll: 'Valid('.
	val printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'accessing' }
ValidationValid >> value [
	"Answer the value of this valid validation."

	^ val
]

{ #category : 'converting' }
ValidationValid >> zip: aValidation [
	"Answer a valid validation holding both values when both are valid, otherwise
	the invalid one."

	^ aValidation isInvalid
		  ifTrue: [ aValidation ]
		  ifFalse: [ self class valid: (Array with: val with: aValidation value) ]
]
