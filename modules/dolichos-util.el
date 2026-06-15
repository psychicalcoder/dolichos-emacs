;;; -*- lexical-binding: t -*-

(defun regex-count-occurance (regexp)
  (interactive "s")
  (save-excursion
    (let ((case-fold-search t)
	  (count 0))
      (while (condition-case err
		 (re-search-forward regexp)
	       (:success t)
	       ((debug error)
		nil))
	(cl-incf count)
	)
      (message "%d" count)
      )))

(leaf anzu
  :require t
  :config
  (global-anzu-mode +1)
  :bind (([remap query-replace] . anzu-query-replace)
	 ([remap query-replace-regexp] . anzu-query-replace-regexp)
	 (isearch-mode-map
	  :package isearch
	  ("C-%" . anzu-isearch-query-replace)
	  ("C-M-%" . anzu-isearch-query-replace-regexp)
	  )))

(provide 'dolichos-util)
