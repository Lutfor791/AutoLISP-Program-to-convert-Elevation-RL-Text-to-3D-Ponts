(defun c:TextTo3DPoints ( / mode ss i e obj textStr zValue insPt newPt cnt)
  (vl-load-com)
  
  ;; Prompt user to choose between manual selection or entire layout/tab
  (initget "Select All")
  (setq mode (getkword "\nConvert [Select objects/All in current tab] <Select>: "))
  (if (not mode) (setq mode "Select"))

  (cond
    ((= mode "Select")
      (princ "\nSelect TEXT and/or MTEXT objects: ")
      (setq ss (ssget '((0 . "TEXT,MTEXT"))))
    )
    ((= mode "All")
      (setq ss (ssget "_X" (list '(0 . "TEXT,MTEXT") (cons 410 (getvar "CTAB")))))
    )
  )
  
  (if ss
    (progn
      (setq i (sslength ss)
            cnt 0)
      (repeat i
        (setq e (ssname ss (setq i (1- i))))
        (setq obj (vlax-ename->vla-object e))
        
        ;; Both AcDbText and AcDbMText support TextString and InsertionPoint
        (setq textStr (vlax-get-property obj 'TextString))
        (setq insPt   (vlax-safearray->list (vlax-variant-value (vlax-get-property obj 'InsertionPoint))))
        
        ;; Convert string text value to real number for Z
        (setq zValue (distof (vl-string-trim " " textStr)))
        
        (if zValue
          (progn
            ;; Combine XY of text insertion point with Z from string value
            (setq newPt (list (car insPt) (cadr insPt) zValue))
            
            ;; Create 3D POINT entity
            (if (entmake
                  (list
                    '(0 . "POINT")
                    (cons 10 newPt)
                  )
                )
              (setq cnt (1+ cnt))
            )
          )
        )
      )
      (princ (strcat "\n" (itoa cnt) " 3D Points created successfully."))
    )
    (princ "\nNo valid TEXT or MTEXT objects selected/found.")
  )
  (princ)
)