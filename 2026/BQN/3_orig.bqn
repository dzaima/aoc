#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← '#'=>•FLines 2026‿3 Input •args

Q ← {(𝕨⥊0)⊸«˘ 𝕩}
F ← {(𝕨⥊0)⊸»˘ 𝕩}

•Show n0←+´⥊+´{𝕩⊸Q⊸∧ «⍟𝕩⊸∧ l}¨ 1+↕≠l
•Show n0+´⥊+´{a‿b: («⍟a b⊸Q)⊸∧ (a⊸F «⍟b)⊸∧ l}¨ ⥊1+↕≢l
