(defn occs [x]
  (get x 1))

(defn getNum [sorted x]
  (scan-number (get (get sorted x) 0)))

(defn main [& args]
  #(def file (slurp "./day1-example.txt"))
  (def file (slurp "./day1.txt"))
  (def lines (filter |(not (= $ "")) (string/split "\n" file)))
  (def cnts @{})
  (each line lines (def key line)
    (def val (get cnts key))
    (if val
      (put cnts key (+ 1 val))
      (put cnts key 0)))
  (def sorted (reverse (sort-by occs (pairs cnts))))
  (def reverseSorted (reverse sorted))
  (pp sorted)
  (print "part 1: " (* (getNum sorted 0) (getNum sorted 1) (getNum sorted 2)))
  (print "part 2: " (* (getNum reverseSorted 0) (getNum reverseSorted 1) (getNum reverseSorted 2))))
