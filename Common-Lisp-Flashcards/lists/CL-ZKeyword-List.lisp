(defun CL-ZKeyword-List ()
  (let ((Z-LIST '(
    "zerop"
  )))
    (dotimes (i (length Z-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i Z-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) Z-LIST)))
      (when word
        (show-word-info word)))))
