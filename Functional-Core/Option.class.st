"
Optional container. Instances of this class are either <None> or <Some> when value is present.
"
Class {
	#name : 'Option',
	#superclass : 'Object',
	#category : 'Functional-Core-OptionTag',
	#package : 'Functional-Core',
	#tag : 'OptionTag'
}

{ #category : 'instance' }
Option class >> none [
	^ None new.

]

{ #category : 'instance creation' }
Option class >> sequence: aCollection [
	"Answer a Some holding the values of aCollection when every element is a Some,
	otherwise None."

	| values |
	values := OrderedCollection new.
	aCollection do: [ :each |
			each isDefined ifFalse: [ ^ self none ].
			values add: each value ].
	^ self some: values asArray
]

{ #category : 'instance' }
Option class >> some: aValue [
	"^ Some new instVarNamed: 'val' put: aValue."
	^ Some new: aValue.

]

{ #category : 'instance creation' }
Option class >> traverse: aCollection using: aBlock [
	"Apply aBlock to every element and answer a Some holding the results when every
	application answers a Some, otherwise None."

	^ self sequence: (aCollection collect: aBlock)
]

{ #category : 'instance creation' }
Option class >> zip: anOption with: anotherOption [
	"Answer a Some holding both values when both options are Some, otherwise None."

	(anOption isDefined and: [ anotherOption isDefined ]) ifFalse: [ ^ self none ].
	^ self some: (Array with: anOption value with: anotherOption value)
]

{ #category : 'comparing' }
Option >> = anObject [
	"Answer whether anObject is an Option with the same content."

	self subclassResponsibility
]

{ #category : 'comparing' }
Option >> contains: aValue [
	"Returns true if <Some> contains aValue, false in all other cases".
	self subclassResponsibility.
]

{ #category : 'testing' }
Option >> exists: aBlock [
"Returns true in <Some> contains value which satisfies aBlock. Returns false in all other cases."
	self subclassResponsibility.
]

{ #category : 'accessing' }
Option >> filter: aBlock [
	"Returns <Optional> with value of this <Optional> IFF this <Optional> is <Some> and satisfies <aPredicate>. In all other cases <None> is returned."

	self subclassResponsibility.
]

{ #category : 'accessing' }
Option >> filterNot: aBlock [
	"Returns <Optional> with value of this <Optional> IFF this <Optional> is <Some> and does not satisfy <aBlock>. In all other cases <None> is returned."

	self subclassResponsibility.
]

{ #category : 'converting' }
Option >> flat [
	self subclassResponsibility.
]

{ #category : 'converting' }
Option >> flatMap: aBlock [
	self subclassResponsibility.
]

{ #category : 'converting' }
Option >> fold: aBlock ifEmpty: anEmpty [

	self subclassResponsibility.
]

{ #category : 'accessing' }
Option >> getOrDefault: aDefault [
	self subclassResponsibility.
]

{ #category : 'accessing' }
Option >> getOrElse: aDefault [
	"Answer the contained value when present, otherwise aDefault."

	^ self isDefined
		  ifTrue: [ self value ]
		  ifFalse: [ aDefault ]
]

{ #category : 'comparing' }
Option >> hash [
	"Answer a hash consistent with =."

	self subclassResponsibility
]

{ #category : 'matching' }
Option >> ifNone: aBlock [
	"Evaluate aBlock when this option is empty. Answer its result, or nil."

	^ self isDefined
		  ifTrue: [ nil ]
		  ifFalse: [ aBlock value ]
]

{ #category : 'matching' }
Option >> ifSome: aBlock [
	"Evaluate aBlock with the contained value when present. Answer its result, or nil."

	^ self isDefined
		  ifTrue: [ aBlock value: self value ]
		  ifFalse: [ nil ]
]

{ #category : 'testing' }
Option >> isDefined [

	self subclassResponsibility.
]

{ #category : 'testing' }
Option >> isEmpty [

	self subclassResponsibility.
]

{ #category : 'converting' }
Option >> map: aBlock [
	self subclassResponsibility.
]

{ #category : 'matching' }
Option >> matchSome: someblock none: noneBlock [
	self subclassResponsibility.
]

{ #category : 'printing' }
Option >> printOn: aStream [
	"Print a readable representation of this option."

	self subclassResponsibility
]

{ #category : 'converting' }
Option >> toEither: anError [
	"Answer a left either with the contained value, or a right either with anError."

	^ self isDefined
		  ifTrue: [ Either left: self value ]
		  ifFalse: [ Either right: anError ]
]

{ #category : 'accessing' }
Option >> value [
	"Return the value contained in this option. <None> signals an error."

	self subclassResponsibility
]

{ #category : 'converting' }
Option >> zip: anOption [
	"Answer a Some holding both values when both options are Some, otherwise None."

	^ self class zip: self with: anOption
]
