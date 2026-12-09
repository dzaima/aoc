#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
i ← ".LF7J-|#"
l ← i⊐>•FLines 2026‿9 Input •args


kinds ← ⟨
  #-UDLR
  "#0000"
  ".2222"
  "L1001"
  "F0101"
  "70110"
  "J1010"
  "-0011"
  "|1100"
⟩
m2d ← '0'-˜1↓¨ ⋈⁼¨ (i⊐⊑¨kinds) ⊔ kinds
hu‿hd‿hl‿hr ← <˘⍉> m2d
m2 ← 2↓kinds
opt ← {1=≠r←/𝕩? ⊑i⊐⊑(⊑r)⊑m2; 0}¨ <˘ ⍉ ('0'-˜1↓¨m2) {¬(∨´(𝕨=0)∧1=𝕩) ∨ ∨´(𝕨=1)∧0=𝕩}⌜ ⥊↕4⥊3
# •Show opt
n←≠l
# r0 ← 0⥊˜n
# •Show l⊏i
GlobalDisallow ← ⊢
id ← ⊑i⊐'.'
Fix ← {𝕊:
  ds ← GlobalDisallow ⟨«𝕩⊏hu, »𝕩⊏hd, «˘𝕩⊏hl, »˘𝕩⊏hr⟩
  # ps ← (𝕩=0) ∧ ∨´ {2=+´𝕩=ds}¨ 0‿1
  𝕩 ⌈ (0=𝕩) × opt ⊏˜ +´ ds×⌽3‿1‿27‿9
}

r ← Fix _fx_≢ l
# •Show i⊏˜ r
Score ← {𝕊 r:
  bt ← r⊏ ⋈⁼¨ (i⊐"|-F7LJ.#") ⊔ 2‿3‿5‿7‿11‿13‿0‿0
  # •Show bt
  +´⥊bt × 1+(↕n) +⌜ 1000×↕n
}
•Show Score r

Op ← ⊑⟜1‿0‿3‿2
next ← (↕≠i) {𝕊:
  {⟨a⟩: a; ¯1} (Op𝕩)⊸≠⊸/ /𝕨⊑m2d
}⌜ ↕4

Pretty ← ⊏⟜".└┌┐┘─│ "
# •Show i∾˘next
offs ← ⟨¯1‿0, 1‿0, 0‿¯1, 0‿1⟩

dmap ← 4⥊<2¨ l
GlobalDisallow ↩ {dmap⌊𝕩}

Fix2 ← { 𝕊 m:
  traced ← m = ⊑i⊐'#'
  Trace0 ← { dir 𝕊 p:
    {𝕊:
      # •Show ⟨p, dir, p⊑m⟩
      dir ↩ ⟨p⊑m, dir⟩⊑next
      # •Show "→"∾dir
      ! (dir≥0) ∧ ∧´p≥0
      p+↩dir⊑offs
      traced 1⌾(p⊸⊑)↩
      p‿dir
    }•_while_{𝕊: 0≠p⊑m} p‿dir
    p#‿dir
  }
  IsT ← (∧´ (i⊐".#")≠⊑⟜m)
  
  Stops ← {𝕊@:@;
    1≠+´|-´𝕩? @;
    a‿b:
      d0 ← ⊑offs⊐<a-b
      d1 ← Op d0
      # •Show a‿b‿d0
      dmap 0⌾(a⊑d0⊸⊑)↩
      dmap 0⌾(b⊑d1⊸⊑)↩
      @
  }
  
  Trace ← {traced 1⌾(𝕩⊸⊑)↩ ⋄ IsT 𝕩? Op⊸(Trace0⟜𝕩)¨ /m2d⊑˜𝕩⊑m; @}
  TraceAll ← {𝕊:
    y‿x ← 0‿0
    # Trace y‿x
    {𝕊:
      rx ← x+⊑0⊐˜x↓y⊏traced
      # •Show y‿x‿rx
      rx≠n?
        Stops Trace y‿rx
        x↩1+rx ⋄ 1;
      y+↩1 ⋄ x↩0 ⋄ y≠n? 1;
      0
    }•_while_⊢ 1
  }
  TraceAll@
  # •Show Trace 0‿0
  traced⊏"·#"
}

Fix3 ← {𝕊:
  Fix2 r
  r ↩ Fix _fx_≢ r
  @
}
Fix3•_while_{𝕊: ¬∧´⥊0≠r} @
•Show Score r
