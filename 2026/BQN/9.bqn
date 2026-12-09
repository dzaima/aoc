#!/usr/bin/env bqn
⟨SelectInds,  _fx_, Input⟩ ← •Import "../../utils/utils.bqn"
n←≠m ← •FLines 2026‿9 Input •args
Pretty ← ⊏⟜"·└┌┐┘─│ "

# 0: no connection, 1: yes connection, 2: maybe connection; convention used throughout
chrs‿uDirs‿uScore ← <˘⍉>⟨
  #c   UDLR  print time
  '.'‿"2222"‿0
  'L'‿"1001"‿11
  'F'‿"0101"‿5
  '7'‿"0110"‿7
  'J'‿"1010"‿13
  '-'‿"0011"‿3
  '|'‿"1100"‿2
  '#'‿"0000"‿0
⟩
uDirs-↩'0'
m (chrs⊐>)↩

# map from the current states of neighbors to which char it must be (0 if not conclusive)
conclude ← {1=≠r←/𝕩? ⊑r; 0}¨ <˘ (¬".#"∊˜chrs) ∧⎉1 uDirs (∧´ =⟜2 ∨ =)⌜˜ ⥊↕4⥊3

# one repair step
hu‿hd‿hl‿hr ← 9‿27‿1‿3 × <˘⍉> uDirs
_fix ← {𝕩 ⌈ (0=𝕩) × conclude ⊏˜ +´ 𝔽 ⟨«𝕩⊏hu, »𝕩⊏hd, «˘𝕩⊏hl, »˘𝕩⊏hr⟩}

part1 ← ⊢ _fix _fx_≢ m
# •Show Pretty part1
Score ← {+´⥊(𝕩⊏uScore) × 1+(↕n) +⌜ 1000×↕n}
•Show Score part1

Opv ← ⊏⟜1‿0‿3‿2
next ← (↕≠chrs) {{⟨a⟩: a; ¯1} 𝕩⊸≠⊸/ /𝕨⊑uDirs}⌜ Opv ↕4 # next direction from char & direction

offs ← ⟨¯1‿0, 1‿0, 0‿¯1, 0‿1⟩
uDirsI ← /¨ 2|uDirs

# 𝕨 of Fix2, and 𝕩 of Fix3, are an array to be passed as that⊸⌊_fix, i.e., for each direction, an array per cell of 0 for "disable this path" and 81 for "keep as-is"
Fix2 ← { 𝕨 𝕊 m:
  traced ← m = ⊑chrs⊐'#'
  Trace0 ← 1⊑{ # trace from position 𝕩 in direction 𝕨, retuning position of the damaged trace at its end
    𝕨 ↩ ⟨𝕩⊑m, 𝕨⟩⊑next
    traced 1⌾((𝕩+↩𝕨⊑offs)⊸⊑)↩
    𝕨‿𝕩
  }´•_while_{𝕊dir‿p: 0≠p⊑m}∘⋈
  
  Trace ← {Opv⊸(Trace0⟜𝕩¨) (𝕩⊑m)⊑uDirsI} # given position 𝕩, trace through and return positions of both damaged cell ends
  
  # trace all paths
  sep ← ⟨⟩
  ty←tx←0
  {𝕊:
    n≠tx+↩ ⊑0⊐˜tx↓ty⊏traced?
      sep∾↩ ∾Trace ty‿tx
      tx↩1+tx ⋄ 1;
    ty+↩1 ⋄ ty≠n?
      tx↩0 ⋄ 1;
    0
  }•_while_⊢ 1
  
  # for all the collected ends, if they're 1 cell apart, make them not connect
  sep ↩ ⍉ ∘‿2‿2⥊sep
  sepAdjacent ← 1=+˝|vd←-˝sep
  d0 ← {y‿x: (x+y×2)⊏¯1‿3‿1‿0‿2} <˘ sepAdjacent /⎉1 vd # directions between the adjacent cells
  𝕨 {0¨⌾(𝕩⊏⥊)𝕨}¨ 4↑(∾⟜Opv d0) ⊔ m SelectInds˜ ∾˝˘ 1⍉ sepAdjacent /⎉1 sep # update 𝕨 to zero the needed connections
}

Fix3 ← { 𝕨𝕊𝕩:
  𝕩 Fix2⟜𝕨 ↩
  𝕨 𝕩⊸⌊_fix _fx_≢ ↩
  𝕨‿𝕩
}´
•Show Score ⊑ Fix3•_while_{𝕊: ¬∧´⥊0≠⊑𝕩} ⟨part1, 4⥊<81¨ m⟩
