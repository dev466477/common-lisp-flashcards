(defun CL-JKeyword-List ()
  (let ((J-LIST '(

  )))
    (dotimes (i (length J-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i J-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) J-LIST)))
      (when word
        (show-word-info word)))))
