#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
seed‿start‿len ← •ParseFloat¨⌾(1⊸↓) {𝕩↓˜2+⊑𝕩⊐':'}¨ •FLines 2026‿8 Input •args

GetFar ← {𝕊:
  k ← ⌊1+2÷˜¯1+√1+8× 𝕩-↩≠seed
  GetAny ((¯2+2×k)-𝕩) + 2÷˜k×k-1
}
GetAny ← {𝕊:
  m ← 𝕩≥≠seed
  (⍋⍋m) ⊏ ∾ ⊏⟜seed⌾⊑ GetFar¨⌾(1⊸↓) m⊔𝕩
}
•Show¨ <˘ GetAny⌾⥊ ¯1‿99999999999999 +⌜ (↕len)+start
