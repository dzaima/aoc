#!/usr/bin/env bqn
⟨Split, Input⟩ ← •Import "../../utils/utils.bqn"
PN ← •ParseFloat
l ← 1↓¨ ¯1↓¨ ' 'Split •FChars 2026‿5 Input •args

_fmtMany_ ← { base _𝕣_ maxLen: # batch-format a bunch of numbers to a given base, giving a separate character matrix per length
  lcs ← base⋆1+↕maxLen
  pows ← ⌽¨ 1↓↑1»lcs
  {{'0'+base| ⌊ 𝕩 ÷⌜ pows⊑˜⊑lcs⍋⊑𝕩}¨ (×≠¨)⊸/ (lcs⍋𝕩)⊔𝕩}
}
B10 ← 10 _fmtMany_ 4

# possible element kinds:
#  ⟨1, Valid, Fn⟩: num→num transform
#  ⟨0, Valid, Fn⟩: num→str transform
#  ⟨@, Fn⟩:        str→str transform
fs ← {
  ∧´(𝕩≤'9')∧𝕩≥'0'? ⟨1, <⟜(1e4÷p←10⋆≠𝕩), (PN 𝕩)+p×⊢⟩;
  '*'=⊑𝕩? n←PN 1↓𝕩⋄⟨1, ≤⟜(⌊9999÷n),     n⊸×⟩;
  '/'=⊑𝕩?          ⟨1, 1,               ⌊ ÷⟜(PN 1↓𝕩)⟩;
  "bksp":          ⟨1, 1,               ⌊ ÷⟜10⟩;
  "oct":           ⟨0, <⟜4096,          8 _fmtMany_ 4⟩;
  a‿'-'‿'>'‿b:
    ! (4=≠𝕩) ∧ '0'≠⊑b
    ⟨@, (⊢ + (b-a) × a=⊢) (⊢/˜·∨˝˘a⊸=)¨⟩ # filter to inputs that actually have the to-be-replaced digit before replacing
}¨ l

m ← 1e4⥊0 # mask of which numbers have been encountered

# s0 and n0 are the same set of numbers, just in different representations
# s0 is a list of n‿numberLength⥊"1234…", one such matrix per number length
Step ← { 𝕊 s0‿n0:
  # get all the possible results; some buttons prefer giving/taking strings, some numbers
  s1‿n1 ← ∾¨ ⊔´ <˘⍉> { # ⟨returnsNums, results⟩
    ⟨@, F⟩: ⟨0, F s0⟩;
    k‿OK‿F: ⟨k, F OK⊸/ n0⟩
  }¨ fs
  
  n1 ((∊n1) ∧ ¬n1⊏m)⊸/↩ # filter numbers to unique ones that haven't yet been hit
  
  sn‿s2 ← <˘⍉> { # main string result processing
    n ← +⟜(10⊸×)´ ⌽<˘ '0'-˜⍉𝕩 # parse the strings to numbers
    (¬n⊏m)⊸/¨ n‿𝕩 # filter to ones that haven't yet been hit
  }¨ s1
  
  ns ← B10 n1 # convert number results to strings
  
  rn ← n1 ∾ ∾sn # final number list
  rs ← ∾¨ (⊐(1⊑≢)¨)⊸⊔ s2∾ns # final string list
  # rs ⍷¨↩ # not worth it
  
  m 1¨⌾(rn⊸⊏)↩ # mark completed numbers
  rs‿rn
}

st ← ⟨⟨≍"0"⟩, ⋈0⟩ # initial state
st Step⍟3↩
•Show +´/m # part 1
Step•_while_{×≠1⊑𝕩} st
•Show +´/m # part 2
