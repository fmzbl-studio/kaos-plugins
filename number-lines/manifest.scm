(plugin "number-lines"
  (api 1)
  (capability record-write)
  (hook run (line)
    (let ((index (kaos/append line)))
      (string-append (number->string (+ index 1)) " " line))))
