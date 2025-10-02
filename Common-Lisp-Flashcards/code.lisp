;;; Common Lisp Flashcards v1.618
;;; Main Entry Point

;; Load alphabetical keyword lists (A-Z)
(load "lists/CL-AKeyword-List.lisp")
(load "lists/CL-BKeyword-List.lisp")
(load "lists/CL-CKeyword-List.lisp")
(load "lists/CL-DKeyword-List.lisp")
(load "lists/CL-EKeyword-List.lisp")
(load "lists/CL-FKeyword-List.lisp")
(load "lists/CL-GKeyword-List.lisp")
(load "lists/CL-HKeyword-List.lisp")
(load "lists/CL-IKeyword-List.lisp")
(load "lists/CL-JKeyword-List.lisp")
(load "lists/CL-KKeyword-List.lisp")
(load "lists/CL-LKeyword-List.lisp")
(load "lists/CL-MKeyword-List.lisp")
(load "lists/CL-NKeyword-List.lisp")
(load "lists/CL-OKeyword-List.lisp")
(load "lists/CL-PKeyword-List.lisp")
(load "lists/CL-QKeyword-List.lisp")
(load "lists/CL-RKeyword-List.lisp")
(load "lists/CL-SKeyword-List.lisp")
(load "lists/CL-TKeyword-List.lisp")
(load "lists/CL-UKeyword-List.lisp")
(load "lists/CL-VKeyword-List.lisp")
(load "lists/CL-WKeyword-List.lisp")
(load "lists/CL-XKeyword-List.lisp")
(load "lists/CL-YKeyword-List.lisp")
(load "lists/CL-ZKeyword-List.lisp")

;; Load word data and logic next
(load "data/word-data.lisp")
(load "core/flashcards.lisp")
(load "core/trainer.lisp")

;; Load menu UI last (uses the above)
(load "ui/menu.lisp")

;; Start the system
(welcome-system)
