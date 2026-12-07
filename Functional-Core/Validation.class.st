"
Accumulating validation container. Instances of this class are either <ValidationValid> holding a value or <ValidationInvalid> holding a collection of errors.
"
Class {
	#name : 'Validation',
	#superclass : 'Object',
	#instVars : [
		'val'
	],
	#category : 'Functional-Core-ValidationTag',
	#package : 'Functional-Core',
	#tag : 'ValidationTag'
}

{ #category : 'instance creation' }
Validation class >> invalid: anError [
	"Answer an invalid validation holding a single error."

	^ self invalidAll: (Array with: anError)
]

{ #category : 'instance creation' }
Validation class >> invalidAll: aCollection [
	"Answer an invalid validation holding every error of aCollection."

	^ ValidationInvalid new val: aCollection asArray
]

{ #category : 'instance creation' }
Validation class >> sequence: aCollection [
	"Answer a valid validation holding the values of aCollection when every element
	is valid, otherwise an invalid one collecting every error."

	| values errors |
	values := OrderedCollection new.
	errors := OrderedCollection new.
	aCollection do: [ :each |
			each isValid
				ifTrue: [ values add: each value ]
				ifFalse: [ errors addAll: each errors ] ].
	errors ifNotEmpty: [ ^ self invalidAll: errors asArray ].
	^ self valid: values asArray
]

{ #category : 'instance creation' }
Validation class >> traverse: aCollection using: aBlock [
	"Apply aBlock to every element and answer a valid validation holding the results
	when every application is valid, otherwise an invalid one collecting every
	error."

	^ self sequence: (aCollection collect: aBlock)
]

{ #category : 'instance creation' }
Validation class >> valid: aValue [
	"Answer a valid validation holding aValue."

	^ ValidationValid new val: aValue
]

{ #category : 'instance creation' }
Validation class >> zip: aValidation with: anotherValidation [
	"Answer a valid validation holding both values when both are valid, otherwise
	an invalid one collecting every error."

	^ aValidation zip: anotherValidation
]

{ #category : 'comparing' }
Validation >> = anObject [
	"Answer whether anObject is a validation of the same kind with the same content."

	self subclassResponsibility
]

{ #category : 'accessing' }
Validation >> errors [
	"Answer the errors carried by this validation."

	self subclassResponsibility
]

{ #category : 'converting' }
Validation >> flatMap: aBlock [
	"Answer the validation produced by applying aBlock to the valid value."

	self subclassResponsibility
]

{ #category : 'accessing' }
Validation >> getOrElse: aDefault [
	"Answer the valid value, otherwise aDefault."

	^ self isValid ifTrue: [ self value ] ifFalse: [ aDefault ]
]

{ #category : 'comparing' }
Validation >> hash [
	"Answer a hash consistent with =."

	^ self class hash bitXor: val hash
]

{ #category : 'matching' }
Validation >> ifInvalid: aBlock [
	"Evaluate aBlock with the errors. Answer its result, or nil."

	^ self isInvalid ifTrue: [ aBlock value: self errors ] ifFalse: [ nil ]
]

{ #category : 'matching' }
Validation >> ifValid: aBlock [
	"Evaluate aBlock with the valid value. Answer its result, or nil."

	^ self isValid ifTrue: [ aBlock value: self value ] ifFalse: [ nil ]
]

{ #category : 'testing' }
Validation >> isInvalid [
	"Answer whether this validation carries errors."

	^ self isValid not
]

{ #category : 'testing' }
Validation >> isValid [
	"Answer whether this validation carries a value."

	self subclassResponsibility
]

{ #category : 'converting' }
Validation >> map: aBlock [
	"Apply aBlock to the valid value. An invalid validation stays unchanged."

	self subclassResponsibility
]

{ #category : 'converting' }
Validation >> mapErrors: aBlock [
	"Apply aBlock to the collected errors. A valid validation stays unchanged."

	self subclassResponsibility
]

{ #category : 'printing' }
Validation >> printOn: aStream [
	"Print a readable representation of this validation."

	self subclassResponsibility
]

{ #category : 'converting' }
Validation >> toEither [
	"Answer a Left with the valid value, or a Right with the collected errors."

	^ self isValid
		  ifTrue: [ Either left: self value ]
		  ifFalse: [ Either right: self errors ]
]

{ #category : 'converting' }
Validation >> toOption [
	"Answer a Some with the valid value, or None when invalid."

	^ self isValid ifTrue: [ Option some: self value ] ifFalse: [ Option none ]
]

{ #category : 'accessing' }
Validation >> val [
	<private>

	^ val
]

{ #category : 'accessing' }
Validation >> val: anObject [
	<private>

	val := anObject
]

{ #category : 'accessing' }
Validation >> value [
	"Answer the valid value. An invalid validation signals an error."

	self subclassResponsibility
]

{ #category : 'converting' }
Validation >> zip: aValidation [
	"Answer a valid validation holding both values when both are valid, otherwise
	an invalid one collecting every error."

	self subclassResponsibility
]
