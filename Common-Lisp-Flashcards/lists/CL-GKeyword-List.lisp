(defun CL-GKeyword-List ()
  (let ((G-LIST '(
    "gcd"
    "generic-function"
    "gensym"
    "gentemp"
    "get"
    "get-decoded-time"
    "get-dispatch-macro-character"
    "get-internal-real-time"
    "get-internal-run-time"
    "get-macro-character"
    "get-output-stream-string"
    "get-properties"
    "get-setf-expansion"
    "get-universal-time"
    "getf"
    "gethash"
    "go"
    "graphic-char-p"
  )))
    (dotimes (i (length G-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i G-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) G-LIST)))
      (when word
        (show-word-info word)))))
