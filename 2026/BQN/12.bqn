#!/usr/bin/env bqn
⟨SplitF, _fx_, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
Tr ← {0≠≠𝕩? <˘⍉>𝕩; ·𝕊·: 𝕨⥊<⟨⟩} # <˘⍉>𝕩, except works on an empty 𝕩 via taking desired result length as 𝕨
l ← {⟨a⟩‿b‿c: ⟨⋈⁼∾⟜""":"⁼"Room """⊸∾⁼a, >b, '#'=>c⟩}¨<˘ ∘‿3⥊⟨⟩SplitF •FLines 2026‿12 Input •args

chars ← ⊑¨ l
rec‿mund ← Tr {chr‿rec‿mund: ⟨chars⊐rec, mund⟩}¨ l

dirs ← ⟨¯1‿0, 0‿¯1, 0‿1, 1‿0⟩
Opposite ← 3⊸-

n ← ≠⊑mund
nh ← 2÷˜ nm ← n-1
hallways ← ⟨0‿nh, nh‿0, nh‿nm, nm‿nh⟩


# positions on edges of rooms are denoted by a pair of direction (0:up 1:left 2:right 3:down) and offset within the given edge (single number, counting from top/left corner)

# result is a hashmap from ⟨dir, offset⟩ to list of outputDir‿outputOff‿outputDist
Search ← {
  0 𝕊 𝕩: # mundane processing
    nw ← ¬𝕩⊑mund
    nsq ← ≠⥊nw
    off ← nh # value doesn't actually matter as long as it's the same for all
    ((↕4)⋈¨off) •HashMap {
      m ← hallways ⊑ {𝕩⌈¯1+nw×⌈´⟨»𝕩,«𝕩,»˘𝕩,«˘𝕩⟩}_fx_≢ nsq⌾(𝕩⊸⊑) 0¨nw
      (0⊸<∧<⟜nsq)⊸{Tr ⟨i←/𝕨, off¨i, 1+𝕨/𝕩⟩} nsq-m
    }¨ hallways
  ;
  𝕨 𝕊 𝕩: # recursive processing
    ch ← (𝕨-1) Search¨ 𝕩⊑rec
    chw ← n⋆𝕨
    ProcessDirection ← { 𝕊 dir0:
      vs0 ← dir0◶⟨⊏,⊏˘,¯1⊸⊏˘,¯1⊸⊏⟩ ch
      offls0 ← {ds‿os←2 Tr 𝕩.Keys@ ⋄ os/˜dir0=ds}¨ vs0
      starts ← Tr ⟨
        Tr ⌽⍟(×3|dir0) (nm×dir0≥2)¨⊸⋈ idx0←/≠¨offls0 # compute from local offset and direction the full x,y coordinate
        offs0 ← ∾offls0
        offs0 + chw×idx0
      ⟩
      dirResults ← { pos1‿off1‿toff1:
        m ← •HashMap˜ ↕0 # ⟨pos, offset, direction⟩ to distance
        Step ← { pos2‿dir2‿off2‿dist2:
          pdist ← ∞ m.Get key←pos2‿off2‿dir2
          dist2 < pdist?
            key m.Set dist2 # set before checking pos being in-range - final results will be taken from out-of-bounds m entries
            ∧´ (pos2<n) ∧ pos2≥0?
              { dir3‿off3‿dist3:
                ⟨pos2 + dir3⊑dirs, Opposite dir3, off3, dist2 + dist3⟩
              }¨ ⟨⟩ (pos2⊑ch).Get dir2‿off2
          ; ⟨⟩
        }
        (∾Step¨)•_while_(×≠) ⋈pos1‿dir0‿off1‿0
        
        ks←m.Keys@ ⋄ vs←m.Values@
        ks‿vs (∨˝˘ ¯1‿n∊˜ >⊑¨ks)⊸/¨↩ # filter to entries that exited the room
        dir0‿toff1 ⋈ vs {𝕨 𝕊 pos‿off‿dir: ⟨Opposite dir, off+ chw×⋈⁼ ¬∘∊⟜¯1‿n⊸/ pos, 𝕨⟩}¨ ks # entry in the format of the whole Search result entry
      }¨ starts
      (×(≠1⊑⊢)¨)⊸/ dirResults
    }
    
    r ← ∾ProcessDirection¨ ↕3 # evaluate 3 directions, and compute the 4th from via opposite direction paths from the first three
    r∾↩ (⍷∘⊣ ⋈¨ ⊐⊸⊔)´ 2 Tr z←{d0‿o0‿d1‿o1‿dist: ⟨d1‿o1, d0‿o0‿dist⟩}¨ ∾{a‿b: a⊸∾¨ b/˜3=⊑¨b}¨ r
    •HashMap´ 2 Tr r
}´_memo∘⋈

m ← (1+8) Search ⊑chars⊐'T'
•Show ¯1+ ⌊´ 2⊑¨ (1=⊑¨)⊸/ ∾(2=0⊑¨ m.Keys@) / m.Values@
