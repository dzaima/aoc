#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •FLines 2026‿4 Input •args

F ← {𝕊 s:
  ⊑{∧´1≥{≠⍷𝕩/˜𝕩≥'a'}¨ <˘⍉↑‿𝕩⥊s}¨⊸/ 1+↕≠s
}

•Show +´ F¨ l

F2 ← {𝕊 s: # in the initial solve, F was modified in-place, and the •Show just kept printing instead of stopping on first as here
  {∧´1≥{≠⍷𝕩/˜𝕩≥'a'}¨ <˘⍉↑‿𝕩⥊s? •Show 𝕩⋄!0; @}¨⊸/ 1+↕≠s
}
F2⎊0 ∾ l