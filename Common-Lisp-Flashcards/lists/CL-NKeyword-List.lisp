(defun CL-NKeyword-List ()
  (let ((N-LIST '(
    "name-char"
    "namestring"
    "nbutlast"
    "nconc"
    "next-method-p"
    "nil"
    "nintersection"
    "ninth"
    "no-applicable-method"
    "no-next-method"
    "not"
    "notany"
    "notevery"
    "notinline"
    "nreconc"
    "nset-difference"
    "nset-exclusive-or"
    "nstring-capitalize"
    "nstring-downcase"
    "nstring-upcase"
    "nsublis"
    "nsubst"
    "nsubst-if"
    "nsubst-if-not"
    "nsubstitute"
    "nsubstitute-if"
    "nsubstitute-if-not"
    "nth"
    "nth-value"
    "nthcdr"
    "null"
    "number"
    "numberp"
    "numerator"
    "nunion"
  )))
    (dotimes (i (length N-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i N-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) N-LIST)))
      (when word
        (show-word-info word)))))
