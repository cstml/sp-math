{ sp-math — math library for spacelang.                                 }
{                                                                            }
{ Built on spacelang's integer arithmetic primitives (+ - * / < > <= >= =).  }
{ Most functions work for any integers; a few (gcd, lcm, fact, fib, sqrt)    }
{ assume non-negative input.                                                 }
{                                                                            }
{ Words:                                                                     }
{   math/abs       n -- |n|                                                  }
{   math/neg       n -- -n                                                   }
{   math/min       a b -- min(a,b)                                           }
{   math/max       a b -- max(a,b)                                           }
{   math/mod       a b -- a%b        (a mod b, sign of dividend)            }
{   math/divmod    a b -- a//b a%b                                            }
{   math/even?     n -- bool                                                  }
{   math/odd?      n -- bool                                                  }
{   math/sqr       n -- n*n                                                   }
{   math/pow       base exp -- base^exp    (exp >= 0)                        }
{   math/sqrt      n -- floor(sqrt(n))     (n >= 0)                          }
{   math/gcd       a b -- gcd(a,b)        (a,b >= 0)                         }
{   math/lcm       a b -- lcm(a,b)        (a,b >= 0)                         }
{   math/fact      n -- n!                (n >= 0)                           }
{   math/fib       n -- fib(n)            (n >= 0)                           }
{   math/sign      n -- -1|0|1                                                }
{   math/avg       a b -- (a+b)//2                                            }
{   math/clamp     n lo hi -- clamped                                         }
{   math/between?  n lo hi -- bool                                            }
{   math/sum-range n -- 0+1+...+n         (n >= 0)                           }
{                                                                            }
{ Implementation note: helpers use global scratch bindings prefixed          }
{ with math/_ and are NOT reentrant. Don't nest calls to the same function.  }


{ ===================================================================
  Basic: neg, abs, min, max, sign
  =================================================================== }

[ 0 swap - ] [math/neg] @

[ dup 0 < [ ] [ math/neg ] rot if ] [math/abs] @

[ { a b -- min }
  [math/_mn-b] @
  [math/_mn-a] @
  [ math/_mn-b ] [ math/_mn-a ]
  math/_mn-a math/_mn-b <
  if
] [math/min] @

[ { a b -- max }
  [math/_mx-b] @
  [math/_mx-a] @
  [ math/_mx-b ] [ math/_mx-a ]
  math/_mx-a math/_mx-b >
  if
] [math/max] @

[ { n -- -1|0|1 }
  dup 0 <
  [ { else: n >= 0 } 0 > [ 0 ] [ 1 ] rot if ]
  [ { then: n < 0 } drop -1 ]
  rot if
] [math/sign] @


{ ===================================================================
  Parity
  =================================================================== }

[ 2 math/mod 0 = ] [math/even?] @

[ 2 math/mod 0 = [ true ] [ false ] rot if ] [math/odd?] @


{ ===================================================================
  Modulo and divmod
  =================================================================== }

{ math/mod: a b -- a%b. Computes a - b*(a/b) using integer division.
  For positive b this gives the standard non-negative remainder. }
[ { a b -- a%b }
  [math/_mod-b] @
  [math/_mod-a] @
  math/_mod-a math/_mod-b /
  math/_mod-b *
  math/_mod-a swap -
] [math/mod] @

{ math/divmod: a b -- a%b a//b. Quotient on top so first . prints it. }
[ { a b -- a%b a//b }
  [math/_dm-b] @
  [math/_dm-a] @
  math/_dm-a math/_dm-b math/mod
  math/_dm-a math/_dm-b /
] [math/divmod] @


{ ===================================================================
  Square, power
  =================================================================== }

[ dup * ] [math/sqr] @

{ math/pow: base exp -- base^exp. Loop: multiply accumulator by base,
  decrement exp until 0. }
[
  [ { else: exp > 0 }
    math/_pw-acc math/_pw-base * [math/_pw-acc] @
    math/_pw-exp 1 - [math/_pw-exp] @
    math/_pw-loop
  ]
  [ { then: exp == 0, done } ]
  math/_pw-exp 0 <=
  if
] [math/_pw-loop] @

[ { base exp -- base^exp }
  [math/_pw-exp] @
  [math/_pw-base] @
  1 [math/_pw-acc] @
  math/_pw-loop
  math/_pw-acc
] [math/pow] @


{ ===================================================================
  Integer square root (floor). Uses Newton iteration: next = (x + n/x)/2
  =================================================================== }

[
  [ { else: still converging }
    math/_sqrt-x math/_sqrt-n math/_sqrt-x / + 2 /
    [math/_sqrt-x] @
    math/_sqrt-loop
  ]
  [ { then: converged } ]
  math/_sqrt-x dup * math/_sqrt-n <=
  if
] [math/_sqrt-loop] @

[ { n -- floor(sqrt(n)) }
  [math/_sqrt-n] @
  [ { else: n >= 2, run Newton }
    math/_sqrt-n 2 / [math/_sqrt-x] @
    math/_sqrt-loop
    math/_sqrt-x
  ]
  [ { then: n < 2, just return n }
    math/_sqrt-n
  ]
  math/_sqrt-n 2 <
  if
] [math/sqrt] @


{ ===================================================================
  GCD (Euclidean algorithm) and LCM
  =================================================================== }

[
  [ { else: b != 0 }
    math/_gcd-b
    math/_gcd-a math/_gcd-b math/mod  [math/_gcd-b] @
                                      [math/_gcd-a] @
    math/_gcd-loop
  ]
  [ { then: b == 0, gcd is a } ]
  math/_gcd-b 0 =
  if
] [math/_gcd-loop] @

[ { a b -- gcd }
  [math/_gcd-b] @
  [math/_gcd-a] @
  math/_gcd-loop
  math/_gcd-a
] [math/gcd] @

{ math/lcm: lcm(a,b) = a * b / gcd(a,b) }
[ { a b -- lcm }
  [math/_lc-b] @
  [math/_lc-a] @
  math/_lc-a math/_lc-b math/gcd
  math/_lc-a math/_lc-b * swap /
] [math/lcm] @


{ ===================================================================
  Factorial
  =================================================================== }

[
  [ { else: n > 1 }
    math/_f-acc math/_f-n * [math/_f-acc] @
    math/_f-n 1 - [math/_f-n] @
    math/_f-loop
  ]
  [ { then: n <= 1, done } ]
  math/_f-n 1 <=
  if
] [math/_f-loop] @

[ { n -- n! }
  [math/_f-n] @
  1 [math/_f-acc] @
  math/_f-loop
  math/_f-acc
] [math/fact] @


{ ===================================================================
  Fibonacci (iterative). fib(0)=0, fib(1)=1, fib(n)=fib(n-1)+fib(n-2)
  =================================================================== }

[
  [ { else: n > 0 }
    math/_fib-b math/_fib-a math/_fib-b + [math/_fib-c] @
    math/_fib-b [math/_fib-a] @
    math/_fib-c [math/_fib-b] @
    math/_fib-n 1 - [math/_fib-n] @
    math/_fib-loop
  ]
  [ { then: n == 0, answer is in a } ]
  math/_fib-n 0 <=
  if
] [math/_fib-loop] @

[ { n -- fib(n) }
  [math/_fib-n] @
  0 [math/_fib-a] @
  1 [math/_fib-b] @
  math/_fib-loop
  math/_fib-a
] [math/fib] @


{ ===================================================================
  Average, clamp, between?, sum-range
  =================================================================== }

[ + 2 / ] [math/avg] @

{ math/clamp: n lo hi -- clamped. If n < lo → lo, if n > hi → hi, else n. }
[ { n lo hi -- clamped }
  [math/_cl-hi] @
  [math/_cl-lo] @
  [math/_cl-n] @
  [ [ math/_cl-n ] [ math/_cl-lo ] math/_cl-n math/_cl-lo < if ]
  [ math/_cl-hi ]
  math/_cl-n math/_cl-hi >
  if
] [math/clamp] @

{ math/between?: n lo hi -- bool. True if lo <= n <= hi. }
[ { n lo hi -- bool }
  [math/_bw-hi] @
  [math/_bw-lo] @
  [math/_bw-n] @
  math/_bw-n math/_bw-lo >=
  math/_bw-n math/_bw-hi <=
  swap [ drop false ] [ ] rot if
] [math/between?] @

{ math/sum-range: 0 + 1 + ... + n = n*(n+1)/2 }
[ dup 1 + * 2 / ] [math/sum-range] @
