(defun cl-word-info (word-name)
  (assoc word-name *cl-word-data* :test #'string-equal))

(defun show-word-info (word-name)
  (let ((entry (cl-word-info word-name)))
    (if entry
        (format t "~%WORD: ~A~%CATEGORY: ~A~%DEFINITION: ~A~%EXAMPLE: ~A~%"
                word-name
                (getf (cdr entry) :category)
                (getf (cdr entry) :definition)
                (getf (cdr entry) :example))
        (format t "~%No info found for ~A yet.~%" word-name))))
