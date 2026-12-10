; H1: test whether at least one pig can remain for the proposed treadmill.
; Explicit assumptions:
;   12 <= N <= 20 numbered pigs;
;   pigs 1..11 are no longer available;
;   K pigs from the remaining herd supply 33 trotters;
;   each pig supplies at most four trotters;
;   at least one pig remains after the supper.
(set-logic QF_LIA)
(declare-const N Int)
(declare-const K Int)
(assert (<= 12 N))
(assert (<= N 20))
(assert (<= 0 K))
(assert (<= K (- N 11)))
(assert (<= 33 (* 4 K)))
(assert (>= (- (- N 11) K) 1))
(check-sat)
