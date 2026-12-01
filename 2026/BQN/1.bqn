#!/usr/bin/env bqn
⟨Input⟩ ← •Import "../../utils/utils.bqn"
l ← •Parsefloat¨ •FLines 2026‿1 Input •args

c ← /⁼⊐l
•Show¨ ×´¨ ⊏⟜(⍷l)¨ 3 (-⊸↑⋈↑) ⍋c
