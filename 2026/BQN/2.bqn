#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
Perms ← {(≍↕0){∾˝(0∾˘1+𝕩)⊸⊏˘⍒˘=⌜˜↕𝕨}´-⟜↕≠𝕩}

l ← "roygbv"⊐⊑•FLines 2026‿2 Input •args

tab ← ⥊ 1+6|¯1+ -˜⌜˜ ↕6
•Show +´ tab ⊏˜ (6×0»l) + l
•Show {(6×+´𝕩-×𝕩) + ⌈´ +˝˘tab⊏˜ (6×»˘)⊸+ Perms⊸⊏ /×𝕩} 6↑/⁼ ∧l

# alternative, cleaned up version of 2_orig.bqn:
#   m ← 1⌽↕6
#   ScoreRev ← 0{1+𝕩+⊑𝕨⊐˜𝕩⌽m}´⊢
#   •Show ScoreRev ⌽l
#   •Show ⌈´ ScoreRev∘∾˘ Perms⊸⊏ ⊐⊸⊔ ∧l
