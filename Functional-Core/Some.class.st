"
Some instance of <Optional>. Contains value.
"
Class {
	#name : 'Some',
	#superclass : 'Option',
	#instVars : [
		'val'
	],
	#category : 'Functional-Core-OptionTag',
	#package : 'Functional-Core',
	#tag : 'OptionTag'
}

{ #category : 'instance creation' }
Some class >> new [
	

	^ (thisContext sender receiver = Some) ifTrue: [ super new ] ifFalse: [ self error: 'Instantiation of <Some> is protected. Use <Option some: aValue>'] .
]

{ #category : 'instance creation' }
Some class >> new: aValue [
	
	^ self new val: aValue.
]

{ #category : 'comparing' }
Some >> = anObject [
	"Answer whether anObject is a Some containing an equal value."

	^ self class = anObject class and: [ val = anObject value ]
]

{ #category : 'comparing' }
Some >> contains: aValue [
	^ val = aValue.
]

{ #category : 'testing' }
Some >> exists: aBlock [

	^ aBlock value: val.
]

{ #category : 'accessing' }
Some >> filter: aBlock [

	^ (aBlock value: val) ifTrue: [ self ] ifFalse: [ Option none ].
]

{ #category : 'accessing' }
Some >> filterNot: aBlock [

	^ (aBlock value: val) ifTrue: [ Option none ] ifFalse: [ self	]. 
]

{ #category : 'converting' }
Some >> flat [
	^ (val class = Some) ifTrue: [ val ] ifFalse: [ Option none ].
]

{ #category : 'converting' }
Some >> flatMap: aBlock [
	^ aBlock value: val.
]

{ #category : 'converting' }
Some >> fold: aBlock ifEmpty: anEmpty [
	^ aBlock value: val.
]

{ #category : 'accessing' }
Some >> getOrDefault: aDefault [
	^val.
]

{ #category : 'comparing' }
Some >> hash [
	"Answer a hash consistent with =."

	^ self class hash bitXor: val hash
]

{ #category : 'testing' }
Some >> isDefined [

	^ true.
]

{ #category : 'testing' }
Some >> isEmpty [

	^ false.
]

{ #category : 'converting' }
Some >> map: aBlock [
	^ Option some: (aBlock value: val).
]

{ #category : 'matching' }
Some >> matchSome: someblock none: noneBlock [
	^ someblock value: val.
]

{ #category : 'printing' }
Some >> printOn: aStream [
	"Print a readable representation of this Some."

	aStream nextPutAll: 'Some('.
	val printOn: aStream.
	aStream nextPut: $)
]

{ #category : 'accessing' }
Some >> val: aValue [
<private>
	val := aValue.

]

{ #category : 'accessing' }
Some >> value [
	"Return the value contained in this <Some>."

	^ val
]
