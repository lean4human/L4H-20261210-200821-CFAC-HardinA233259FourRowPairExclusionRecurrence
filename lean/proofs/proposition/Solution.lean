-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip

theorem wishpool_solution : wishpool_target_prop := by
  have hcount (n : ℕ) :
      HardinA233259Target.a n =
        D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip.a n := by
    unfold HardinA233259Target.a D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip.a
    apply congrArg Finset.card
    apply Finset.ext
    intro A
    simp only [Finset.mem_filter, Finset.mem_univ, true_and,
      HardinA233259Target.Legal, D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip.Legal,
      HardinA233259Target.normal,
      D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233177Ladder.normal]
  unfold wishpool_target_prop
  intro n
  simpa only [hcount] using D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233259Strip.result n
