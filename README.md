# sp-math — math library for spacelang

Integer math library for [spacelang](https://github.com/cstml/spacelang). Provides common math functions built on spacelang's integer arithmetic primitives.

## Layout

    math.sp      library source
    example.sp   demo program exercising every function
    deps.sp      external dependency manifest
    makefile     build / run / clean
    bin/         compiled binary (gitignored)
    spcd_lib/    fetched dependencies (gitignored)

## Prerequisites

`spci`, `spcc`, and `spcd` on `PATH`. See the spacelang repo for install instructions.

## Use

Interpreter (quick test):

    spci example.sp

Compiled:

    make run

As a library from another project:

```
"github.com/cstml/sp-math/math.sp" :require

42 math/abs .            { → 42 }
-7 math/abs .            { → 7  }
15 6 math/gcd .          { → 3  }
10 math/fib .            { → 55 }
```

## Words

### Core

| Word | Stack | Description |
|---|---|---|
| `math/neg` | n -- -n | Negation |
| `math/abs` | n -- \|n\| | Absolute value |
| `math/min` | a b -- min(a,b) | Minimum |
| `math/max` | a b -- max(a,b) | Maximum |
| `math/sign` | n -- -1\|0\|1 | Sign of n |

### Parity

| Word | Stack | Description |
|---|---|---|
| `math/even?` | n -- bool | True if n is even |
| `math/odd?` | n -- bool | True if n is odd |

### Division helpers

| Word | Stack | Description |
|---|---|---|
| `math/mod` | a b -- a%b | Modulo (sign of dividend) |
| `math/divmod` | a b -- a//b a%b | Division + remainder |

### Powers & roots

| Word | Stack | Description |
|---|---|---|
| `math/sqr` | n -- n*n | Square |
| `math/pow` | base exp -- base^exp | Exponentiation (exp >= 0) |
| `math/sqrt` | n -- floor(sqrt(n)) | Integer square root (n >= 0) |

### Combinatorial

| Word | Stack | Description |
|---|---|---|
| `math/gcd` | a b -- gcd(a,b) | Greatest common divisor (a,b >= 0) |
| `math/lcm` | a b -- lcm(a,b) | Least common multiple (a,b >= 0) |
| `math/fact` | n -- n! | Factorial (n >= 0) |
| `math/fib` | n -- fib(n) | nth Fibonacci number (n >= 0) |

### Utilities

| Word | Stack | Description |
|---|---|---|
| `math/avg` | a b -- (a+b)//2 | Integer average |
| `math/clamp` | n lo hi -- clamped | Clamp n to [lo, hi] |
| `math/between?` | n lo hi -- bool | True if lo <= n <= hi |
| `math/sum-range` | n -- 0+1+...+n | Sum of first n integers (n >= 0) |
