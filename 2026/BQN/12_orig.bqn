#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← {⟨a⟩‿b‿c: ⟨⋈⁼∾⟜""":"⁼"Room """⊸∾⁼a, >b, '#'=>c⟩}¨<˘ ∘‿3⥊⟨⟩SplitF •FLines 2026‿12 Input •args

chars ← ⊑¨ l
rec‿mund ← <˘⍉> {a‿b‿c: ⟨chars⊐b, c⟩}¨ l

dirs ← ⟨¯1‿0, 0‿¯1, 0‿1, 1‿0⟩
oppDir ← 3‿2‿1‿0

mEntries ← {h←2÷˜t←¯1+n←≠𝕩 ⋄ ⟨0‿h, h‿0, h‿t, t‿h⟩} ⊑mund
w ← ≠⊑mund
n ← ≠⥊⊑mund

# result is hashmap from ⟨offsetInWall, dir⟩ to list of outputDir1‿outputOff1‿outputDist1
Search ← {
  0𝕊𝕩:
    # •Show mEntries
    nw ← ¬𝕩⊑mund
    # •Show nw
    bad ← n
    r ← {1+{∞¨⌾(((0⊸=∨≥⟜bad)𝕩)⊸/)𝕩} n-mEntries⊑{𝕩⌈¯1+nw×⌈´⟨»𝕩,«𝕩,»˘𝕩,«˘𝕩⟩}_fx_≢ bad⌾(𝕩⊸⊑) 0¨nw}¨ mEntries # TODO reduce to 3÷4ths of checks
    # •Show "depth0 "∾𝕩⊑chars
    # r2 ← {m←∞≠𝕩 ⋄ 0⋈ (/m) ⋈¨ m/𝕩}¨ r
    # •Show¨ r2
    # m ← (0⋈¨↕4) •HashMap {{0⋈¨∞⊸≠⊸/⋈𝕩}¨ 𝕩}¨ r
    o0 ← ⌊w÷2 # value doesn't actually matter as long as it's the same for all
    m ← (o0⋈¨↕4) •HashMap {∾(↕4) ∾¨¨ {o0⋈¨∞⊸≠⊸/⋈𝕩}¨ 𝕩}¨ r
    # 0.5‿1 m.Set⍟('T'=𝕩⊑chars) 4⥊<⟨0.5‿9, 0.7‿1⟩
    # 0.5‿1 m.Set⍟('T'=𝕩⊑chars) ⟨2‿0.5‿9, 3‿0.7‿1⟩
    
    # •Show ⍉[m.Keys@, m.Values@]
    m
    # ≠⊑mund
  ;
  𝕨𝕊𝕩:
    # •Show 𝕨‿𝕩
    ch ← (𝕨-1) Search¨ 𝕩⊑rec
    chw ← w⋆𝕨
    # •Out (79⥊'—')∾" new cell "∾•Repr 𝕨‿𝕩
    # showy ← 0⊣𝕨≡2
    # TODO could compute 3÷4ths? or just the left edge entries for the final level?
    resultEntries1 ← { 𝕊 entryDir:
      ei    ← 𝕩◶⟨⊏,⊏˘,¯1⊸⊏˘,¯1⊸⊏⟩ ↕≢ch
      enter ← ei⊑ch
      enterOffs ← {os‿ds←(0⊸⊑¨⋈1⊸⊑¨)𝕩.Keys@ ⋄ os/˜entryDir=ds}¨ enter
      e2 ← ∾ ei {𝕨⊸⋈¨𝕩}¨ enterOffs (⊣⋈¨¨+) chw×↕w
      # •Show ≍˘ e2
      resultEntries0 ← { 𝕊 entry:
        entryPos‿⟨entryOff,entryFOff⟩ ← entry
        # •Out⍟showy (20⥊'#')∾" new entry point "∾•Repr ⟨𝕩, entryDir, entryOff, entryFOff⟩
        # showy ← showy ∧ (entryFOff=62) ∧ (entryDir=1)
        todo ← ⟨entryPos‿entryOff‿entryDir‿0⟩ # list of ⟨child pos, offset in wall, direction, distance⟩
        m ← •HashMap˜⟨⟩ # ⟨pos, offset, direction⟩ to distance
        Step ← { pos‿off‿dir‿dist:
          pdist ← ∞ m.Get key←pos‿off‿dir
          # •Out⍟showy "#### new step"
          dist<pdist?
            key m.Set dist # set before checking pos being in-range - final results will be taken from out-of-bounds m entries
            # •Show⍟showy ⟨'p'‿pos, 'o'‿off, 'd'‿dir, 's'‿dist⟩
            ∧´(pos<w) ∧ pos≥0?
            @≢n←@(pos⊑ch).Get off‿dir? # TODO could default to ⟨⟩?
              # •Out "NEXT "∾•Repr n
              { odir‿ooff‿odist:
                opos ← pos + odir⊑dirs
                odist+↩ dist
                todo∾↩ <⟨opos, ooff, odir⊑oppDir, odist⟩
                # •Out⍟showy •Repr ⟨"→→→", 'p'‿opos, 'o'⋈ooff, 'd'⋈odir⊑oppDir, odist⟩
              }¨ n
          @;@
        }
        {𝕊: Step¨ (todo↩⟨⟩) ⊢ todo}•_while_{𝕊: ×≠todo}@
        ks‿vs ← ⟨m.Keys@, m.Values@⟩
        fdir ← [
          0‿2 # exits to top
          2‿0 # exits to left
          2‿1 # exits to right
          1‿2 # exits to bottom
          2‿2 # not an exit
        ] ⊐ ¯1‿w⊐>⊑¨ks
        ! ∧´ fdir ≤ 4
        # •Show [fdir, ks, vs]
        ks‿vs‿fdir (4≠fdir)⊸/¨↩
        ! ∧´ fdir = oppDir⊏˜ ¯1⊑¨ks
        # •Show ⟨entryFOff, entryDir⟩
        # •Show ⍉[fdir, ks, vs]
        ⟨entryFOff, entryDir⟩ ⋈ vs∾˜¨ {pos‿off‿dir: ⟨oppDir⊑˜dir, (chw×⋈⁼ ¬∘∊⟜¯1‿w⊸/ pos)+off⟩}¨ ks
      }¨ e2
      (×(≠1⊑⊢)¨)⊸/ resultEntries0
    }¨ ↕4
    
    resultEntries1 ∾↩
    # •Out ∾⟨"Cell ",•Repr 𝕨‿𝕩, " result count: ", •Repr ≠resultEntries1⟩
    # •Show ≍˘resultEntries1
    (0⊸⊑¨ •HashMap 1⊸⊑¨) resultEntries1
}´_memo∘⋈

m ← (1+8) Search ⊑chars⊐'T'
•Show ¯1+ ⌊´ 2⊑¨ (1=⊑¨)⊸/ ∾(2=1⊑¨ m.Keys@) / m.Values@
# •Out⍟10""

# •Show  {ks←¯1+`' '≠⊏˘𝕩 ⋄ (@∾ks) ∾˘ ⟨'0'+10|ks⟩∾ <˘ 𝕩} ⊏⟜"  ·#" 2 {0𝕊𝕩: 𝕩⊑mund; ∾(𝕨-1) ((1+≢)⊸↑ 1⊸+)∘𝕊¨ 𝕩⊑rec} ⊑chars⊐'T'
# •Show ⊏⟜"·#▉" {nw←¬𝕩 ⋄ {nw∧∨´⟨𝕩,»𝕩,«𝕩,»˘𝕩,«˘𝕩⟩}_fx_≢ ¬𝕩∨⎉1 1≤↕≠𝕩} 2 {0𝕊𝕩: 𝕩⊑mund; ∾(𝕨-1) 𝕊¨ 𝕩⊑rec} ⊑chars⊐'T'