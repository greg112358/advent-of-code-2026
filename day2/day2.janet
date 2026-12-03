(defn getDistance [letters stops]
  (var curr 0)
  (var sum 0)
  (for i 0 (- (length stops) 1)
    (def chindex (string/find (string/slice stops i (+ i 1)) letters))
    (cond
      (= chindex curr) (set sum (+ sum (length letters)))
      (> chindex curr) (do (set sum (+ sum (- chindex curr))) (set curr chindex))
      (< chindex curr) (do (set sum (+ sum (- (length letters) (- curr chindex)))) (set curr chindex))))
  sum)

(defn addNChars [buf ch n]
  (loop [i :range [0 n]] (buffer/push buf ch)))

(defn sortStops [letters stops]
  (def cnts @{})
  (each letter letters (put cnts (string/from-bytes letter) 0))
  (for i 0 (- (length stops) 1)
    (def ch (string/slice stops i (+ i 1)))
    (put cnts ch (+ (get cnts ch) 1)))
  #0, length -1..1
  (def buf @"")
  (addNChars buf (get letters 0) (get cnts (string/from-bytes (get letters 0))))
  (loop [i :down [(- (length letters) 1) 0]]
    (addNChars buf (get letters i) (get cnts (string/from-bytes (get letters i)))))
  (string buf "\n") #FUCK MY LIFE THIS IS NEEDED CUZ OF THE WAY I IMPLEMENTED GETDISTANCE
  )

(defn main [& args]
  #(def stops (slurp "./day2-example.txt"))
  (def stops (slurp "./day2.txt"))
  (def letters "roygbv")
  (def sumPart1 (getDistance letters stops))
  (print sumPart1)
  (def sortedForPart2 (sortStops letters stops))
  (def sumPart2 (getDistance letters sortedForPart2))
  (print sumPart2))
