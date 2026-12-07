# pharo-functional-core

Small functional types for Pharo: `Option` for optional values, `Either` for values that may fail, `Try` for computations that may raise, and `Validation` for results that collect every error, plus a set of combinators to work with them instead of `nil` and exceptions.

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

Construction goes through `Option some:` and `Option none`; `None` is a singleton, so `Option none == Option none`.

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

An `Either` is a `Left` or a `Right`. By convention in this library the left side is the desired value and the right side carries the error.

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

## Try

`Try` wraps a computation: it is either a `TrySuccess` holding the result or a `TryFailure` holding the `Error` that was raised.

```smalltalk
Try block: [ 1 + 1 ]         "=> Success(2)"
Try block: [ 1 / 0 ]         "=> Failure(ZeroDivide)"
Try success: 5               "=> Success(5)"
Try failure: ZeroDivide new  "=> Failure(ZeroDivide)"
```

### Inspecting

```smalltalk
(Try success: 5) isSuccess      "=> true"
(Try success: 5) isFailure      "=> false"

(Try success: 5) value          "=> 5"
(Try block: [ 1 / 0 ]) value    "=> signals ZeroDivide"
(Try block: [ 1 / 0 ]) error    "=> ZeroDivide"
(Try success: 5) error          "=> signals Error: 'A successful Try carries no error'"
```

### Extracting values

```smalltalk
(Try success: 5) getOrElse: 0                   "=> 5"
(Try failure: ZeroDivide new) getOrElse: 0      "=> 0"

(Try success: 5) ifSuccess: [ :v | v + 1 ]      "=> 6"
(Try failure: ZeroDivide new) ifSuccess: [ :v | v + 1 ]  "=> nil"
(Try success: 5) ifFailure: [ :e | 0 ]          "=> nil"
(Try failure: ZeroDivide new) ifFailure: [ :e | 0 ]      "=> 0"
```

### Transforming

```smalltalk
(Try success: 5) map: [ :v | v * 2 ]           "=> Success(10)"
(Try success: 5) map: [ :v | v / 0 ]           "=> Failure(ZeroDivide)"
(Try failure: ZeroDivide new) map: [ :v | v * 2 ]  "=> Failure(ZeroDivide)"

(Try success: 5) flatMap: [ :v | Try success: v + 1 ]  "=> Success(6)"

(Try block: [ 1 / 0 ]) recover: [ :e | 0 ]              "=> Success(0)"
(Try block: [ 1 / 0 ]) recoverWith: [ :e | Try success: 0 ]  "=> Success(0)"
```

### Combining

```smalltalk
Try sequence: { Try success: 1. Try success: 2 }   "=> Success(#(1 2))"
Try sequence: { Try success: 1. Try failure: ZeroDivide new }
	"=> Failure(ZeroDivide)"

Try traverse: #(1 2 3) using: [ :v | Try success: v * 2 ]
	"=> Success(#(2 4 6))"

(Try success: 1) zip: (Try success: 2)                "=> Success(#(1 2))"
(Try success: 1) zip: (Try failure: ZeroDivide new)   "=> Failure(ZeroDivide)"
```

### Converting

```smalltalk
(Try success: 5) toOption             "=> Some(5)"
(Try failure: ZeroDivide new) toOption  "=> None"

(Try success: 5) toEither             "=> Left(5)"
(Try failure: ZeroDivide new) toEither  "=> Right(ZeroDivide)"
```

## Validation

`Validation` is either a `ValidationValid` holding a value or a `ValidationInvalid` holding every error found. Unlike `Either` it does not stop at the first error, so combining validations accumulates them.

```smalltalk
Validation valid: 5                            "=> Valid(5)"
Validation invalid: 'bad name'                 "=> Invalid('bad name')"
Validation invalidAll: #('bad name' 'bad age') "=> Invalid('bad name', 'bad age')"
```

### Inspecting

```smalltalk
(Validation valid: 5) isValid       "=> true"
(Validation valid: 5) isInvalid     "=> false"

(Validation valid: 5) value          "=> 5"
(Validation invalid: 'bad') value    "=> signals Error: 'An invalid validation has no value'"
(Validation valid: 5) errors         "=> #()"
(Validation invalid: 'bad') errors   "=> #('bad')"
```

### Extracting values

```smalltalk
(Validation valid: 5) getOrElse: 0        "=> 5"
(Validation invalid: 'bad') getOrElse: 0  "=> 0"

(Validation valid: 5) ifValid: [ :v | v + 1 ]      "=> 6"
(Validation invalid: 'bad') ifValid: [ :v | v + 1 ]  "=> nil"
(Validation valid: 5) ifInvalid: [ :errors | 0 ]     "=> nil"
(Validation invalid: 'bad') ifInvalid: [ :errors | errors ]  "=> #('bad')"
```

### Transforming

```smalltalk
(Validation valid: 5) map: [ :v | v * 2 ]        "=> Valid(10)"
(Validation invalid: 'bad') map: [ :v | v * 2 ]  "=> Invalid('bad')"

(Validation invalidAll: #('a' 'b')) mapErrors: [ :errors |
	errors collect: [ :each | each asUppercase ] ]   "=> Invalid('A', 'B')"

(Validation valid: 5) flatMap: [ :v | Validation valid: v + 1 ]   "=> Valid(6)"
(Validation valid: 5) flatMap: [ :v | Validation invalid: 'bad' ] "=> Invalid('bad')"
```

### Combining

```smalltalk
((Validation invalid: 'name') zip: (Validation invalid: 'age'))
	"=> Invalid('name', 'age')"

Validation sequence: { Validation valid: 1. Validation invalid: 'a'. Validation invalid: 'b' }
	"=> Invalid('a', 'b')"

Validation traverse: #(1 2 3) using: [ :v |
	v even ifTrue: [ Validation valid: v ] ifFalse: [ Validation invalid: v ] ]
	"=> Invalid(1, 3)"
```

### Converting

```smalltalk
(Validation valid: 5) toOption        "=> Some(5)"
(Validation invalid: 'bad') toOption  "=> None"

(Validation valid: 5) toEither        "=> Left(5)"
(Validation invalid: 'bad') toEither  "=> Right(#('bad'))"
```

## Equality and printing

`Option`, `Either`, `Try` and `Validation` compare and hash by content, so two independently constructed values with the same content are equal and can be used as `Dictionary` keys.

```smalltalk
(Option some: 5) = (Option some: 5)      "=> true"
(Option none) = (Option none)            "=> true"
(Either left: 5) = (Either left: 5)      "=> true"
(Either left: 5) = (Either right: 5)     "=> false"
(Try success: 5) = (Try success: 5)      "=> true"
(Validation invalid: 'a') = (Validation invalid: 'a')  "=> true"

(Option some: 5) printString      "=> 'Some(5)'"
(Option none) printString         "=> 'None'"
(Either left: 5) printString      "=> 'Left(5)'"
(Either right: 'error') printString  "=> 'Right(''error'')'"
(Try success: 5) printString      "=> 'Success(5)'"
(Try block: [ 1 / 0 ]) printString  "=> 'Failure(ZeroDivide)'"
(Validation valid: 5) printString "=> 'Valid(5)'"
(Validation invalid: 'bad') printString  "=> 'Invalid(''bad'')'"
```

## Tests

The test package `Functional-Core-Tests` covers all four types:

```smalltalk
OptionTest suite debug      "22 tests for Option"
EitherTest suite debug      "13 tests for Either"
TryTest suite debug         "19 tests for Try"
ValidationTest suite debug  "17 tests for Validation"
```

In the Test Runner, select the `Functional-Core-Tests` package instead.

## License

MIT, see [LICENSE](LICENSE).
