(defun CL-BKeyword-List ()
  (let ((B-LIST '(
    "base-char"
    "base-string"
    "bignum"
    "bit"
    "bit-and"
    "bit-andc1"
    "bit-andc2"
    "bit-eqv"
    "bit-ior"
    "bit-nand"
    "bit-nor"
    "bit-not"
    "bit-orc1"
    "bit-orc2"
    "bit-vector"
    "bit-vector-p"
    "bit-xor"
    "block"
    "boole"
    "boole-1"
    "boole-2"
    "boole-and"
    "boole-andc1"
    "boole-andc2"
    "boole-c1"
    "boole-c2"
    "boole-clr"
    "boole-eqv"
    "boole-ior"
    "boole-nand"
    "boole-nor"
    "boole-orc1"
    "boole-orc2"
    "boole-set"
    "boole-xor"
    "boolean"
    "both-case-p"
    "boundp"
    "break"
    "broadcast-stream"
    "broadcast-stream-streams"
    "built-in-class"
    "butlast"
    "byte"
    "byte-position"
    "byte-size"
  )))
    (dotimes (i (length B-LIST))
      (format t "~2D. ~A~%" (1+ i) (nth i B-LIST)))

    (format t "~%Select a number for flashcard: ")
    (let* ((input (read))
           (word (nth (1- input) B-LIST)))
      (when word
        (show-word-info word)))))
