#!/usr/bin/env bqn
⟨SMT, RB, B10, Num, Repr, LCM, GCD, Ints, SInts, Split, SplitF, Indices, ReIndex, MDSlash, MDSlashI, Unjoin, Count, _fx_, _fi_, _underSelect_, Select, Tr, TW, _memo, Input⟩ ← •Import "../../utils/utils.bqn"
l ← •Parsefloat¨•FLines 2026‿1 Input •args

•Show ×´(⍷l)⊏˜3↑⍒/⁼i←⊐l
{•Show ×´(⍷l)⊏˜3↑⍋/⁼i←⊐l}
