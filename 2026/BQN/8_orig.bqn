#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
a‿b‿c ← {𝕩↓˜2+⊑𝕩⊐':'}¨ •FLines 2026‿8 Input •args
b‿c Num¨↩
b-↩1
•Show c↑b↓ 1⊑{a‿b: ⟨a+1, b∾⌽a↑(a-1)↓b⟩}⍟100 1‿a
b+↩100000000000000
# •Show 1⊑{a‿b: ⟨a+1, b∾⌽a↑(a-1)↓b⟩}⍟10 1‿a

Get ← {𝕊:
  𝕩<≠a? 𝕩⊑a;
  k ← {⌊1+2÷˜¯1+√1+8×𝕩} 𝕩-↩≠a
  T ← {2÷˜𝕩×𝕩-1}
  o ← 𝕩-T k
  Get ¯1+k+(k-1)-o
}
•Show Get¨ b+↕c
# •Show Get¨ ↕100


# ⍉>⎊(≍˘) ⟨/˜↕10, {⌊1+2÷˜¯1+√1+8×𝕩}¨ ↕45⟩
# x^2-x-2y = 0
# (b±√(b^2-4ac))÷(2a)
# (¯1±√(1+8y))÷2