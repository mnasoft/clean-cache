;;;; ./clean-cache/clean-cache.lisp


(in-package :clean-cache)

(defun clean ()
  "Выполняет очистку кеша Common Lisp"
  (let ((env-win (uiop:getenv "LOCALAPPDATA"))
        (cache nil))
    (if env-win
      (setf cache
            (merge-pathnames
             "cache/common-lisp/"
             (uiop:ensure-directory-pathname (pathname env-win))))
      (setf cache
            (uiop:ensure-directory-pathname
             (truename "~/.cache/common-lisp/"))))
    (uiop/filesystem:delete-directory-tree cache :validate t)
    (map nil #'asdf:load-system 
         '("quicklisp"
           "cl-fad"
           "cl-fad"
           "uiop"
           "alexandria"
           "split-sequence"
           "cl-ppcre"))))

