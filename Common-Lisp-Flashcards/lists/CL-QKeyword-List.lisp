(defun CL-QKeyword-List ()
  (let ((Q-LIST '(
    "quote"
  )))
    (dotimes (i (length Q-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i Q-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) Q-LIST)))
      (when word
        (show-word-info word)))))
