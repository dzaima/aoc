#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •FLines 2026‿11 Input •args
# l ¯8⊸↑↩
F ← {
  v ← ' 'Split 𝕩
  f0 ← {
    "acc"‿"+"‿n: +⟜(•ParseFloat n);
    n‿"-"‿"acc": (•ParseFloat n)⊸-;
    !𝕩
  } 3↑v
  cond ← {
    ⟨⟩: {𝕗};
    "if"‿"acc"‿"<"‿n: v←•ParseFloat n ⋄ {𝔽⍟(<⟜v)};
    "if"‿"acc"‿">"‿n: v←•ParseFloat n ⋄ {𝔽⍟(>⟜v)};
    !𝕩
  } 3↓v
  f0 _cond
} "acc = "⊸∾⁼
ll ← F¨ l
G ← {𝕩{𝕎𝕩}´⌽ ll}
•Show G 2026
# •Show /2026=G¨ ↕202600

Parse ← {
  v ← ' 'Split 𝕩
  op ← {
    "acc"‿"+"‿n: ⟨0, •ParseFloat n⟩;
    n‿"-"‿"acc": ⟨1, •ParseFloat n⟩
  } 3↑v
  cond ← {
    ⟨⟩: 0;
    "if"‿"acc"‿"<"‿n: 0⋈•ParseFloat n;
    "if"‿"acc"‿">"‿n: 1⋈•ParseFloat n
  } 3↓v
  op‿cond
} "acc = "⊸∾⁼
ps ← Parse¨ l

ApplyIntervalInv ← {op‿arg 𝕊 𝕩: op◶⟨arg⊸+⁼, ⌽(arg+1)⊸-⁼⟩ 𝕩}

Step ← {
  ⟨op, 0⟩𝕊𝕩: op ApplyIntervalInv 𝕩;
  ⟨op, d‿v⟩𝕊𝕩:
    # In ← d◶⟨<⟜v, >⟜v⟩
    # •Show d‿v
    noOp ← d◶⟨v⊸⌈, (1+v)⊸⌊⟩ 𝕩
    yeOp ← d◶⟨v⊸⌊, (1+v)⊸⌈⟩ op ApplyIntervalInv 𝕩
    # •Show "n"∾noOp
    # •Show "y"∾yeOp
    is ← noOp ∾¨ yeOp
    l‿h ← (⍋⊑is)⊸⊏¨ is
    # •Show •internal.Info l
    ZZ ← {𝕊: ∧∾l+↕¨h-l}
    # l ⌈`↩
    
    # •Out 99⥊'-'
    # # h ↩ l⌈ h⌊»h
    l‿h {<˘⍉∘‿2⥊ ⌈`⥊≍˘´𝕩}↩
    l‿h (<≠´)⊸(/¨)↩
    
    # •Show zz0←ZZ@
    # •Show ⍉>l‿h
    m←1∾1∾˜¬2/¯1↓ («l)=h
    # •Show "m"‿m
    l‿h {<˘⍉∘‿2⥊m/⥊≍˘´𝕩}↩
    # •Show ⍉>l‿h
    # !zz0≡•Show ZZ@
    
    # •Show ⟨≠l, (+´÷≠) h-l⟩
    # •Show ⍉>l‿h
    # •Show ∧∾l+↕¨h-l
    # ne ← 1⌾⊑ (»h) ≠ l
    # •Show [l,h,ne]
    # •Show ∘‿2⥊ (2/1↓ne) / ⥊ l≍˘h
    # ! 10≥≠l
    # l‿h
    l‿h
}
vs ← (⋈⟜(1⊸+) ⋈2026) Step´ ps
•Show +´ -˜´ vs
# •Show ∧⍉>vs
# •Show ∧⊑vs
# •Show (⋈⟜(1⊸+) ⋈2026) Step´ ¯1↑ps

# Stepb ← { ⟨opv‿opa, cond⟩ 𝕊 v0:
#   v1 ← opv◶⟨opa⊸+, opa⊸-⟩ v0
#   {
#     0: v1;
#     d‿cap:
#       ok ← v0 d◶⟨<, >⟩ cap
#       •Show v1‿cap
#       ok⊑v0‿v1
#   } cond
# }


# •Show {(𝕩+⌊¯18695276876726) Stepb´⌽ ps}¨ ↕10

# F ← {
#   v ← ' 'Split 𝕩
#   f0 ← {
#     "acc"‿"+"‿n: +⟜(•ParseFloat n);
#     n‿"-"‿"acc": (•ParseFloat n)⊸-;
#     !𝕩
#   } 3↑v
#   cond ← {
#     ⟨⟩: {𝕗};
#     "if"‿"acc"‿"<"‿n: v←•ParseFloat n ⋄ {∾·𝔽⌾⊑(≥⟜v)⊸⊔};
#     "if"‿"acc"‿">"‿n: v←•ParseFloat n ⋄ {∾·𝔽⌾⊑(≤⟜v)⊸⊔};
#     !𝕩
#   } 3↓v
#   f0 _cond
# } "acc = "⊸∾⁼
# ll ← F¨ l
# G ← {𝕩{𝕎𝕩}´⌽ ll}
# •Show G 2026 

# {•Show 𝕩⋈≠/2026=G (𝕩×k)+↕k←100000}¨ 2325+↕100000
# ⟨ 90 0 ⟩
# ⟨ 91 95380 ⟩
# ⟨ 92 100000 ⟩

# •Show G ≥⟜(90×100000)⊸/ 2⋆↕52
# •Show (2026≠G)⊸/ 9104600+↕k←100

# F2 ← {
#   v ← ' 'Split 𝕩
#   f0 ← {
#     "acc"‿"+"‿n: +⟜(•ParseFloat n);
#     n‿"-"‿"acc": (•ParseFloat n)⊸-;
#     !𝕩
#   } 3↑v
#   cond ← {
#     ⟨⟩: {𝕗⁼};
#     "if"‿"acc"‿"<"‿n: v←•ParseFloat n ⋄ {∾ 𝔽⁼⊸{𝕨‿𝕩}⊸((𝔽{𝔽⌾((𝕩<v)⊸/)𝕩}⊸=/⊣)¨)⟜({𝕨‿𝕩}˜)}; # 𝔽⍟(<⟜v)¨
#     "if"‿"acc"‿">"‿n: v←•ParseFloat n ⋄ {∾ 𝔽⁼⊸{𝕨‿𝕩}⊸((𝔽{𝔽⌾((𝕩>v)⊸/)𝕩}⊸=/⊣)¨)⟜({𝕨‿𝕩}˜)}; # 𝔽⍟(>⟜v)¨
#     !𝕩
#   } 3↓v
#   f0 _cond
# } "acc = "⊸∾⁼
# i←0⋄
# •Show "kg"⋈ ≠ •Show∘∧⊸⊢ ⟨2026⟩ {⍷𝕎𝕩}´ F2¨ l
# •Out"."
# •Show i