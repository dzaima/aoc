#!/usr/bin/env bqn
⟨Split, _fx_, Input⟩ ← •Import "../../utils/utils.bqn"
l ← 1↓¨ ¯1↓¨ ' 'Split •FChars 2026‿5 Input •args

ol ← 1↓8⋆↕7 # octal length change boundaries, up to the max input of 99999
ops ← ⌽¨ 1↓↑8⋆↕6

fs ← { # ⟨ioKind, Valid, Fn⟩; ioKind: 2:num→num; 1:num→str; 0:str→str
  ∧´(𝕩≤'9')∧𝕩≥'0'? ⟨2, <⟜(1e4÷p←10⋆≠𝕩), (•ParseFloat 𝕩)+p×⊢⟩;
  '*'=⊑𝕩?          ⟨2, ≤⟜(⌊9999÷n←•ParseFloat 1↓𝕩), n⊸×⟩;
  '/'=⊑𝕩?          ⟨2, 1,  ⌊ ÷⟜(•ParseFloat 1↓𝕩)⟩;
  "bksp":          ⟨2, 1,  ⌊ ÷⟜10⟩;
  "oct":           ⟨1, <⟜4096, {𝕩 ('0'+8|⌊∘÷) ops ⊏˜ ol⍋ 𝕩}⟩;
  a‿'-'‿'>'‿b:
    ! (4=≠𝕩) ∧ '0'≠⊑b
    ⟨0, 1, ⊢ + (b-a) × (a=⊢)⟩
}¨ l

m ← 1e4⥊0

Step ← { 𝕊 strs‿nums:
  rs0‿rn0 ← ∾¨ ⊔´ <˘⍉> { # ⟨returnsNums, results⟩
    0‿OK‿F: ⟨0, F¨ OK⊸/ strs⟩;
    k‿OK‿F: ⟨2=k, F OK⊸/ nums⟩
  }¨ fs
  rs‿rn ← ⟨rs0∾•Repr¨rn0, (•ParseFloat¨rs0)∾rn0⟩
  rs‿rn ((∊rn) ∧ ¬rn⊏m)⊸/¨↩
  m 1¨⌾(rn⊸⊏)↩
  rs‿rn
}

st ← ⟨⟨"0"⟩, ⋈0⟩
st Step⍟3↩
•Show +´/m
Step•_while_{×≠1⊑𝕩} st
•Show +´/m