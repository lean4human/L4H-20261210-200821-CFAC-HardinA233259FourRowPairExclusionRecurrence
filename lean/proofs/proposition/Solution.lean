-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip

open D5.S3.Combinatorics.TraceAvoidingArrays

theorem wishpool_solution : wishpool_target_prop := by
  have hcount (n : ℕ) : HardinA233259Target.a n = HardinA233259Strip.a n := by
    have hlegal (A : Fin 4 × Fin n → Fin 6) :
        HardinA233259Target.Legal A ↔ HardinA233259Strip.Legal A := by
      unfold HardinA233259Target.Legal HardinA233259Strip.Legal
      unfold HardinA233259Target.normal HardinA233177Ladder.normal
      exact Iff.rfl
    unfold HardinA233259Target.a HardinA233259Strip.a
    apply congrArg Finset.card
    apply Finset.ext
    intro A
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using hlegal A
  unfold wishpool_target_prop
  intro n
  simpa only [hcount] using HardinA233259Strip.result n
