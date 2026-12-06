#!/usr/bin/env bqn
⟨Ints, Input⟩ ← •Import "../../utils/utils.bqn"
l ← Ints¨ •FLines 2026‿6 Input •args
len ← √+´∊∾l
map ← ⊔˝ ∾˘⟜⌽ ∾≍ 1⊸↓⊸(⊣≍⊢¨)⟜⊑¨ l # ID → neighbor IDs
new ← 1¨ map

# 𝕩0 v  v   |  x0 v  v 
# r0 𝕩1 v   |  r0 x1 v 
# ?  r1 𝕩2  |  ?  r1 x2
Next ← { # given a diagonal, get the next diagonal
  ns ← ⊏⟜new⊸/¨ 𝕩⊏map # all neighbors of old diagonal
  core ← ⋈⁼¨ (∊/⊣)´¨ <˘ 2↕ns # core of new diagonal - the common new neighbors between adjacent elements of old diagonal
  s‿e ← core {𝕨⊸≠⊸/𝕩}¨○(0‿¯1⊸⊏) ns # new elements at the ends
  n ← ∾⟨s, core, e⟩
  new 0¨⌾(n⊸⊏)↩
  n
}

corner ← ⊑2⊐˜≠¨ map
new 0¨⌾((⊑⟜map⊸∾ corner)⊸⊏)↩
diags ← corner<∘⋈⊸∾ Next⍟(↕2×len-1) corner⊑map # diagonals of the whole square

Display ← {𝕊: (⍋∘⍋⌾⥊ +⌜˜↕len)⊏∾diags} # convert to matrix of IDs (not used)
# ! map ≡○(∧¨) {∾¨ 𝕩 ⊔ ¯1⊸≠⊸/¨ <⎉1⍉>(¯1(«˘⋈»˘)𝕩) ∾ ¯1¨∘⊏⊸(«⋈»)𝕩} Display@ # assert that the computed map neighbors match the input
# •Show Display@

•Show (⌊len÷2) ⊑ (len-1)⊑ diags # part 1

anchorsTgt ← ⟨ # target coordinates for IDs 1,2,3
  47‿30
  29‿59
  56‿35
⟩
tgt ← 2026
{𝕊: anchorsTgt↩⟨11‿20,10‿22,12‿20⟩ ⋄ tgt↩7}⍟(len=3) @ # alternative constants for part 2 example
special ← {
  r ← {(/⟜𝕩⋈¨/) 𝕩∊1‿2‿3‿tgt}¨ diags # find the 4 important IDs in each diagonal, getting ⟨ID, offset in diagonal⟩ for each
  r (∾ ∾¨¨⟜↕⟜≠)↩ # expand each to ⟨ID, offset in diagonal, which diagonal⟩ and join the results from all diagonals
  r (1↓¨∧)↩ # sort by ID (i.e. to 1,2,3,tgt) and drop ID
  r {off‿diag: ⟨diag-off+↩0⌈diag-len-1, off⟩}¨↩ # map to x,y coordinates
  r
}

rots ← ∾ (-⌾⊑⌽)¨¨⍟(↕4) ⌽¨⊸⋈ special # all rotations & flips
•Out (⊣∾","∾⊢)´ •Repr¨ {a‿·‿·‿r: r+a-˜⊑anchorsTgt} ⋈⁼ {(2↕anchorsTgt) ≡○(-˝˘) 2↕3↑𝕩}¨⊸/ rots # find the rot/flip where the deltas between lamps 123 are the same as anchors
