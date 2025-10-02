(defun CL-OKeyword-List ()
  (let ((O-LIST '(
    "oddp"
    "open"
    "open-stream-p"
    "optimize"
    "or"
    "otherwise"
    "output-stream-p"
  )))
    (dotimes (i (length O-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i O-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) O-LIST)))
      (when word
        (show-word-info word)))))
