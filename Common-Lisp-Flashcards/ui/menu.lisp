(defparameter *cl-keyword-fns*
  '(
    CL-AKeyword-List
    CL-BKeyword-List
    CL-CKeyword-List
    CL-DKeyword-List
    CL-EKeyword-List
    CL-FKeyword-List
    CL-GKeyword-List
    CL-HKeyword-List
    CL-IKeyword-List
    CL-JKeyword-List
    CL-KKeyword-List
    CL-LKeyword-List
    CL-MKeyword-List
    CL-NKeyword-List
    CL-OKeyword-List
    CL-PKeyword-List
    CL-QKeyword-List
    CL-RKeyword-List
    CL-SKeyword-List
    CL-TKeyword-List
    CL-UKeyword-List
    CL-VKeyword-List
    CL-WKeyword-List
    CL-XKeyword-List
    CL-YKeyword-List
    CL-ZKeyword-List))

;;;GRABS CORRESPONDING LIST OF LETTER
(defun CL-Keywords-Picker ()
  (let ((index 1))
    (dolist (fn *cl-keyword-fns*)
      (format t "~2D. ~A~%" index (char (symbol-name fn) 3))  ; Just the letter (A–Z)
      (incf index)))

  (format t "~%Select a number for letter menu: ")
  (let* ((input (read))
         (fn (nth (1- input) *cl-keyword-fns*)))
    (if fn
        (funcall fn)
        (format t "Invalid option: ~A~%" input))))

(defun clear-screen-portable ()
  #+clisp (screen:with-window (screen:clear-window screen:*window*))
  #+(or unix win32) (uiop:run-program
                     #+unix "clear"
                     #+win32 "cls"
                     :output *standard-output*)
  #-(or clisp unix win32) (format t "~C[2J" #\Esc))



(defun welcome-system ()
  (format t "Common Lisp Code Project v3.0~%~%")
  (format t "This program was built to help~%")
  (format t "teach me Common Lisp~%")
  (format t "Common Lisp has 978 reserved words~%~%")

  (loop
    (format t "~%SELECT AN OPTION:~%")
    (format t "1. CL Reserved Keywords List~%")
    (format t "2. CL Training Session~%")
    (format t "3 Quit~%~%")
    (format t "OPTION: ")
    (force-output)

    (let ((input (read)))
      (cond
        ((eql input '1) (CL-Keywords-Picker))
        ((eql input '2) (CL-Training-Session))
        ((eql input '3) (quit))
        (t (format t "~%Unknown option: ~A~%" input))))))  ;; stays in loop


;;; FIRST FUCNTION CALL
(loop
    (clear-screen-portable)
	(welcome-system))
