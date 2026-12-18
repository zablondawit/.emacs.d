;;; my-languages.el -*- lexical-binding: t; -*-

;; Amharic IME improvement
;; Map the full አ (Aleph) family to modern Amharic phonetic keys
;; (with-eval-after-load 'ethiopic
;;   (let ((quail-current-package (assoc "ethiopic" quail-package-alist)))
;;     (quail-defrule "a" ?አ)
;;     (quail-defrule "u" ?ኡ)
;;     (quail-defrule "i" ?ኢ)
;;     (quail-defrule "aa" ?ኣ)
;;     (quail-defrule "ie" ?ኤ)
;;     (quail-defrule "E" ?ኤ)
;;     (quail-defrule "e" ?እ)
;;     (quail-defrule "o" ?ኦ)))

;; GeezIME input compatible Amharic
(require 'quail)

(quail-define-package
 "geez-ime" "Ethiopic" "ግዕዝ" t
 "GeezIME Amharic phonetic input method."
 nil t nil nil nil nil nil nil nil nil t)

(let ((families
       '(("h"  . ("ሀ" "ሁ" "ሂ" "ሃ" "ሄ" "ህ" "ሆ"))
         ("l"  . ("ለ" "ሉ" "ሊ" "ላ" "ሌ" "ል" "ሎ"))
         ("H"  . ("ሐ" "ሑ" "ሒ" "ሓ" "ሔ" "ሕ" "ሖ"))
         ("m"  . ("መ" "ሙ" "ሚ" "ማ" "ሜ" "ም" "ሞ"))
         ("s2" . ("ሠ" "ሡ" "ሢ" "ሣ" "ሤ" "ሥ" "ሦ"))
         ("r"  . ("ረ" "ሩ" "ሪ" "ራ" "ሬ" "ር" "ሮ"))
         ("s"  . ("ሰ" "ሱ" "ሲ" "ሳ" "ሴ" "ስ" "ሶ"))
         ("S"  . ("ሸ" "ሹ" "ሺ" "ሻ" "ሼ" "ሽ" "ሾ"))
         ("q"  . ("ቀ" "ቁ" "ቂ" "ቃ" "ቄ" "ቅ" "ቆ"))
         ("Q"  . ("ቐ" "ቑ" "ቒ" "ቓ" "ቔ" "ቕ" "ቖ"))
         ("b"  . ("በ" "ቡ" "ቢ" "ባ" "ቤ" "ብ" "ቦ"))
         ("v"  . ("ቨ" "ቩ" "ቪ" "ቫ" "ቬ" "ቭ" "ቮ"))
         ("t"  . ("ተ" "ቱ" "ቲ" "ታ" "ቴ" "ት" "ቶ"))
         ("c"  . ("ቸ" "ቹ" "ቺ" "ቻ" "ቼ" "ች" "ቾ"))
         ("h2" . ("ኀ" "ኁ" "ኂ" "ኃ" "ኄ" "ኅ" "ኆ"))
         ("n"  . ("ነ" "ኑ" "ኒ" "ና" "ኔ" "ን" "ኖ"))
         ("N"  . ("ኘ" "ኙ" "ኚ" "ኛ" "ኜ" "ኝ" "ኞ"))
         ("k"  . ("ከ" "ኩ" "ኪ" "ካ" "ኬ" "ክ" "ኮ"))
         ("K"  . ("ኸ" "ኹ" "ኺ" "ኻ" "ኼ" "ኽ" "ኾ"))
         ("w"  . ("ወ" "ዉ" "ዊ" "ዋ" "ዌ" "ው" "ዎ"))
         ("O"  . ("ዐ" "ዑ" "ዒ" "ዓ" "ዔ" "ዕ" "ዖ"))
         ("z"  . ("ዘ" "ዙ" "ዚ" "ዛ" "ዜ" "ዝ" "ዞ"))
         ("Z"  . ("ዠ" "ዡ" "ዢ" "ዣ" "ዤ" "ዥ" "ዦ"))
         ("y"  . ("የ" "ዩ" "ዪ" "ያ" "ዬ" "ይ" "ዮ"))
         ("d"  . ("ደ" "ዱ" "ዲ" "ዳ" "ዴ" "ድ" "ዶ"))
         ("j"  . ("ጀ" "ጁ" "ጂ" "ጃ" "ጄ" "ጅ" "ጆ"))
         ("g"  . ("ገ" "ጉ" "ጊ" "ጋ" "ጌ" "ግ" "ጎ"))
         ("T"  . ("ጠ" "ጡ" "ጢ" "ጣ" "ጤ" "ጥ" "ጦ"))
         ("C"  . ("ጨ" "ጩ" "ጪ" "ጫ" "ጬ" "ጭ" "ጮ"))
         ("P"  . ("ጰ" "ጱ" "ጲ" "ጳ" "ጴ" "ጵ" "ጶ"))
         ("x"  . ("ጸ" "ጹ" "ጺ" "ጻ" "ጼ" "ጽ" "ጾ"))
         ("x2" . ("ፀ" "ፁ" "ፂ" "ፃ" "ፄ" "ፅ" "ፆ"))
         ("f"  . ("ፈ" "ፉ" "ፊ" "ፋ" "ፌ" "ፍ" "ፎ"))
         ("p"  . ("ፐ" "ፑ" "ፒ" "ፓ" "ፔ" "ፕ" "ፖ"))))
      (labiovelars
       '(("q"  . ("ቈ" "ቊ" "ቋ" "ቌ" "ቍ"))
         ("Q"  . ("ቘ" "ቚ" "ቛ" "ቜ" "ቝ"))
         ("h2" . ("ኈ" "ኊ" "ኋ" "ኌ" "ኍ"))
         ("k"  . ("ኰ" "ኲ" "ኳ" "ኴ" "ኵ"))
         ("K"  . ("ዀ" "ዂ" "ዃ" "ዄ" "ዅ"))
         ("g"  . ("ጐ" "ጒ" "ጓ" "ጔ" "ጕ"))))
      (wa-forms
       '(("l"  . "ሏ") ("H"  . "ሗ") ("m"  . "ሟ") ("s2" . "ሧ")
         ("r"  . "ሯ") ("s"  . "ሷ") ("S"  . "ሿ") ("b"  . "ቧ")
         ("v"  . "ቯ") ("t"  . "ቷ") ("c"  . "ቿ") ("n"  . "ኗ")
         ("N"  . "ኟ") ("z"  . "ዟ") ("Z"  . "ዧ") ("d"  . "ዷ")
         ("j"  . "ጇ") ("T"  . "ጧ") ("C"  . "ጯ") ("P"  . "ጷ")
         ("x"  . "ጿ") ("f"  . "ፏ"))))

  ;; 1. Standard 7-order consonant rules (e, u, i, a, ie, [bare], o)
  (dolist (entry families)
    (let ((c (car entry))
          (f (cdr entry)))
      (quail-defrule (concat c "e")  (nth 0 f))
      (quail-defrule (concat c "u")  (nth 1 f))
      (quail-defrule (concat c "i")  (nth 2 f))
      (quail-defrule (concat c "a")  (nth 3 f))
      (quail-defrule (concat c "ie") (nth 4 f))
      (quail-defrule c               (nth 5 f))
      (quail-defrule (concat c "o")  (nth 6 f))))

  ;; 2. Full 5-order labiovelars (ue, ui, ua, uie, W)
  (dolist (entry labiovelars)
    (let ((c (car entry))
          (f (cdr entry)))
      (quail-defrule (concat c "ue")  (nth 0 f))
      (quail-defrule (concat c "ui")  (nth 1 f))
      (quail-defrule (concat c "ua")  (nth 2 f))
      (quail-defrule (concat c "uie") (nth 3 f))
      (quail-defrule (concat c "W")   (nth 4 f))))

  ;; 3. Standard -ua / -Wa labiovelars (e.g. lua -> ሏ, mua -> ሟ)
  (dolist (entry wa-forms)
    (quail-defrule (concat (car entry) "ua") (cdr entry))
    (quail-defrule (concat (car entry) "Wa") (cdr entry)))

  ;; 4. አ (Aleph) standalone vowel family
  (quail-defrule "a"  "አ")
  (quail-defrule "u"  "ኡ")
  (quail-defrule "i"  "ኢ")
  (quail-defrule "aa" "ኣ")
  (quail-defrule "ie" "ኤ")
  (quail-defrule "e"  "እ")
  (quail-defrule "o"  "ኦ")

  ;; 5. GeezIME punctuation & syllable separator
  (quail-defrule "'"  "")   ; Syllable separator (e.g. mel'ak -> መልአክ)
  (quail-defrule ":"  "፡")
  (quail-defrule "::" "።")
  (quail-defrule ","  "،")
  (quail-defrule ";"  "፤")
  (quail-defrule "-:" "፦"))

(provide 'my-languages)
