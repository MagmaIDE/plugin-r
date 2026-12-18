# Pure-Janet JetBrains-style language intelligence for r.

(def- r-keywords ["if" "else" "repeat" "while" "function" "for" "in" "next" "break" "TRUE" "FALSE" "NULL" "Inf" "NaN" "NA" "library" "require" "return"])
(def- r-stdlib ["c()" "list()" "data.frame()" "tibble()" "length()" "lapply()" "sapply()" "mean()" "sum()" "print()" "paste0()"])
(def- r-symbol-rules [["library(" "module"]])
(def- r-import-prefixes ["library(" "require(" "source("])

(lang-intel/define "r"
  {:keywords r-keywords
    :completions (janet-intel/context-completions "r" r-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "r" buf path text r-symbol-rules r-import-prefixes))
    :hover (janet-intel/hover-with-ast "r")
    :inspections [(janet-intel/todo-inspection "r")
                  (janet-intel/trailing-ws-inspection "r")]
    :intentions [(janet-intel/flip-eq-intention "r")
                 (janet-intel/doc-comment-intention "r" "#")]})
