(defun CL-XKeyword-List ()
  (let ((X-LIST '(

  )))
    (dotimes (i (length X-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i X-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) X-LIST)))
      (when word
        (show-word-info word)))))
