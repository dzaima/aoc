#!/usr/bin/env bqn
{
  exp ⇐ ⟨
    ⟨ "1", 30294000‿280858760⟩
  ⟩
  
  path ⇐ •path
  args ⇐ •args
  fast ⇐ ⟨⟩
  all  ⇐ fast∾ ⊑¨ exp
  most ⇐ all
  orig ⇐ ∾⟜"_orig"¨ ⊑¨ exp
} •Import "../../utils/test.bqn"
