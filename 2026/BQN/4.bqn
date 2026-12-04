#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
l ← "?roygbv"⊸⊐¨ •FLines 2026‿4 Input •args

Bad ← { 𝕊 arr: ¯2={1≥≠⍷>⟜0⊸/ 𝕩⊸⊏˘arr? 𝕩-1; ¯2}•_while_(≥⟜0) ¯1+1⊑≢arr}

# alternative attempts:
# F ← {𝕊 s: 1⊸+•_while_{∨´1<{≠⍷>⟜0⊸/ 𝕩}˘ ⍉↑‿𝕩⥊s} 1}
# F ← {𝕊 s: 1⊸+•_while_{¬∧´{×∘≠◶⟨1, ∧´⊑⊸=⟩ >⟜0⊸/ 𝕩}˘ ⍉↑‿𝕩⥊s} 1}
# F ← {𝕊 s: 1⊸+•_while_{¬ 1 {·𝕊0:0; ×∘≠◶⟨1, ∧´⊑⊸=⟩ >⟜0⊸/ 𝕨}˝ ⍉↑‿𝕩⥊s} 1}
# F ← {𝕊 s: 1⊸+•_while_{Bad ↑‿𝕩⥊s} 1}

F1 ← {𝕊 s: 1⊸+•_while_{∨´1<{≠⍷>⟜0⊸/ 𝕩}˘ ⍉↑‿𝕩⥊s} 1}
•Show +´ F1¨ l

F2 ← {𝕊 s: 1⊸+•_while_{Bad ⌊‿𝕩⥊s? 1; Bad ↑‿𝕩⥊s} 1} # avoid the O(n) ↑‿𝕩⥊s until needed for part 2
•Show F2 ∾ l