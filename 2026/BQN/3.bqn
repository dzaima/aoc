#!/usr/bin/env bqn
⟨MDSlashI, Select, Input⟩ ← •Import "../../utils/utils.bqn"
n←≠l ← >'#'=•FLines 2026‿3 Input •args

•Show p1←⊑{n‿i‿v: i+↩1 ⋄ v «˘↩ ⋄ ⟨n+´⥊ «⍟i⊸∧ l∧v, i, v⟩}⍟(n-1) 0‿0‿l

# O(inputLineCount^4) part 2:
# •Show p1+´ {a‿b: +´⥊ («⍟a «⍟b⌾⍉)⊸∧ (»⍟a⌾⍉ «⍟b)⊸∧ l}¨ (n>+´¨)⊸/ ⥊1+↕¯2+≢l

# O(treeCount^2) part 2:
yxs ← ys‿xs ← MDSlashI l
•Show p1+´ ys { y 𝕊 x:
  ds ← yxs - y‿x
  ds (∧´ 0<ds)⊸/¨↩
  dys‿dxs ← ds
  pt3 ← ⟨y-dxs, x+dys⟩
  pt4 ← pt3 + ds
  m ← ∧´ (≥⟜0∧<⟜n)¨ ∾pt3‿pt4
  +´ ∧´ {l Select˜ m⊸/¨ 𝕩}¨ pt3‿pt4
}¨ xs
