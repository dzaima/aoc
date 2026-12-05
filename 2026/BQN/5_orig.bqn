#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •FLines 2026‿5 Input •args

d←'0'+↕10
fs ← {
  "oct": {×∘≠◶"0"‿⊢ '0'+8 {𝕩=0?↕0;(𝕊⌊𝕩÷𝕗)∾𝕗|𝕩} •ParseFloat 𝕩};
  ∧´𝕩∊d? "0"⊸≡◶⟨∾⟜𝕩, 𝕩⟩;
  '*'=⊑𝕩? •Repr (•ParseFloat 1↓𝕩)×•ParseFloat;
  '/'=⊑𝕩? •Repr ·⌊(•ParseFloat 1↓𝕩)÷˜•ParseFloat;
  '-'=1⊑𝕩? a‿b←0‿3⊏𝕩 ⋄ {b¨⌾((a=𝕩)⊸/)𝕩};
  "bksp": (1=≠)◶⟨¯1⊸↓, "0"⟩;
  !𝕩
}∘{'['⊸∾⁼∾⟜']'⁼𝕩}¨ ' 'Split ⊑l

# •Show fs
•Show +´⍷•ParseFloat¨ (F←⥊fs{𝕎𝕩}⌜⊢)⍟3 ⋈"0"

# original solve just printing results:
# •Show ≠{•Show∘{+´•ParseFloat¨𝕩}⊸⊢ ⍷𝕩∾(4≥≠¨)⊸/ F𝕩}⍟20 ⋈"0"

•Show +´•ParseFloat¨{⍷𝕩∾(4≥≠¨)⊸/ F𝕩}_fx_≢ ⋈"0"
