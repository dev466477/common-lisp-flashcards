(defun CL-Training-Session (&optional (words *cl-word-data*))
  "Starts a CLI training session on selected Common Lisp words."
  (let ((correct 0)
        (incorrect 0)
        (missed '()))
    (format t "~%Starting Common Lisp Training Session...~%")
    (format t "~%Total Words: ~D~%" (length words))

    (dolist (entry (shuffle-list words))
      (let ((word (getf entry :word)))
        (format t "~%What does ~A mean?~%" word)
        (format t "~%Press ENTER when ready to see the answer.")
        (read-line) ;; wait for user

        ;; Show definition + example
        (format t "~%CATEGORY: ~A~%" (getf entry :category))
        (format t "DEFINITION: ~A~%" (getf entry :definition))
        (format t "EXAMPLE: ~A~%" (getf entry :example))

        ;; Ask user to self-assess
        (format t "~%Did you get it right? (y/n): ")
        (let ((response (read-line)))
          (if (string-equal response "y")
              (incf correct)
              (progn
                (incf incorrect)
                (push entry missed))))))

    ;; Session summary
    (format t "~%~%Session Complete!~%")
    (format t "Correct: ~D~%" correct)
    (format t "Incorrect: ~D~%" incorrect)
    (format t "Accuracy: ~,2F%%~%"
            (* 100 (/ (max 1 correct) (+ correct incorrect))))

    ;; Offer retry for missed
    (when missed
      (format t "~%Retry missed terms? (y/n): ")
      (let ((retry (read-line)))
        (when (string-equal retry "y")
          (cl-trainer-session (reverse missed))))) ;; reverse for order
    ))

(defun shuffle-list (list)
  "Returns a shuffled copy of LIST."
  (let ((vec (coerce list 'vector)))
    (loop for i from (1- (length vec)) downto 1
          do (rotatef (aref vec i) (aref vec (random (1+ i)))))
    (coerce vec 'list)))

