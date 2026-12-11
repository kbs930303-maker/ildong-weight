(vl-load-com)
(defun c:AUTOPRINTER (/ doc lay result)
  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)))
  (vlax-for lay (vla-get-Layouts doc)
    (setq result
      (vl-catch-all-apply
        '(lambda ()
           (vla-RefreshPlotDeviceInfo lay)
           (if (/= (strcase (vla-get-ConfigName lay)) "IR-ADV C3520")
             (progn
               (vla-put-ConfigName lay "iR-ADV C3520")
               (vla-RefreshPlotDeviceInfo lay))))
        nil))
    (if (vl-catch-all-error-p result)
      (princ (strcat "\nAutoPrinter: " (vl-catch-all-error-message result)))))
  (princ))
(c:AUTOPRINTER)
(princ)
