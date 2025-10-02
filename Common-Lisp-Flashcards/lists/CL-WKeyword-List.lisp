(defun CL-WKeyword-List ()
  (let ((W-LIST '(
    "warn"
    "warning"
    "when"
    "wild-pathname-p"
    "with-accessors"
    "with-compilation-unit"
    "with-condition-restarts"
    "with-hash-table-iterator"
    "with-input-from-string"
    "with-open-file"
    "with-open-stream"
    "with-output-to-string"
    "with-package-iterator"
    "with-simple-restart"
    "with-slots"
    "with-standard-io-syntax"
    "write"
    "write-byte"
    "write-char"
    "write-line"
    "write-sequence"
    "write-string"
    "write-to-string"
  )))
    (dotimes (i (length W-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i W-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) W-LIST)))
      (when word
        (show-word-info word)))))
