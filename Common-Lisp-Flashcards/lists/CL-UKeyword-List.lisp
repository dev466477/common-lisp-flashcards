(defun CL-UKeyword-List ()
  (let ((U-LIST '(
    "unbound-slot"
    "unbound-slot-instance"
    "unbound-variable"
    "undefined-function"
    "unexport"
    "unintern"
    "union"
    "unless"
    "unread-char"
    "unsigned-byte"
    "untrace"
    "unuse-package"
    "unwind-protect"
    "update-instance-for-different-class"
    "update-instance-for-redefined-class"
    "upgraded-array-element-type"
    "upgraded-complex-part-type"
    "upper-case-p"
    "use-package"
    "use-value"
    "user-homedir-pathname"
  )))
    (dotimes (i (length U-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i U-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) U-LIST)))
      (when word
        (show-word-info word)))))
