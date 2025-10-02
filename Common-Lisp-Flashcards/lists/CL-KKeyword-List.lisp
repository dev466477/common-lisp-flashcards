(defun CL-KKeyword-List ()
  (let ((K-LIST '(
    "keyword"
    "keywordp"
  )))
    (dotimes (i (length K-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i K-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) K-LIST)))
      (when word
        (show-word-info word)))))
