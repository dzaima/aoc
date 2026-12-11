#!/usr/bin/env bqn
⟨Split, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •FLines 2026‿11 Input •args

Parse ← {
  words ← ' ' Split 𝕩
  op ← {
    "acc"‿"+"‿n: 0 ⋈ •ParseFloat n;
    n‿"-"‿"acc": 1 ⋈ •ParseFloat n
  } 3↑words
  cond ← {
    ⟨⟩: 0;
    "if"‿"acc"‿"<"‿n: 0 ⋈ •ParseFloat n;
    "if"‿"acc"‿">"‿n: 1 ⋈ •ParseFloat n
  } 3↓words
  op‿cond
} "acc = "⊸∾⁼

ps ← Parse¨ l

# part 1
EvalCond ← =∘⊢◶⟨1, ⊑∘⊢◶⟨<⟜(1⊸⊑), >⟜(1⊸⊑)⟩⟩
# EvalCond ← {𝕨𝕊0: 1; 𝕨𝕊kind‿cap: 𝕨 kind◶<‿> cap} # less-fancy version
•Show 2026 {⟨op‿arg, cond⟩ 𝕊 𝕩: arg op◶+‿-⍟(𝕩 EvalCond cond) 𝕩}´⌽ ps



OpInv ← {op‿arg 𝕊 𝕩: op◶⟨arg⊸+⁼, ⌽(arg+1)⊸-⁼⟩ 𝕩}

Step ← { # parseElt Step ⟨intervalStarts, intervalEndsExcl⟩: return invervals that could precede the op 𝕨 with the result 𝕩
  ⟨op, 0⟩𝕊𝕩: op OpInv 𝕩; # instrs without if
  ⟨op, dir‿cap⟩𝕊𝕩:     # instrs with if
    is0 ← dir◶⟨cap⊸⌈, (1+cap)⊸⌊⟩ 𝕩          # source intervals if condition is false
    is1 ← dir◶⟨cap⊸⌊, (1+cap)⊸⌈⟩ op OpInv 𝕩 # source intervals if condition is true
    l‿h ← is0 ∾¨ is1 # all intervals
    l‿h (⍋l)⊸⊏¨↩ # sort intervals by their lows
    
    h ⌈`↩ # forward highs to following ones (now both l and h are non-descdending)
    m ← 1⌾⊑ l>»h # mask of intervals which don't overlap the interval before them
    ⟨m/l, (1«m)/h⟩ # remove the internal overlapping interval endpoints, keeping the low of the first one and high of the last
}
vs ← (⋈⟜(1⊸+) ⋈2026) Step´ ps
•Show +´ -˜´ vs