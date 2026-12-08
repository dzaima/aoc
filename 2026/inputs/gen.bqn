#!/usr/bin/env bqn
# Usage: ./gen.bqn outputFilename [seed (u for random, 1 for default)] [...day-specific args]
# Day number is inferred as the numeric prefix of the filename
MakeRand ← •MakeRand
⟨MDSlash, Repr0⇐Repr⟩ ← •Import "../../utils/utils.bqn"

Join ← {(≠𝕨)↓ ∾ 𝕨⊸∾¨ 𝕩}
Repr ← '-'⌾⊑⍟('¯'=⊑) Repr0

days ← •HashMap˜⟨⟩

_gen ← {𝕩 days.Set 𝕗}

_fxRand ← {p ← 10⋆𝕩-1 ⋄ p + 𝕨 𝕗.Range 9×p} # 𝕩-digit numbers, no leading zeroes

_retryThis ← {𝕨𝔽{𝕨𝔽𝕘}𝕩 •_while_(≡⟜retry) retry} # retry 𝕨𝔽𝕩 until result isn't retry

{ 𝕊r:
  n ← ScaleF 2000
  u ← ⌊n÷4
  k ← 10⊸×•_while_ (<⟜u) 9
  uv ← (k÷9) + u r.Deal k
  r3a‿r3b ← 3⊸-⊸⋈¨ 1+ 2 r.Range 2
  f3 ← 1↓ -⟜» ⌊12÷˜(↕4)× n-6×4
  freqs ← 0∾r3a∾f3∾r3b
  res ← r.Deal∘≠⊸⊏ (/freqs) / uv
  # •Show ⟨n, u, k, ≠res, ≠⍷res⟩
  •Repr¨ res
} _gen 1

{𝕊r:
  n ← ScaleF 950
  k ← r.Range 6
  "roygbv" ⊏˜ ≥⟜k⊸+ n r.Range 5
} _gen 2

{𝕊r:
  n ← ScaleF 141
  m ← n‿n⥊0
  Add ← { o‿w←𝕩
    ! o<w
    py‿px ← p ← 2 r.Range n-w
    m 1¨⌾(⟨p+0‿o, p+o‿w, ⟨py+w-o,px⟩, p+w-0‿o⟩⊸⊑)↩
    @
  }
  Add∘{𝕊: 0⋈ 3+r.Range ¯3+ ⌊n÷2}¨ ↕n×2
  Add∘{𝕊: w←3+r.Range ¯3+ ⌊n÷2 ⋄ ⟨1+r.Range w-1,w⟩}¨ ↕⌊n÷2.5
  m⊏".#"
} _gen 3

{𝕊r:
  {𝕊:
    n ← ScaleF 4000
    ls ← 2 + n r.Range 7
    lt ← +´ls
    
    p2a ← ⌊n × 0.4 + 1e¯2× 0.5-r.Range 0
    all ← lt⥊ p2a r.Range 6
    on ← 1=lt r.Range 3
    v ← on×1+all
    ⟨⟩≡/{∧´ {∧´ ⊑⊸=⍟(×≠) >⟜0⊸/ 𝕩}˘ ⍉↑‿𝕩⥊v}¨ 1+↕p2a-1? # ensure that the intended part 2 solution is indeed the solution
      (/ls) ⊔ v⊏"?roygbv"
    ; retry
  }_retryThis @
} _gen 4

{𝕊r:
  n ← ScaleF 41
  map ← n‿n⥊ r.Deal ×˜n
  anchors ← ⟨
    47‿30
    29‿59
    56‿35
  ⟩
  
  # randomize anchors
  anchors ⌽¨⍟(r.Range 2)↩
  anchors -⌾⊑∘⌽¨⍟(r.Range 4)↩
  
  anchors -⟜(<⌊´)↩
  anchors +↩ <r.Range¨ n - ⌈´anchors # put anchors in random positions
  anchorsSrc ← MDSlash map∊1‿2‿3
  ∧´ ¬anchors ∊ anchorsSrc?
    map {1‿2‿3∾3↑𝕩}⌾((anchors∾anchorsSrc)⊸⊑)↩
    map +↩ (map=0)×345+n×n # replace 0 with 2026
    •Show ⌈´⥊map
    {∾⟨•Repr ⋈⁼⍷⊑¨𝕩, '-', 1↓∾(','∾•Repr)¨ 1⊑¨𝕩⟩}¨ (⊐⊑¨)⊸⊔ r.Range⟜2∘≠⊸(⌽⍟⊣¨) >´¨⊸/ {∾⥊map⋈¨¨ ¯1⊸≠⊸/¨ <⎉1⍉> (¯1(«˘⋈»˘)𝕩) ∾ ¯1¨∘⊏⊸(«⋈»)𝕩} map
  ; retry
}_retryThis _gen 6

{𝕊r:
  len ← ScaleF 16
  •Show ⟨
    "Seed: " ∾ 'a'+8 r.Range 26
    "Password start: " ∾ •Repr 1700 + ¯20+r.Range 40
    "Password length: " ∾ •Repr len
  ⟩
} _gen 8

# {𝕊r:
# } _gen

ScaleD ← !
ScaleF ← !
retry ← {⇐}
{
  args ← •args
  Arg ← {𝕊: (args↓˜↩1) ⊢ (1⌊≠)⊸↑args}
  path ← ⋈⁼ Arg@
  day ← •ParseFloat (∧`('0'⊸≤∧≤⟜'9'))⊸/ •file.Name path
  seed ← ≠◶⟨1, ("u"⊸≡◶⟨•ParseFloat, {𝕊: s←•rand.Range 1e9 ⋄ •Out "Seed: "∾•Repr s ⋄ s}⟩)⊑⟩ Arg@
  ScaleD ↩ Arg⊸{⟨⟩𝕊𝕩: 𝕩; ⟨a⟩𝕊𝕩: •ParseFloat a}
  ScaleF ↩ Arg⊸{⟨⟩𝕊𝕩: 𝕩; ⟨a⟩𝕊𝕩: m←'x'=¯1⊑a ⋄ 𝕩⊸×⍟m •ParseFloat m-⊸↓a}

  f ← days.Get day
  rng ← MakeRand seed
  rn ← 0
  args0 ← args
  res ← {𝕊: args↩args0 ⋄ rn+↩1 ⋄ F rng}•_while_ (retry⊸≡) retry
  path •FLines ⋈⍟(2=•Type∘⊑) <˘⍟(2==) res
  •Out ∾⟨"Wrote ",path,{1≠rn? ∾⟨"; ",•Repr rn, " retries"⟩; ""}⟩
}