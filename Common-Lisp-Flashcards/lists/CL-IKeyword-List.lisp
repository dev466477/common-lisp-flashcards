(defun CL-IKeyword-List ()
  (let ((I-LIST '(
    "identity"
    "if"
    "ignorable"
    "ignore"
    "ignore-errors"
    "imagpart"
    "import"
    "in-package"
    "incf"
    "initialize-instance"
    "inline"
    "input-stream-p"
    "inspect"
    "integer"
    "integer-decode-float"
    "integer-length"
    "integerp"
    "interactive-stream-p"
    "intern"
    "internal-time-units-per-second"
    "intersection"
    "invalid-method-error"
    "invoke-debugger"
    "invoke-restart"
    "invoke-restart-interactively"
    "isqrt"
  )))
    (dotimes (i (length I-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i I-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) I-LIST)))
      (when word
        (show-word-info word)))))
