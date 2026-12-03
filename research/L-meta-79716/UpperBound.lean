import PEqualNP.Defs

namespace OpenGoatResearch79716
open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity

def witness : Circuit :=
  ⟨[⟨.and, [0, 3]⟩,
    ⟨.and, [1, 5]⟩,
    ⟨.and, [2, 4]⟩,
    ⟨.or, [6, 7]⟩,
    ⟨.or, [8, 9]⟩,
    ⟨.or, [0, 2]⟩,
    ⟨.or, [2, 4]⟩,
    ⟨.and, [3, 5]⟩,
    ⟨.or, [0, 13]⟩,
    ⟨.or, [1, 13]⟩,
    ⟨.and, [12, 14]⟩,
    ⟨.and, [11, 15]⟩,
    ⟨.or, [16, 17]⟩,
    ⟨.and, [10, 18]⟩], 19⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem upper_bound : HasCircuitSize 6
    (fun x : Fin 6 → Bool => (18368189228885518336 : ℕ).testBit (tableIndex x)) 14 := by
  refine ⟨witness, ?_, by decide +kernel, by decide +kernel⟩
  intro gate used
  simp only [witness, List.mem_cons, List.not_mem_nil, or_false] at used
  rcases used with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp

end OpenGoatResearch79716
