#!/usr/bin/env bqn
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

⟨NewREPL⟩ ← SMT "z3"‿"cvc5"
r ← NewREPL@
f ← r.Exec "{ tgt 𝕊 n‿exacts‿betweens0‿offsets0:
  vars ← $n⥊<2⥊real
  Sat ⟨
    true ∧´ {v‿c: ∧´ c=v⊑vars}¨ exacts
    true ∧´ {a‿b‿c: ∧´ (2×a)=b+c}∘(⊏⟜vars)¨ betweens0
    true ∧´ {a‿o‿b: ∧´ (a⊑vars) = o+b⊑vars}¨ offsets0
  ⟩
  FindToBQN¨¨ tgt ⊏ vars
}"

•Out¨ (⊣∾','∾⊢)○•Repr´¨ (n2i.Get¨ "SHOVEL"‿"X") F n‿exacts‿betweens0‿offsets0
