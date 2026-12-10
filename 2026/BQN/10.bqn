#!/usr/bin/env bqn
⟨SplitF, _fx_, Input⟩ ← •Import "../../utils/utils.bqn"
regions ← >¨ ⟨⟩SplitF •FLines 2026‿10 Input •args

Dist ← { 𝕊:
  m ⇐ 𝕩
  n ⇐ ≠⥊𝕩
  w‿s‿e ⇐ 𝕩⊸=¨ "#@S" ⋄ nw⇐¬w
  d ⇐ {nw∧𝕩⌈´¯1+⟨»𝕩,«˘𝕩,«𝕩,»˘𝕩⟩}_fx_≢ e×n
}
rstat ← Dist¨ regions
•Show ×´ {+´𝕩.n-𝕩.s/○⥊𝕩.d}¨ rstat # part 1

P2 ← {
  dist ← 𝕩.n - 𝕩.d
  id ← {(1+↕∘≠)⌾(𝕩/○⥊⊢) 𝕩} ¬𝕩.w
  di ← 0∾ ⋈⁼¨ (⥊id-1)⊔↕𝕩.n # id → index in deshaped map
  idDist ← di⊏⥊dist
  dirs ← (di⊏⥊)¨ {(id×0⊸=)⊸+ 𝕏id}¨ ⟨«, », «˘, »˘⟩
  ys‿xs ← (1⊑≢𝕩.m) (⌊∘÷˜⋈|) di
  
  BestLeft ← ⌈´ ⊏⟜idDist
  eid ← 𝕩.e /○⥊ id
  init ← 𝕩.s /○⥊ id
  bestCurr ← BestLeft init # current best known possible final result
  byBestLeft ← ⟨bestCurr⟩ ⊔ ⟨init⟩ # configurations left to search with best-case bestCurr time, grouped by how near they are to the end
  next1 ← ⟨⟩
  next2 ← ⟨⟩
  
  done ← •HashMap˜ ⟨⟩
  Next ← {𝕊:
    ×≠best ← /0≠≠¨byBestLeft?
      best ⊑↩
      os ← best⊑byBestLeft
      byBestLeft ⟨⟩⌾(best⊸⊑) ↩
      os (¬done.Has¨)⊸/ ↩
      ns ← (>os)⊸⊏¨ dirs
      
      ·←{
        ∨´ ∨´¨ eid⊸≡˘¨ ns? 0;
        done.Set⟜0¨ os
        nls ← ⌈˝˘ (∾ns) ⊏ idDist
        opts‿n1‿n2 ← (3∾˜nls-best-1) ⊔ <˘∾ns
        next1‿next2∾¨↩ n1‿n2
        byBestLeft ∾⟜opts⌾((best-1)⊸⊑)↩
        1
      }
    ;
      bestCurr+↩ 1
      byBestLeft ↩ BestLeft¨⊸⊔ {𝕊b: ¬done.Has b}¨⊸/ ⍷next1 # the ⍷ here is the only place doing any deduplication
      next1 ↩ next2
      next2 ↩ ⟨⟩
      1
  }
  Next•_while_⊢ 1
  bestCurr
}
•Show ×´ P2¨ rstat
