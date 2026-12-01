#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
l ← •Parsefloat¨ •FLines 2026‿1 Input •args

•Show¨ ×´¨ ⊏⟜(⍷l)¨ 3 (-⊸↑⋈↑) ⍋/⁼⊐l
# •Show¨×˝(3↑⍉⌽⊸≍⍋/⁼⊐l)⊏⍷l # shorter version
