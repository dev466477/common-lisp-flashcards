(defun CL-EKeyword-List ()
  (let ((E-LIST '(
    "ecase"
    "echo-stream"
    "echo-stream-input-stream"
    "echo-stream-output-stream"
    "ed"
    "eighth"
    "elt"
    "encode-universal-time"
    "end-of-file"
    "endp"
    "enough-namestring"
    "ensure-directories-exist"
    "ensure-generic-function"
    "eq"
    "eql"
    "equal"
    "equalp"
    "error"
    "etypecase"
    "eval"
    "eval-when"
    "evenp"
    "every"
    "exp"
    "export"
    "expt"
    "extended-char"
  )))
    (dotimes (i (length E-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i E-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) E-LIST)))
      (when word
        (show-word-info word)))))
