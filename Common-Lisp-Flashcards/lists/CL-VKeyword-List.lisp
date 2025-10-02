(defun CL-VKeyword-List ()
  (let ((V-LIST '(
    "values"
    "values-list"
    "variable"
    "vector"
    "vector-pop"
    "vector-push"
    "vector-push-extend"
    "vectorp"
  )))
    (dotimes (i (length V-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i V-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) V-LIST)))
      (when word
        (show-word-info word)))))
