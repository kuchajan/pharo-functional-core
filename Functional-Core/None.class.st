"
None instance of <Optional>. Contains no value.
"
Class {
	#name : 'None',
	#superclass : 'Option',
	#classVars : [
		'UniqueInstance'
	],
	#category : 'Functional-Core-OptionTag',
	#package : 'Functional-Core',
	#tag : 'OptionTag'
}

{ #category : 'instance creation' }
None class >> new [
	"Answer the singleton None instance."

	^ self uniqueInstance
]

{ #category : 'instance creation' }
None class >> uniqueInstance [
	"Answer the singleton None instance, creating it on first use."

	^ UniqueInstance ifNil: [ UniqueInstance := self basicNew ]
]

{ #category : 'comparing' }
None >> = anObject [
	"Answer whether anObject is also a None."

	^ self class = anObject class
]

{ #category : 'comparing' }
None >> contains: aValue [
	"Returns true if <Some> contains aValue, false in all other cases".
	^ false.
]

{ #category : 'testing' }
None >> exists: aBlock [
	^ false.
]

{ #category : 'accessing' }
None >> filter: aBlock [

	^ self
]

{ #category : 'accessing' }
None >> filterNot: aBlock [

	^ self.
]

{ #category : 'converting' }
None >> flat [
	^ self.
]

{ #category : 'converting' }
None >> flatMap: aBlock [
	^self.
]

{ #category : 'converting' }
None >> fold: aBlock ifEmpty: anEmpty [
	"Answer the result of evaluating the empty branch."

	^ anEmpty value
]

{ #category : 'accessing' }
None >> getOrDefault: aDefault [
	^aDefault.
]

{ #category : 'comparing' }
None >> hash [
	"Answer a hash consistent with =."

	^ self class hash
]

{ #category : 'testing' }
None >> isDefined [

	^ false.
]

{ #category : 'testing' }
None >> isEmpty [

	^ true.
]

{ #category : 'converting' }
None >> map: aBlock [
	^self.
]

{ #category : 'matching' }
None >> matchSome: someblock none: noneBlock [
	^ noneBlock value.
]

{ #category : 'printing' }
None >> printOn: aStream [
	"Print a readable representation of None."

	aStream nextPutAll: 'None'
]

{ #category : 'accessing' }
None >> value [
	"<None> contains no value."

	^ self error: 'None has no value'
]
