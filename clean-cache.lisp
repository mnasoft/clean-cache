;;;; ./clean-cache/clean-cache.lisp


(in-package :clean-cache)

(defun clean ()
  (uiop/filesystem:delete-directory-tree 
   (merge-pathnames
    "cache/common-lisp/"
    (uiop:ensure-directory-pathname (pathname (uiop:getenv "LOCALAPPDATA"))))
   :validate t)
  (map nil #'asdf:load-system 
       '("quicklisp"
         "cl-fad"
         "cl-fad"
         "uiop"
         "alexandria"
         "split-sequence"
         "cl-ppcre")))
