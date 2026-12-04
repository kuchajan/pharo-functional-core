# pharo-functional-core

Small functional types for Pharo: `Option` for optional values and `Either` for
values that may fail, plus a set of combinators to work with them instead of
`nil` and exceptions.

## Installation

Load the library with Metacello:

```smalltalk
Metacello new
	baseline: 'FunctionalCore';
	repository: 'github://kuchajan/pharo-functional-core:main';
	load
```

Load the tests as well with `load: #( 'tests' )`.

## Option

An `Option` is either a `Some` holding a value or the `None` singleton.

```smalltalk
Option some: 5          "=> Some(5)"
Option none             "=> None"
```

Construction goes through `Option some:` and `Option none`; `None` is a
singleton, so `Option none == Option none`.

### Creating and inspecting

```smalltalk
(Option some: 5) isDefined      "=> true"
(Option some: 5) isEmpty        "=> false"
(Option none) isDefined         "=> false"

(Option some: 5) value          "=> 5"
(Option none) value             "=> Error: 'None has no value'"

(Option some: 5) contains: 5    "=> true"
(Option none) contains: 5       "=> false"

(Option some: 5) exists: [ :v | v > 3 ]   "=> true"
(Option none) exists: [ :v | v > 3 ]      "=> false"
```

### Extracting values

```smalltalk
(Option some: 5) getOrDefault: 0   "=> 5"
(Option none) getOrDefault: 0      "=> 0"

(Option some: 5) getOrElse: 0      "=> 5"
(Option none) getOrElse: 0         "=> 0"

(Option some: 5) ifSome: [ :v | v + 1 ]   "=> 6"
(Option none) ifSome: [ :v | v + 1 ]      "=> nil"

(Option some: 5) ifNone: [ 0 ]            "=> nil"
(Option none) ifNone: [ 0 ]               "=> 0"

(Option some: 5) matchSome: [ :v | v + 1 ] none: [ 0 ]   "=> 6"
(Option none) matchSome: [ :v | v + 1 ] none: [ 0 ]      "=> 0"

(Option some: 5) fold: [ :v | v + 1 ] ifEmpty: [ 0 ]     "=> 6"
(Option none) fold: [ :v | v + 1 ] ifEmpty: [ 0 ]        "=> 0"
```

### Transforming

```smalltalk
(Option some: 5) map: [ :v | v * 2 ]                 "=> Some(10)"
(Option none) map: [ :v | v * 2 ]                    "=> None"

(Option some: 5) flatMap: [ :v | Option some: v + 1 ]   "=> Some(6)"
(Option none) flatMap: [ :v | Option some: v + 1 ]      "=> None"

(Option some: (Option some: 5)) flat   "=> Some(5)"
(Option some: 5) flat                  "=> None"

(Option some: 5) filter: [ :v | v > 3 ]     "=> Some(5)"
(Option some: 5) filter: [ :v | v > 10 ]    "=> None"
(Option some: 5) filterNot: [ :v | v > 10 ] "=> Some(5)"
```

### Combining

```smalltalk
Option sequence: { Option some: 1. Option some: 2 }   "=> Some(#(1 2))"
Option sequence: { Option some: 1. Option none }      "=> None"

Option traverse: #(1 2 3) using: [ :v | Option some: v * 2 ]
	"=> Some(#(2 4 6))"

(Option some: 1) zip: (Option some: 2)                "=> Some(#(1 2))"
(Option some: 1) zip: Option none                     "=> None"
Option zip: Option none with: (Option some: 2)        "=> None"
```

### Converting

```smalltalk
(Option some: 5) toEither: 'missing'   "=> Left(5)"
(Option none) toEither: 'missing'      "=> Right('missing')"
```

## Either

An `Either` is a `Left` or a `Right`. By convention in this library the left
side is the desired value and the right side carries the error.

```smalltalk
Either left: 5           "=> Left(5)"
Either right: 'error'    "=> Right('error')"
```

```smalltalk
(Either left: 5) isLeft       "=> true"
(Either left: 5) isRight      "=> false"
(Either right: 'error') isRight  "=> true"

(Either left: 5) value           "=> 5"
(Either right: 'error') value    "=> 'error'"
```

### Transforming

```smalltalk
(Either left: 5) map: [ :v | v + 1 ]              "=> Left(6)"
(Either right: 'error') map: [ :v | v + 1 ]       "=> Right('error')"

(Either left: 5) flatMap: [ :v | Either left: v + 1 ]    "=> Left(6)"
(Either right: 'error') flatMap: [ :v | Either left: v + 1 ]  "=> Right('error')"

(Either left: 5) mapLeft: [ :v | v + 1 ]          "=> Left(6)"
(Either right: 'error') mapRight: [ :e | e , '!' ]  "=> Right('error!')"

(Either left: 5) mapRight: [ :e | e , '!' ]       "=> Left(5)"
```

### Combining

```smalltalk
Either sequence: { Either left: 1. Either left: 2 }        "=> Left(#(1 2))"
Either sequence: { Either left: 1. Either right: 'error' } "=> Right('error')"

Either traverse: #(1 2 3) using: [ :v | Either left: v * 2 ]
	"=> Left(#(2 4 6))"

(Either left: 1) zip: (Either left: 2)        "=> Left(#(1 2))"
(Either left: 1) zip: (Either right: 'error') "=> Right('error')"
```

### Extracting values

```smalltalk
(Either left: 5) getOrElse: 0            "=> 5"
(Either right: 'error') getOrElse: 0     "=> 0"

(Either left: 5) foldLeft: [ :v | v + 1 ] right: [ :e | 0 ]    "=> 6"
(Either right: 'error') foldLeft: [ :v | v + 1 ] right: [ :e | e ]  "=> 'error'"
```

### Converting

```smalltalk
(Either left: 5) toOption        "=> Some(5)"
(Either right: 'error') toOption "=> None"
```

## Equality and printing

`Option` and `Either` compare and hash by content, so two independently
constructed values with the same content are equal and can be used as `Dictionary`
keys.

```smalltalk
(Option some: 5) = (Option some: 5)      "=> true"
(Option none) = (Option none)            "=> true"
(Either left: 5) = (Either left: 5)      "=> true"
(Either left: 5) = (Either right: 5)     "=> false"

(Option some: 5) printString      "=> 'Some(5)'"
(Option none) printString         "=> 'None'"
(Either left: 5) printString      "=> 'Left(5)'"
(Either right: 'error') printString  "=> 'Right(''error'')'"
```

## Tests

The test package `Functional-Core-Tests` covers both types:

```smalltalk
OptionTest suite debug    "25 tests for Option"
EitherTest suite debug    "16 tests for Either"
```

In the Test Runner, select the `Functional-Core-Tests` package instead.

## License

MIT, see [LICENSE](LICENSE).
