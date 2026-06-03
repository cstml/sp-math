{ example.sp — exercise every word in the sp-math library }

"./math.sp" :require

{ ----- core ----- }

"--- math/neg ---" .
5 math/neg .          { → -5 }

"--- math/abs ---" .
42 math/abs .         { → 42 }
-13 math/abs .        { → 13 }
0 math/abs .          { → 0  }

"--- math/min ---" .
3 7 math/min .        { → 3  }
-2 5 math/min .       { → -2 }

"--- math/max ---" .
3 7 math/max .        { → 7  }
-2 5 math/max .       { → 5  }

"--- math/sign ---" .
-42 math/sign .       { → -1 }
0 math/sign .         { → 0  }
99 math/sign .        { → 1  }

{ ----- parity ----- }

"--- math/even? / math/odd? ---" .
8 math/even? .        { → t }
7 math/even? .        { → 0 }
8 math/odd? .         { → 0 }
7 math/odd? .         { → t }

{ ----- division helpers ----- }

"--- math/mod ---" .
17 5 math/mod .       { → 2  }
20 4 math/mod .       { → 0  }

"--- math/divmod ---" .
17 5 math/divmod . .  { → 3 2 }

{ ----- powers & roots ----- }

"--- math/sqr ---" .
7 math/sqr .          { → 49 }
0 math/sqr .          { → 0  }

"--- math/pow ---" .
2 10 math/pow .       { → 1024 }
3 4 math/pow .        { → 81   }
5 0 math/pow .        { → 1    }

"--- math/sqrt ---" .
49 math/sqrt .        { → 7  }
50 math/sqrt .        { → 7  (floor) }
0 math/sqrt .         { → 0  }
1 math/sqrt .         { → 1  }

{ ----- gcd / lcm ----- }

"--- math/gcd ---" .
48 18 math/gcd .      { → 6  }
17 13 math/gcd .      { → 1  }
0 7 math/gcd .        { → 7  }

"--- math/lcm ---" .
12 18 math/lcm .      { → 36 }
7 11 math/lcm .       { → 77 }

{ ----- factorial / fibonacci ----- }

"--- math/fact ---" .
5 math/fact .         { → 120 }
0 math/fact .         { → 1   }
1 math/fact .         { → 1   }

"--- math/fib ---" .
0 math/fib .          { → 0  }
1 math/fib .          { → 1  }
10 math/fib .         { → 55 }
20 math/fib .         { → 6765 }

{ ----- utilities ----- }

"--- math/avg ---" .
10 20 math/avg .      { → 15 }
11 20 math/avg .      { → 15 (truncated) }

"--- math/clamp ---" .
5  0 10 math/clamp .  { → 5  }
-5 0 10 math/clamp .  { → 0  }
15 0 10 math/clamp .  { → 10 }

"--- math/between? ---" .
5  0 10 math/between? .   { → t }
-5 0 10 math/between? .   { → 0 }
15 0 10 math/between? .   { → 0 }
0  0 10 math/between? .   { → t }
10 0 10 math/between? .   { → t }

"--- math/sum-range ---" .
5 math/sum-range .    { → 15 (0+1+2+3+4+5) }
0 math/sum-range .    { → 0  }
10 math/sum-range .   { → 55 }

:bye
