(defun CL-YKeyword-List ()
  (let ((Y-LIST '(
    "y-or-n-p"
    "yes-or-no-p"
  )))
    (dotimes (i (length Y-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i Y-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) Y-LIST)))
      (when word
        (show-word-info word)))))
