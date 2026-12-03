#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
raw ← •FBytes 2026‿1 Input •args

w ← ⊑raw⊐@+10 # length of the first line of input
l ← +´ (⌽10⋆↕w) × <˘ ¯1↓ ⍉ '0'-˜ ⟨↑, 1+w⟩⥊raw # parse assuming all lines are the same length (i.e. input is an n-by-(w+1) character matrix)

c ← ⊒ l # occurrence count: for each number, how many of the same number preceded this one

n ← /⁼ c # histogram of occurrences: n'th element being x means that there are x numbers with at least n occurrences

# assuming 𝕩 is exactly on an occurrence count boundary, get the top 𝕩 distinct numbers in terms of occurrence count
F ← {l/˜ c= ⊑1⊐˜ n=𝕩} # get when occurrence count counts go down to 𝕩 occurrences per number, and filter to that'th occurrence of each number

•Show ×´ F 3 # part 1: top 3

u ← (0=c)/l # ⍷l but reusing the computation already done by c
z ← F ¯3+≠u # top ¯3+≠u numbers
•Show ×´ u/˜ ¬u∊z # part 2: complement of z in u
