#!/usr/bin/env bqn
{
  exp ⇐ ⟨
    ⟨ "1", 30294000‿280858760⟩
    ⟨ "2", 3414‿5695⟩
    ⟨ "3", 317‿1280⟩
    ⟨ "4", 7970‿1589⟩
    ⟨ "6", 1050‿"59,30"⟩
    ⟨ "8", "luulsjuuxesjupuu"‿"xesjuuplxessluup"⟩
  ⟩
  
  path ⇐ •path
  args ⇐ •args
  fast ⇐ ⟨"1_fast"⟩
  all  ⇐ fast∾ ⊑¨ exp
  most ⇐ all
  orig ⇐ ∾⟜"_orig"¨ ⊑¨ exp
} •Import "../../utils/test.bqn"
