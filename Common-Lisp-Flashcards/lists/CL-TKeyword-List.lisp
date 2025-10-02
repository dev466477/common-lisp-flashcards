(defun CL-TKeyword-List ()
  (let ((T-LIST '(
    "t"
    "tagbody"
    "tailp"
    "tan"
    "tanh"
    "tenth"
    "terpri"
    "the"
    "third"
    "throw"
    "time"
    "trace"
    "translate-logical-pathname"
    "translate-pathname"
    "tree-equal"
    "truename"
    "truncate"
    "two-way-stream"
    "two-way-stream-input-stream"
    "two-way-stream-output-stream"
    "type"
    "type-error"
    "type-error-datum"
    "type-error-expected-type"
    "type-of"
    "typecase"
    "typep"
  )))
    (dotimes (i (length T-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i T-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) T-LIST)))
      (when word
        (show-word-info word)))))
