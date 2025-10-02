(defun CL-AKeyword-List ()
  (let ((A-LIST '(
    "abort"
    "abs"
    "acons"
    "acos"
    "acosh"
    "add-method"
    "adjoin"
    "adjust-array"
    "adjustable-array-p"
    "allocate-instance"
    "alpha-char-p"
    "alphanumericp"
    "and"
    "append"
    "apply"
    "apropos"
    "apropos-list"
    "aref"
    "arithmetic-error"
    "arithmetic-error-operands"
    "arithmetic-error-operation"
    "array"
    "array-dimension"
    "array-dimension-limit"
    "array-dimensions"
    "array-displacement"
    "array-element-type"
    "array-has-fill-pointer-p"
    "array-in-bounds-p"
    "array-rank"
    "array-rank-limit"
    "array-row-major-index"
    "array-total-size"
    "array-total-size-limit"
    "arrayp"
    "ash"
    "asin"
    "asinh"
    "assert"
    "assoc"
    "assoc-if"
    "assoc-if-not"
    "atan"
    "atanh"
    "atom"
  )))
    (dotimes (i (length A-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i A-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) A-LIST)))
      (when word
        (show-word-info word)))))
