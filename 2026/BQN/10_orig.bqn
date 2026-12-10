#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← >¨ ⟨⟩SplitF •FLines 2026‿10 Input •args

Opt ← {
  w ← 𝕩='#' ⋄ nw←¬w
  s ← 𝕩='@'
  e ← 𝕩='S'
  l ← {nw∧𝕩⌈´¯1+⟨»𝕩,«˘𝕩,«𝕩,»˘𝕩⟩}_fx_≢ s×k←≠⥊𝕩
  +´k-e/○⥊l
}
•Show ×´Opt¨ l # part 1

dirs ← ⟨1‿0,¯1‿0,0‿1,0‿¯1⟩
P2 ← {𝕊:
  m←•HashMap˜⟨⟩
  w ← 𝕩='#' ⋄ nw←¬w
  s ← 𝕩='@'
  e ← 𝕩='S'
  _move ← {s d _𝕣 e:
    s ⊣⌾((2/(<˘n)⊑w)/⥊) n←s +⎉1 d⊑dirs
  }
  ei ← >MDSlash e
  init ← >MDSlash s
  i←0
  AA ← { 𝕊 s:
    n ← ⍷(¬m.Has¨)⊸/ {>s 𝕩_move ei}¨ ↕4
    {i!ei≢𝕩}¨n
    # {i! ¬∧´ (ei≡˘s) ∨ ei≡˘𝕩}¨ n
    m.Set˜¨ n
    n
  }
  {𝕊: (∾AA¨)∘{i+↩1⋄•Show ⟨i,≠𝕩⟩⋄𝕩}•_while_ 1 ⟨init⟩}⎊0 @
  # es ← ⟨⟩
  # {𝕊: (∾AA¨)∘{i+↩1⋄•Show ⟨i,≠𝕩⟩⋄𝕩}•_while_ 1 ⟨init⟩}⎊{𝕊:
  #   i2‿s ← •CurrentError@
  #   i↩0
  #   es∾↩ <s
  #   # •Out ∾⟨"  ei ↩ ",•Repr s⟩
  #   m ↩ •HashMap˜⟨⟩
  #   ei ↩ s
  # }¨ ↕30
  # 𝕩{map _𝕣𝕩: •Show {'▉'¨⌾((<˘𝕩)⊸⊑) map} 𝕩}¨ es
  
  # •Show 𝕩{'▉'¨⌾((⊑¨𝕩)⊸⊑)𝕨} 3 Move¨ init
  
  •Show i
  i
}

# manually trying parts for part 2 (warning: will take forever and run out of memory)
# •Show P2 0⊑l
# •Show P2 1⊑l
# •Show P2 2⊑l
# •Show P2 3⊑l
# •Show P2 4⊑l
# •Show ×´ •Show P2¨ l