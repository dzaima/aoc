#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← ⊑•FLines 2026‿2 Input •args

# •Show l
m ← 1000000⥊"roygbv"
•Show 0{1+𝕩+⊑𝕨⊐˜(1+𝕩)↓m}´ ⌽l

k←⊐⊸⊔ ∧l
•Show ⌈´{{0{1+𝕩+⊑𝕨⊐˜(1+𝕩)↓m}´ ⌽ 𝕩} ∾𝕩⊏k}¨ <˘ (≍↕0){∾˝(0∾˘1+𝕩)⊸⊏˘⍒˘=⌜˜↕𝕨}´-⟜↕≠k
