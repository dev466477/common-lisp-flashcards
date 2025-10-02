(defun CL-HKeyword-List ()
  (let ((H-LIST '(
    "handler-bind"
    "handler-case"
    "hash-table"
    "hash-table-count"
    "hash-table-p"
    "hash-table-rehash-size"
    "hash-table-rehash-threshold"
    "hash-table-size"
    "hash-table-test"
    "host-namestring"
  )))
    (dotimes (i (length H-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i H-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) H-LIST)))
      (when word
        (show-word-info word)))))
