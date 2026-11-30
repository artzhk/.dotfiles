;; -*- lexical-binding: t; -*-
(defun my/get-random-theme (polarity)
  (interactive)
  (let ((themes (if (eq polarity 'light)
		    my/light-themes
		  my/dark-themes)))
    (nth (random (length themes)) themes)))

(defun my/theme-polarity (theme)
  "Determine theme polarity based on theme."
  (cond
   ((eq theme 'gruber-darker) 'dark)
   ((when-let*
	((variant
	  (ignore-errors
	    (ivory-themes--variant theme)))) variant))
   ((when-let*
	((variant
	  (au-themes--theme-polarity theme)))
      variant))
   (t 'light)))

(defun my/toggle-theme ()
  "Switch between `my/theme-dark' and `my/theme-light'."
  (interactive)
  (let*
      ((theme (nth 0 custom-enabled-themes))
       (polarity (my/theme-polarity theme)))
    (load-theme (my/get-random-theme
		 (if (eq polarity 'dark) 'light 'dark)))
    (disable-theme theme)))

(defun my/shuffle-theme ()
  "Shuffle current theme polarity, once you get tired from the current shade."
  (interactive)
  (let*
      ((theme (nth 0 custom-enabled-themes))
       (polarity (my/theme-polarity theme)))
    (load-theme (my/get-random-theme polarity))
    (disable-theme theme)))

(global-set-key (kbd "C-c T") #'my/toggle-theme)
(global-set-key (kbd "C-c t") #'my/shuffle-theme)

(provide 'themes)
