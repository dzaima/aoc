#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← Ints¨ •FLines 2026‿6 Input •args
n ← 1+ ⌈´⌈´¨ l
cs ← ∾(⊑¨l) (⋈¨¨∾⋈¨¨˜) 1↓¨l
next ← n↑⊔´<˘⍉>cs
ds ← ⟨¯1‿0, 0‿1, 1‿0, 0‿¯1⟩ # cw
# •Show >cs
# •Show map
Try ← {𝕊:
  Disp ← {𝕊: (c2v.Values@) {'0'⊸+⍟(n≤9) 𝕨⌾(𝕩⊸⊑) ¯2⥊˜1+⌈´𝕩} (⊢-·<⌊´) c2v.Keys@}
  2≤≠k ← 𝕩⊑next?
  initNs ← (∊/⊣)⌜˜ 𝕩⊸≠⊸/¨ k⊏next
  ×≠c2s ← MDSlash (≠⌜˜↕≠k) ∧ ≠¨ initNs?
  c2 ← ⊑c2s
  initv ← 𝕩∾c2⊏k
  initc ← ⟨0‿0, 0‿1, 1‿0⟩
  v2c ← initv •HashMap initc
  c2v ← initc •HashMap initv
  todo ← initv
  # •Show v2c
  # •Show "init"⋈todo
  F ← { 𝕊 v0:
    # •Show Disp@
    c0 ← v2c.Get v0
    n0 ← v0⊑next
    n0n ← n0⊏next
    n0n v0⊸≠⊸/¨↩
    # •Out 22⥊'—'
    # •Show ⟨v0, n0⟩
    ns ← @⊸c2v.Get¨ (<c0) + ds
    (≠n0) ≠ +´ nse ← @⊸≢¨ ns?
      todo∾↩ v0
      (/nse) { dir 𝕊 v1: ·←{
        c1 ← c0 + dir⊑ds
        pds ← (¯1‿¯3+dir)⊏ds
        pos2s ← (<c0) + pds
        pos3s ← (<c1) + pds
        # •Show ⟨c0, c1, possibles⟩
        # 1=≠possiblei ← /@=@⊸c2v.Get¨ possibles?
        # possiblec ← (⋈⁼possiblei)⊑possibles
        # v0 n0=pos2=val2
        # v1 n1=n0n=pos3=val3
        ! c1 ≡ v2c.Get v1
        n1 ← v1⊑next
        
        val3s ← n1/˜ n1 ∊ ∾(v1≠n0) / n0n
        # •Show ⟨"attempt", v0‿v1, val3s⟩
        ! 2≥≠val3s
        { 𝕊 v3:
          v2 ← ⋈⁼ v1⊸≠⊸/ v0 (∊/⊣)○(⊑⟜next) v3
          oks ← ∧´ v2‿v3 {𝕨 = 𝕨 c2v.Get¨ 𝕩}¨ pos2s‿pos3s
          # •Show ⟨"hmm", [v0‿v1, v2‿v3], "    ", ≍˘oks, >pos2s, >pos3s⟩
          1=+´oks?
            # •Show "YAYYYYYYYYYYYYYYYYYYYYYY"‿v2‿v3
            c2 ← ⋈⁼ oks/pos2s
            c3 ← ⋈⁼ oks/pos3s
            # •Show v3‿c3
            v2 (⋈!≡) v2 c2v.Get c2
            v3 (⋈!≡) v3 c2v.Get c3
            ! c2≢c3
            ! v2≢v3
            v2 (v2c.Set ⋈ c2v.Set˜) c2
            v3 (v2c.Set ⋈ c2v.Set˜) c3
            todo∾↩v2‿v3
          ;@
        }¨ val3s
        # {
        #   @≢@v2c.Get 𝕩? 0;
        #   ! ¬v2c.Has 𝕩
        #   ! ¬c2v.Has possiblec
        #   𝕩 v2c.Set possiblec
        #   todo∾↩ 𝕩
        #   𝕩 c2v.Set˜ possiblec
        #   •Show "add"‿𝕩‿possiblec
        #   1
        # }¨ os
        # ;@
      }}¨ nse/ns
    ;@#yay done
  }
  # F¨ todo
  # {𝕊:
  #   # •Show "######### TODO"⋈todo
  #   F¨ (todo↩↕0) ⊢ ⍷todo
  # }⍟10 @
  {𝕊: F¨ (todo↩↕0) ⊢ ⍷todo}•_while_{𝕊:×≠todo}@
  •Show {𝕩⊑˜⌊2÷˜≢𝕩}m←Disp@
  h ← ⟨ # IDs must be sorted
    1⋈47‿30
    2⋈29‿59
    3⋈56‿35
  ⟩
  tgt ← 2026
  {𝕊: h↩⟨1⋈11‿20,2⋈10‿22,3⋈12‿20⟩ ⋄ tgt↩7}⍟(n≤99) @
  {𝕊m:
    ps ← MDSlash m∊⊑¨h
    ps ↩ (⍋ps⊑m)⊏ps
    # •Out ""
    (-˝˘2↕ps) ≡ -˝˘2↕1⊑¨h?
      •Out (⊣∾","∾⊢)´ •Repr¨ ⋈⁼ (MDSlash m=tgt) + <(1⊑⊑h)-⊑ps
    ;@
  }¨ ∾ ⌽∘⍉⍟(↕4)¨ ⍉⊸⋈ m
  
  # ⍉(v2c.Keys@) ≍ v2c.Values@
  ; @
}

Try 1
