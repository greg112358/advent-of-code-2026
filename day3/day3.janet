(defn isPound [grid i j]
  (def is (cond
            (>= i (length grid)) false
            (>= j (length (get grid i))) false
            (= (get (get grid i) j) "#") true))
  is)

(defn main [&args]
  #(def fileStr (slurp "./day3-example.txt"))
  #(def fileStr (slurp "./day3-example2.txt"))
  (def fileStr (slurp "./day3.txt"))
  (def lines (filter |(not (= $ "")) (string/split "\n" fileStr)))
  (def grid @[])
  (each line lines
    (do
      (print line)
      (def row @[])
      (each ch line (array/push row (string/from-bytes ch)))
      (array/push grid row)))
  (var squares 0)
  (loop [i :range [0 (- (length grid) 1)]
         j :range [0 (- (length (get grid 0)) 1)]]
    (if (= (get (get grid i) j) "#")
      (loop [x :range [(+ j 1) (length (get grid 0))]]
        (do
          (def gap (- x j))
          (if (and (isPound grid i x) (isPound grid (+ i gap) j) (isPound grid (+ i gap) x)) (set squares (+ squares 1)))))))
  (print squares)

  (var rotatedSquares 0)
  (loop [i :range [0 (- (length grid) 1)]
         j :range [0 (- (length (get grid 0)) 1)]]
    (if (= (get (get grid i) j) "#")
      (loop [i2 :range [0 (length grid)]
             j2 :range [0 (length (get grid 0))]
             :when (and (< i i2) (< j j2))]
        (do
          (def ygap (- i2 i))
          (def xgap (- j2 j))
          (def p2 [(+ i ygap) (+ j xgap)])
          (def p3 [(+ (get p2 0) xgap) (- (get p2 1) ygap)])
          (def p4 [(- (get p3 0) ygap) (- (get p3 1) xgap)])
          (if (and (isPound grid (get p2 0) (get p2 1)) (isPound grid (get p3 0) (get p3 1)) (isPound grid (get p4 0) (get p4 1))) (set rotatedSquares (+ rotatedSquares 1)))))))
  (print rotatedSquares)
  (print "PART 1 IS: " squares)
  (print "PART 2 IS: " (+ squares rotatedSquares)))
