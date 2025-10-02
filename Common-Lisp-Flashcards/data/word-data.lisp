(defparameter *cl-word-data*
  '(("abort"
     :category "control"
     :definition "Transfers control to a restart named ABORT, typically to abort an operation."
     :example "(abort) ;; exits current operation or restarts")
    ("abs"
     :category "math"
     :definition "Returns the absolute value of a number."
     :example "(abs -5) ;; => 5")
    ("acons"
     :category "list"
     :definition "Creates a new cons cell and prepends it to an alist."
     :example "(acons 'x 1 '((y . 2))) ;; => ((x . 1) (y . 2))")
    ("acos"
     :category "math"
     :definition "Returns the arc cosine of a number."
     :example "(acos 0) ;; => ~1.5707963267948966 (π/2)")
    ("acosh"
     :category "math"
     :definition "Hyperbolic arc cosine. Returns the inverse hyperbolic cosine of a number."
     :example "(acosh 1.5) ;; => 0.9624236501192069")
    ("add-method"
     :category "CLOS"
     :definition "Adds a method to a generic function."
     :example "(add-method #'print-object (defmethod print-object ((obj my-class) stream) ...))")
    ("adjoin"
     :category "list"
     :definition "Adds an item to a list if it’s not already present."
     :example "(adjoin 3 '(1 2 3)) ;; => (1 2 3)")
    ("adjust-array"
     :category "array"
     :definition "Changes the dimensions or contents of an array."
     :example "(adjust-array #(1 2 3) 5 :initial-element 0) ;; => #(1 2 3 0 0)")
    ("adjustable-array-p"
     :category "array"
     :definition "Returns T if the array is adjustable."
     :example "(adjustable-array-p (make-array 3 :adjustable t)) ;; => T")
    ("allocate-instance"
     :category "CLOS"
     :definition "Allocates but does not initialize a CLOS object."
     :example "(allocate-instance (find-class 'my-class))")
    ("alpha-char-p"
     :category "char"
     :definition "Returns T if the character is an alphabetic character."
     :example "(alpha-char-p #\A) ;; => T")
    ("alphanumericp"
     :category "char"
     :definition "Returns T if the character is alphanumeric."
     :example "(alphanumericp #\1) ;; => T")
    ("and"
     :category "logic"
     :definition "Logical AND. Short-circuits and returns the first false value or last true."
     :example "(and t t nil) ;; => NIL")
    ("append"
     :category "list"
     :definition "Concatenates lists together."
     :example "(append '(1 2) '(3 4)) ;; => (1 2 3 4)")
    ("apply"
     :category "function"
     :definition "Calls a function with arguments from a list."
     :example "(apply #'+ '(1 2 3)) ;; => 6")
    ("apropos"
     :category "debug"
     :definition "Searches for symbols whose names contain a given substring."
     :example "(apropos "map") ;; => lists all symbols with 'map' in the name")
    ("apropos-list"
     :category "debug"
     :definition "Returns a list of matching symbols (like apropos, but doesn’t print)."
     :example "(apropos-list "map") ;; => list of symbols")
    ("aref"
     :category "array"
     :definition "Accesses an element of an array."
     :example "(aref #(10 20 30) 1) ;; => 20")
    ("arithmetic-error"
     :category "condition"
     :definition "Condition type for numeric computation errors."
     :example "(handler-case (/ 1 0) (arithmetic-error (e) 'caught)) ;; => 'caught")
    ("arithmetic-error-operands"
     :category "condition"
     :definition "Returns operands involved in an arithmetic error."
     :example "(handler-case (/ 1 0) (arithmetic-error (e) (arithmetic-error-operands e)))")
    ("arithmetic-error-operation"
     :category "condition"
     :definition "Returns the operation that caused an arithmetic error."
     :example "(handler-case (/ 1 0) (arithmetic-error (e) (arithmetic-error-operation e)))")
    ("array"
     :category "type"
     :definition "Type specifier for arrays."
     :example "(typep #(1 2 3) 'array) ;; => T")
    ("array-dimension"
     :category "array"
     :definition "Returns the size of a given array dimension."
     :example "(array-dimension #2A((1 2) (3 4)) 1) ;; => 2")
    ("array-dimension-limit"
     :category "limit"
     :definition "The maximum size of a single array dimension."
     :example "array-dimension-limit ;; => platform-dependent constant")
    ("array-dimensions"
     :category "array"
     :definition "Returns a list of the array’s dimensions."
     :example "(array-dimensions #2A((1 2) (3 4))) ;; => (2 2)")
    ("array-displacement"
     :category "array"
     :definition "Returns the displaced-to array and offset."
     :example "(array-displacement (make-array 5 :displaced-to #(1 2 3 4 5) :displaced-index-offset 1))")
    ("array-element-type"
     :category "array"
     :definition "Returns the type of elements stored in the array."
     :example "(array-element-type #(1 2 3)) ;; => T")
    ("array-has-fill-pointer-p"
     :category "array"
     :definition "Returns T if the array has a fill pointer."
     :example "(array-has-fill-pointer-p (make-array 5 :fill-pointer 0)) ;; => T")
    ("array-in-bounds-p"
     :category "array"
     :definition "Returns T if the given indices are valid for the array."
     :example "(array-in-bounds-p #(1 2 3) 2) ;; => T")
    ("array-rank"
     :category "array"
     :definition "Returns the number of dimensions (rank) of the array."
     :example "(array-rank #2A((1 2) (3 4))) ;; => 2")
    ("array-rank-limit"
     :category "limit"
     :definition "Maximum allowed number of array dimensions."
     :example "array-rank-limit ;; => implementation constant")
    ("array-row-major-index"
     :category "array"
     :definition "Converts subscripts to a single row-major index."
     :example "(array-row-major-index #2A((1 2) (3 4)) 1 1) ;; => 3")
    ("array-total-size"
     :category "array"
     :definition "Returns total number of elements in the array."
     :example "(array-total-size #(1 2 3)) ;; => 3")
    ("array-total-size-limit"
     :category "limit"
     :definition "Maximum number of elements an array can hold."
     :example "array-total-size-limit ;; => implementation constant")
    ("arrayp"
     :category "array"
     :definition "Returns T if the argument is an array."
     :example "(arrayp #(1 2 3)) ;; => T")
    ("ash"
     :category "bit"
     :definition "Arithmetic shift. Shifts a number left/right by a number of bits."
     :example "(ash 2 3) ;; => 16")
    ("asin"
     :category "math"
     :definition "Arc sine. Returns the inverse sine of a number."
     :example "(asin 1) ;; => π/2")
    ("asinh"
     :category "math"
     :definition "Inverse hyperbolic sine."
     :example "(asinh 1.0) ;; => ~0.881")
    ("assert"
     :category "debug"
     :definition "Ensures a condition holds or signals an error."
     :example "(assert (= 2 2)) ;; => NIL (no error)")
    ("assoc"
     :category "list"
     :definition "Searches an alist for a key using `eql`."
     :example "(assoc 'a '((a . 1) (b . 2))) ;; => (a . 1)")
    ("assoc-if"
     :category "list"
     :definition "Searches an alist using a predicate function."
     :example "(assoc-if #'evenp '((1 . a) (2 . b))) ;; => (2 . b)")
    ("assoc-if-not"
     :category "list"
     :definition "Inverse predicate-based alist search."
     :example "(assoc-if-not #'evenp '((1 . a) (2 . b))) ;; => (1 . a)")
    ("atan"
     :category "math"
     :definition "Returns the arc tangent, optionally of two arguments (y and x)."
     :example "(atan 1) ;; => π/4")
    ("atanh"
     :category "math"
     :definition "Returns inverse hyperbolic tangent."
     :example "(atanh 0.5) ;; => ~0.549")
    ("atom"
     :category "type"
     :definition "Returns T if the object is not a cons cell (i.e., an atom)."
     :example "(atom 'x) ;; => T")
     ;; B entries
    ("base-char"
     :category "type"
     :definition "A subtype of character with implementation-defined limitations."
     :example "(typep #\a 'base-char)")
    ("base-string"
     :category "type"
     :definition "A string consisting only of base characters."
     :example "(typep "abc" 'base-string)")
    ("bignum"
     :category "type"
     :definition "An integer of arbitrary size, larger than fixnum."
     :example "(typep 999999999999999 'bignum)")
    ("bit"
     :category "type"
     :definition "The type of a binary digit (0 or 1)."
     :example "(typep 1 'bit)")
    ("bit-and"
     :category "bitwise"
     :definition "Performs bitwise AND on two bit arrays."
     :example "(bit-and #*1100 #*1010) ; ⇒ #*1000")
    ("bit-andc1"
     :category "bitwise"
     :definition "Bitwise AND complement of first with second."
     :example "(bit-andc1 #*1100 #*1010) ; ⇒ #*0010")
    ("bit-andc2"
     :category "bitwise"
     :definition "Bitwise AND of first with complement of second."
     :example "(bit-andc2 #*1100 #*1010) ; ⇒ #*0100")
    ("bit-eqv"
     :category "bitwise"
     :definition "Bitwise equivalence."
     :example "(bit-eqv #*1100 #*1010) ; ⇒ #*0110")
    ("bit-ior"
     :category "bitwise"
     :definition "Bitwise inclusive OR."
     :example "(bit-ior #*1100 #*1010) ; ⇒ #*1110")
    ("bit-nand"
     :category "bitwise"
     :definition "Bitwise NOT of AND."
     :example "(bit-nand #*1100 #*1010) ; ⇒ #*0111")
    ("bit-nor"
     :category "bitwise"
     :definition "Bitwise NOT of OR."
     :example "(bit-nor #*1100 #*1010) ; ⇒ #*0001")
    ("bit-not"
     :category "bitwise"
     :definition "Bitwise NOT."
     :example "(bit-not #*1100) ; ⇒ #*0011")
    ("bit-orc1"
     :category "bitwise"
     :definition "Bitwise OR of complement of first with second."
     :example "(bit-orc1 #*1100 #*1010) ; ⇒ #*1110")
    ("bit-orc2"
     :category "bitwise"
     :definition "Bitwise OR of first with complement of second."
     :example "(bit-orc2 #*1100 #*1010) ; ⇒ #*1101")
    ("bit-vector"
     :category "type"
     :definition "A vector of bits."
     :example "#*1011")
    ("bit-vector-p"
     :category "predicate"
     :definition "Returns T if the object is a bit vector."
     :example "(bit-vector-p #*1011) ; ⇒ T")
    ("bit-xor"
     :category "bitwise"
     :definition "Bitwise exclusive OR."
     :example "(bit-xor #*1100 #*1010) ; ⇒ #*0110")
    ("block"
     :category "control"
     :definition "Establishes a named block for return."
     :example "(block my-block (return-from my-block 42))")
    ("boole"
     :category "bitwise"
     :definition "Performs bit-wise logical operations on integers."
     :example "(boole boole-and 12 10) ; ⇒ 8")
    ("boole-1"
     :category "bitwise"
     :definition "Returns the first integer."
     :example "(boole boole-1 12 10) ; ⇒ 12")
    ("boole-2"
     :category "bitwise"
     :definition "Returns the second integer."
     :example "(boole boole-2 12 10) ; ⇒ 10")
    ("boole-and"
     :category "bitwise"
     :definition "Bitwise AND."
     :example "(boole boole-and 12 10) ; ⇒ 8")
    ("boole-andc1"
     :category "bitwise"
     :definition "Bitwise AND of complement of first with second."
     :example "(boole boole-andc1 12 10)")
    ("boole-andc2"
     :category "bitwise"
     :definition "Bitwise AND of first with complement of second."
     :example "(boole boole-andc2 12 10)")
    ("boole-c1"
     :category "bitwise"
     :definition "Bitwise complement of first."
     :example "(boole boole-c1 12 10)")
    ("boole-c2"
     :category "bitwise"
     :definition "Bitwise complement of second."
     :example "(boole boole-c2 12 10)")
    ("boole-clr"
     :category "bitwise"
     :definition "Always returns 0."
     :example "(boole boole-clr 12 10)")
    ("boole-eqv"
     :category "bitwise"
     :definition "Bitwise equivalence."
     :example "(boole boole-eqv 12 10)")
    ("boole-ior"
     :category "bitwise"
     :definition "Bitwise inclusive OR."
     :example "(boole boole-ior 12 10)")
    ("boole-nand"
     :category "bitwise"
     :definition "Bitwise NAND."
     :example "(boole boole-nand 12 10)")
    ("boole-nor"
     :category "bitwise"
     :definition "Bitwise NOR."
     :example "(boole boole-nor 12 10)")
    ("boole-orc1"
     :category "bitwise"
     :definition "Bitwise OR of complement of first with second."
     :example "(boole boole-orc1 12 10)")
    ("boole-orc2"
     :category "bitwise"
     :definition "Bitwise OR of first with complement of second."
     :example "(boole boole-orc2 12 10)")
    ("boole-set"
     :category "bitwise"
     :definition "Always returns -1 (all bits set)."
     :example "(boole boole-set 12 10)")
    ("boole-xor"
     :category "bitwise"
     :definition "Bitwise exclusive OR."
     :example "(boole boole-xor 12 10)")
    ("boolean"
     :category "type"
     :definition "A type specifier for T or NIL."
     :example "(typep t 'boolean)")
    ("both-case-p"
     :category "char"
     :definition "Checks if a character has both upper and lower case."
     :example "(both-case-p #\A) ; ⇒ T")
    ("boundp"
     :category "predicate"
     :definition "Checks if a variable is bound."
     :example "(boundp '*print-length*)")
    ("break"
     :category "debug"
     :definition "Invokes the debugger."
     :example "(break \"Stop here\")")
    ("broadcast-stream"
     :category "stream"
     :definition "Creates a stream that writes to multiple streams."
     :example "(make-broadcast-stream *standard-output*)")
    ("broadcast-stream-streams"
     :category "stream"
     :definition "Returns a list of the streams in a broadcast stream."
     :example "(broadcast-stream-streams (make-broadcast-stream *standard-output*))")
    ("built-in-class"
     :category "oop"
     :definition "A class of built-in types."
     :example "(find-class 'integer)")
    ("butlast"
     :category "list"
     :definition "Returns a list minus the last N elements."
     :example "(butlast '(1 2 3 4) 2) ; ⇒ (1 2)")
    ("byte"
     :category "type"
     :definition "Describes a byte specifier."
     :example "(byte 8 0)")
    ("byte-position"
     :category "type"
     :definition "Returns the position from a byte specifier."
     :example "(byte-position (byte 8 0)) ; ⇒ 0")
    ("byte-size"
     :category "type"
     :definition "Returns the size from a byte specifier."
     :example "(byte-size (byte 8 0)) ; ⇒ 8")
    ("caaaar"
     :category ""
     :definition ""
     :example "")
    ("caaadr"
     :category ""
     :definition ""
     :example "")
    ("caaar"
     :category ""
     :definition ""
     :example "")
    ("caadar"
     :category ""
     :definition ""
     :example "")
    ("caaddr"
     :category ""
     :definition ""
     :example "")
    ("caadr"
     :category ""
     :definition ""
     :example "")
    ("caar"
     :category ""
     :definition ""
     :example "")
    ("cadaar"
     :category ""
     :definition ""
     :example "")
    ("cadadr"
     :category ""
     :definition ""
     :example "")
    ("cadar"
     :category ""
     :definition ""
     :example "")
    ("caddar"
     :category ""
     :definition ""
     :example "")
    ("cadddr"
     :category ""
     :definition ""
     :example "")
    ("caddr"
     :category ""
     :definition ""
     :example "")
    ("cadr"
     :category ""
     :definition ""
     :example "")
    ("call-arguments-limit"
     :category ""
     :definition ""
     :example "")
    ("call-method"
     :category ""
     :definition ""
     :example "")
    ("call-next-method"
     :category ""
     :definition ""
     :example "")
    ("car"
     :category ""
     :definition ""
     :example "")
    ("case"
     :category ""
     :definition ""
     :example "")
    ("catch"
     :category ""
     :definition ""
     :example "")
    ("ccase"
     :category ""
     :definition ""
     :example "")
    ("cdaaar"
     :category ""
     :definition ""
     :example "")
    ("cdaadr"
     :category ""
     :definition ""
     :example "")
    ("cdaar"
     :category ""
     :definition ""
     :example "")
    ("cdadar"
     :category ""
     :definition ""
     :example "")
    ("cdaddr"
     :category ""
     :definition ""
     :example "")
    ("cdadr"
     :category "
     "
     :definition ""
     :example "")
    ("cdar"
     :category ""
     :definition ""
     :example "")
    ("cddaar"
     :category ""
     :definition ""
     :example "")
    ("cddadr"
     :category ""
     :definition ""
     :example "")
    ("cddar"
     :category ""
     :definition ""
     :example "")
    ("cdddar"
     :category ""
     :definition ""
     :example "")
    ("cddddr"
     :category ""
     :definition ""
     :example "")
    ("cdddr"
     :category ""
     :definition ""
     :example "")
    ("cddr"
     :category ""
     :definition ""
     :example "")
    ("cdr"
     :category ""
     :definition ""
     :example "")
    ("ceiling"
     :category ""
     :definition ""
     :example "")
    ("cell-error"
     :category ""
     :definition ""
     :example "")
    ("cell-error-name"
     :category ""
     :definition ""
     :example "")
    ("cerror"
     :category ""
     :definition ""
     :example "")
    ("change-class"
     :category ""
     :definition ""
     :example "")
    ("char"
     :category ""
     :definition ""
     :example "")
    ("char-code"
     :category ""
     :definition ""
     :example "")
    ("char-code-limit"
     :category ""
     :definition ""
     :example "")
    ("char-downcase"
     :category ""
     :definition ""
     :example "")
    ("char-greaterp"
     :category ""
     :definition ""
     :example "")
    ("char-int"
     :category ""
     :definition ""
     :example "")
    ("char-lessp"
     :category ""
     :definition ""
     :example "")
    ("char-name"
     :category ""
     :definition ""
     :example "")
    ("char-not-equal"
     :category ""
     :definition ""
     :example "")
    ("char-not-greaterp"
     :category ""
     :definition ""
     :example "")
    ("char-not-lessp"
     :category ""
     :definition ""
     :example "")
    ("char-upcase"
     :category ""
     :definition ""
     :example "")
    ("char/="
     :category ""
     :definition ""
     :example "")
    ("char<"
     :category ""
     :definition ""
     :example "")
    ("char<="
     :category ""
     :definition ""
     :example "")
    ("char="
     :category ""
     :definition ""
     :example "")
    ("char>"
     :category ""
     :definition ""
     :example "")
    ("char>="
     :category ""
     :definition ""
     :example "")
    ("character"
     :category ""
     :definition ""
     :example "")
    ("characterp"
     :category ""
     :definition ""
     :example "")
    ("check-type"
     :category ""
     :definition ""
     :example "")
    ("cis"
     :category ""
     :definition ""
     :example "")
    ("class"
     :category ""
     :definition ""
     :example "")
    ("class-name"
     :category ""
     :definition ""
     :example "")
    ("class-of"
     :category ""
     :definition ""
     :example "")
    ("clear-input"
     :category ""
     :definition ""
     :example "")
    ("clear-output"
     :category ""
     :definition ""
     :example "")
    ("close"
     :category ""
     :definition ""
     :example "")
    ("clrhash"
     :category ""
     :definition ""
     :example "")
    ("code-char"
     :category ""
     :definition ""
     :example "")
    ("coerce"
     :category ""
     :definition ""
     :example "")
    ("compilation-speed"
     :category ""
     :definition ""
     :example "")
    ("compile"
     :category ""
     :definition ""
     :example "")
    ("compile-file"
     :category ""
     :definition ""
     :example "")
    ("compile-file-pathname"
     :category ""
     :definition ""
     :example "")
    ("compiled-function"
     :category ""
     :definition ""
     :example "")
    ("compiled-function-p"
     :category ""
     :definition ""
     :example "")
    ("compiler-macro"
     :category ""
     :definition ""
     :example "")
    ("compiler-macro-function"
     :category ""
     :definition ""
     :example "")
    ("complement"
     :category ""
     :definition ""
     :example "")
    ("complexp"
     :category ""
     :definition ""
     :example "")
    ("compute-applicable-methods"
     :category ""
     :definition ""
     :example "")
    ("compute-restarts"
     :category ""
     :definition ""
     :example "")
    ("concatenate"
     :category ""
     :definition ""
     :example "")
    ("concatenated-stream"
     :category ""
     :definition ""
     :example "")
    ("concatenated-stream-streams"
     :category ""
     :definition ""
     :example "")
    ("cond"
     :category ""
     :definition ""
     :example "")
    ("condition"
     :category ""
     :definition ""
     :example "")
    ("conjugate"
     :category ""
     :definition ""
     :example "")
    ("cons"
     :category ""
     :definition ""
     :example "")
    ("consp"
     :category ""
     :definition ""
     :example "")
    ("constantly"
     :category ""
     :definition ""
     :example "")
    ("constantp"
     :category ""
     :definition ""
     :example "")
    ("continue"
     :category ""
     :definition ""
     :example "")
    ("control-error"
     :category ""
     :definition ""
     :example "")
    ("copy-alist"
     :category ""
     :definition ""
     :example "")
    ("copy-list"
     :category ""
     :definition ""
     :example "")
    ("copy-pprint-dispatch"
     :category ""
     :definition ""
     :example "")
    ("copy-readtable"
     :category ""
     :definition ""
     :example "")
    ("copy-seq"
     :category ""
     :definition ""
     :example "")
    ("copy-structure"
     :category ""
     :definition ""
     :example "")
    ("copy-symbol"
     :category ""
     :definition ""
     :example "")
    ("copy-tree"
     :category ""
     :definition ""
     :example "")
    ("cos"
     :category ""
     :definition ""
     :example "")
    ("cosh"
     :category ""
     :definition ""
     :example "")
    ("count"
     :category ""
     :definition ""
     :example "")
    ("count-if"
     :category ""
     :definition ""
     :example "")
    ("count-if-not"
     :category ""
     :definition ""
     :example "")
    ("ctypecase"
     :category ""
     :definition ""
     :example "")
     )
)
