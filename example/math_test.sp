{ example/tests.sp — test suite for sp-math using test.sp stdlib.           }
{ Run via:  spct example/tests.sp                                           }
{ Or:       spci example/tests.sp                                           }

"math.sp" :require

{ Pull in test.sp from the spacelang repo (sibling directory).              }
{ When run through spct the library is already loaded; this is for spci.   }
"../spacelang/stdlib/str.sp"  :require
"../spacelang/stdlib/test.sp" :require

test/reset

{ ----- basic: neg, abs, min, max, sign ----- }

"neg, abs, sign" test/heading

5 math/neg -5 "neg 5"        test/eq
0 math/neg  0 "neg 0"        test/eq
-3 math/abs  3 "abs -3"       test/eq
0 math/abs   0 "abs 0"        test/eq
-1 math/sign -1 "sign neg"    test/eq
0 math/sign   0 "sign zero"   test/eq
99 math/sign  1 "sign pos"    test/eq

"min / max" test/heading

3 7 math/min   3 "min 3 7"   test/eq
-2 5 math/min -2 "min -2 5"  test/eq
3 7 math/max   7 "max 3 7"   test/eq
-2 5 math/max  5 "max -2 5"  test/eq

{ ----- parity ----- }

"even? / odd?" test/heading

8 math/even?  true "8 even"  test/assert
7 math/even? "7 not even" test/false?
7 math/odd?   true "7 odd"   test/assert
8 math/odd?  "8 not odd" test/false?

{ ----- modulo / divmod ----- }

"mod / divmod" test/heading

17 5 math/mod 2 "17 mod 5"   test/eq
20 4 math/mod 0 "20 mod 4"   test/eq
17 5 math/divmod 3 "17//5"   test/num-eq

{ ----- square / power / sqrt ----- }

"sqr / pow / sqrt" test/heading

7 math/sqr  49 "7^2"         test/eq
0 math/sqr   0 "0^2"         test/eq
2 10 math/pow 1024 "2^10"    test/eq
3 4 math/pow   81 "3^4"      test/eq
5 0 math/pow    1 "5^0"      test/eq

49 math/sqrt  7 "sqrt 49"    test/eq
50 math/sqrt  7 "sqrt 50"    test/eq     { floor }
0 math/sqrt   0 "sqrt 0"     test/eq
1 math/sqrt   1 "sqrt 1"     test/eq
100 math/sqrt 10 "sqrt 100"  test/eq

{ ----- gcd / lcm ----- }

"gcd / lcm" test/heading

48 18 math/gcd  6 "gcd 48 18"  test/eq
17 13 math/gcd  1 "gcd 17 13"  test/eq
0 7 math/gcd    7 "gcd 0 7"    test/eq
12 18 math/lcm 36 "lcm 12 18"  test/eq
7 11 math/lcm  77 "lcm 7 11"   test/eq

{ ----- factorial / fibonacci ----- }

"fact / fib" test/heading

0 math/fact  1 "0!"           test/eq
1 math/fact  1 "1!"           test/eq
5 math/fact  120 "5!"         test/eq

0 math/fib   0 "fib 0"        test/eq
1 math/fib   1 "fib 1"        test/eq
10 math/fib  55 "fib 10"      test/eq
20 math/fib  6765 "fib 20"    test/eq

{ ----- avg / clamp / between? / sum-range ----- }

"avg / clamp" test/heading

10 20 math/avg 15 "avg 10 20"  test/eq
11 20 math/avg 15 "avg 11 20"  test/eq   { truncation }

5 0 10 math/clamp   5 "clamp 5 [0,10]"   test/eq
-5 0 10 math/clamp  0 "clamp -5 [0,10]" test/eq
15 0 10 math/clamp 10 "clamp 15 [0,10]" test/eq

"between? / sum-range" test/heading

5 0 10 math/between?  true  "5 in [0,10]" test/assert
-5 0 10 math/between? "-5 in [0,10]" test/false?
15 0 10 math/between? "15 in [0,10]" test/false?
0 0 10 math/between?  true  "0 in [0,10]" test/assert
10 0 10 math/between? true  "10 in [0,10]" test/assert

5 math/sum-range 15 "sum 0..5"   test/eq
0 math/sum-range  0 "sum 0..0"   test/eq
10 math/sum-range 55 "sum 0..10" test/eq

test/summary
:bye
