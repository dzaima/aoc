#!/usr/bin/env bqn
⟨_fx_, Input⟩ ← •Import "../../utils/utils.bqn"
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
uDirsT ← <˘⍉>uDirs
ou‿od‿ol‿or ← 9‿27‿1‿3⊸× uDirsT
_fix ← {𝕩 ⌈ (0=𝕩) × conclude ⊏˜ +´ 𝔽 ⟨«𝕩⊏ou, »𝕩⊏od, «˘𝕩⊏ol, »˘𝕩⊏or⟩}

part1 ← ⊢ _fix _fx_≢ m
# •Show Pretty part1
Score ← {+´⥊(𝕩⊏uScore) × 1+(↕n) +⌜ 1000×↕n}
•Show Score part1



# flood fill of a unique number per chain; 0 for unknown cells which aren't pointed to by a known trace; initialized to random indices for quicker convergence
ff ← 0¨⌾((⥊0=part1)/⥊) 1 + (•MakeRand 1).Deal∘≠⌾⥊ m
hu‿hd‿hl‿hr ← 2|uDirsT
# 𝕨 of Fix2, and 𝕩 of Fix3, are an array to be passed as that⊸⌊_fix, i.e., for each direction, an array per cell of 0 for "disable this path" and 81 for "keep as-is"
Fix2 ← { 𝕨 𝕊 m: # returns updated 𝕨 with disabled connections which'd create a (too small) cycle
  # do the flood-fill
  Merge ← {
    n ← 𝕩⌈´⟨«𝕩×m⊏hu, »𝕩×m⊏hd, «˘𝕩×m⊏hl, »˘𝕩×m⊏hr⟩
    a‿b ← <∘(∊∧0⊸≠)∘⊑⊸(/¨) (n≠𝕩)⊸(/○⥊)¨ 𝕩‿n # opportunistically propagate unioned numbers to all other cells with that number (doesn't bother with properly handling multiple collisions, but doing less than possible is fine)
    n ⊏ b⌾(a⊸⊏) ↕1+≠⥊m
  }
  ff Merge _fx_≢ ↩
  
  # find places of adjacent equal numbers in the flood-fill (`ff=« ff` & co), where the corresponding cells are unknowns (`mz∧« mz` & co), which are adjacent to some trace (¬ 0=ff), and infer from one direction the other (⊢⋈»)
  mz ← 0=m
  𝕨 × (<0=ff) ≥ ∾⟨
    (⊢⋈» ) (mz∧« mz) ∧ ff=« ff
    (⊢⋈»˘) (mz∧«˘mz) ∧ ff=«˘ff
  ⟩
}

# alternate running Fix2 and _fix while there are still unknown cells remaining
Fix3 ← { 𝕨𝕊𝕩:
  𝕩 Fix2⟜𝕨 ↩
  𝕨 𝕩⊸⌊_fix _fx_≢ ↩
  𝕨‿𝕩
}´
•Show Score ⊑ Fix3•_while_{𝕊: ¬∧´⥊0≠⊑𝕩} ⟨part1, 4⥊<81¨ m⟩
