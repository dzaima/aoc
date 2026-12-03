#!/usr/bin/env bqn
⟨MDSlashI, Select, Input⟩ ← •Import "../../utils/utils.bqn"
n←≠l ← >'#'=•FLines 2026‿3 Input •args

•Show p1←⊑{n‿i‿v: i+↩1 ⋄ v «˘↩ ⋄ ⟨n+´⥊ «⍟i⊸∧ l∧v, i, v⟩}⍟(n-1) 0‿0‿l

# O(inputLineCount^4) part 2:
# •Show p1+´ {a‿b: +´⥊ («⍟a «⍟b⌾⍉)⊸∧ (»⍟a⌾⍉ «⍟b)⊸∧ l}¨ (n>+´¨)⊸/ ⥊1+↕¯2+≢l

# O(treeCount^2) part 2:
yxs ← ys‿xs ← MDSlashI l
•Show p1+´ ys { y 𝕊 x:
  # t.2. # 2: element of yxs; t: top-left corner
  # 1... # 1: y‿x
  # ...4
  # .3.b # b: bottom-left corner
  
  m ← (y>ys) ∧ x<xs # 1 & 2 are ordered correctly
  dy ← y-ys # dy of t…1
  dx ← xs-x # dx of t…2
  by‿bx← b← ys‿x + <dy+dx # bottom-right corner
  m∧↩ ∧´ b<n # bottom-right corner is in-bounds (top-left implicitly is)
  
  +´ ∧´{l Select˜ m⊸/¨ 𝕩}¨ ⟨⟨by-dy,bx⟩, ⟨by,bx-dx⟩⟩ # compute points 3 & 4, test their value in the input
}¨ xs
