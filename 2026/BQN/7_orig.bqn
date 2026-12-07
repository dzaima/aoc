#!/usr/bin/env bqn

# ONLY PART 1
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •FLines 2026‿7 Input •args

n2i ← •HashMap˜⟨⟩
Canon ← {𝕊:
  @≢r←@n2i.Get 𝕩? r;
  𝕩⊸n2i.Set⊸⊢ n2i.Count@
}
I2N ← {𝕊: ⋈⁼ (n2i.Keys@)/˜𝕩=n2i.Values@}
P ← {
  'a'=⊑𝕩? 0⋈ Ints 3↓𝕩;
  'b'=⊑𝕩? 1∾ Canon¨ ∧1‿3⊏' 'Split𝕩;
  ∨´" from "⍷𝕩? a‿·‿c←' 'Split𝕩 ⋄ ⟨2, SInts a, Canon c⟩
}
d ← {i←⊑𝕩⊐' ' ⋄ (Canon i↑𝕩) (⊑∘⊢∾⊣∾1⊸↓) P (i+4)↓𝕩}¨ l
n ← n2i.Count@

exacts‿betweens0‿offsets0 ← 3↑ (⊑¨ ⊔ 1⊸↓¨)d
offsets1 ← ∾¨⟜⌽ Tr offsets0

canon2 ← ↕n
# ⟨canon2⟩ ← {𝕊:
#   equals ← ∧¨ ∾ (2≤≠¨)⊸/¨ ⍷¨¨ ⟨
#     ((⊐2↑¨⊢)⊔2⊸⊑¨) betweens0
#     ((⊐0‿2⊸⊏¨)⊔1⊸⊑¨) betweens0
#     {a‿b‿c: (⊐a⋈¨b)⊔c} offsets1
#   ⟩
#   # •Show {⋈¨´ (0‿0⊸≡¨ 1⊑𝕩)⊸/¨ 0‿2⊏𝕩}offsets1
#   •Show ≠equals
#   # •Show ×∘≠¨⊸/ ⥊(∊/⊣)⌜˜ equals
#   canon2 ⇐ (↕n) {𝕨𝕊⟨⟩:𝕨; 𝕨𝕊𝕩:⊑𝕩}¨ n↑ ⊔´ (⊑¨⋈1⊸⊑¨) ∾(1⊸↓¨ ⋈¨¨ ⊑¨) equals
#   offsets1 {a‿b‿c: ⟨a⊏canon2, b, c⊏canon2⟩}↩
#   betweens0 ⊏⟜canon2¨↩
# }⍟6 {canon2⇐↕n}
# •Show ∧´¨ ∊¨ betweens0
# •Show 0‿1⊏offsets1

offsets ← n↑ (⊑⊔ ·Tr 1⊸↓) offsets1
betweens ← ⍷¨ n↑ (⊑⊔ ·Tr 1⊸↓) Tr betweens0
fars ← n↑ (⊑⊔ ·Tr 1⊸↓) Tr ∾{a‿b‿c: ⟨b‿a‿c, c‿a‿b⟩}¨ betweens0

vals ← n⥊@
vals (1⊑¨exacts)⌾((⊑¨exacts)⊸⊏)↩
# •Show vals

doing ← n⥊0
Get ← {𝕊:
  𝕩⊑doing? @;
  @≢r←𝕩⊑vals? r;
  doing 1⌾(𝕩⊸⊑)↩
  r←@
  {
    r≢@?@;
    a‿b:
      @≢t ← Get b?
      r ↩ a + t
      ;@
  }¨ 𝕩⊑offsets
  {
    r≢@?@;
    ∧´ @⊸≢¨ a‿b ← Get¨ 𝕩?
    r ↩ (2×a)-b
    ;@
  }¨ 𝕩⊑fars
  {
    r≢@?@;
    ∧´ @⊸≢¨ vs ← Get¨ 𝕩?
    r ↩ 2÷˜+´vs
    ;@
  }¨ 𝕩⊑betweens
  doing 0⌾(𝕩⊸⊑)↩
  # •Show ⟨𝕩⊑n2i.Keys@, r⟩
  r
}∘{𝕩⊑canon2}

•Out (⊣∾','∾⊢)○•Repr´ Get n2i.Get "SHOVEL"
# •Show Get n2i.Get "X"
# •Out "done"