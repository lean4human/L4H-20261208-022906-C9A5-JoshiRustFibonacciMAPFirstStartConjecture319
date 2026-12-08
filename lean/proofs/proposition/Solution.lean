-- trureturing-ref: ae730907a652f2aa2eabd563a82c9a38e038b9d3
import Target
import D5.S1.Words.FibonacciMapFirstStart

private theorem fibonacciWord_eq (j : ℕ) :
    FibonacciMAP.fibonacciWord j = D5.S1.Words.goldenWord j := by
  rw [← D5.S1.Words.Mechanical.lowerMechanicalWord_golden j]
  simp only [FibonacciMAP.fibonacciWord, D5.S1.Words.Mechanical.lowerMechanicalWord,
    D5.S1.Words.Mechanical.lowerMechanicalLetter, D5.S1.Words.goldenMechanicalSlope, zero_add]

private theorem maximumLength_eq (d : ℕ) :
    FibonacciMAP.maximumLength d = D5.S1.Words.goldenMAPMaximum d := by
  simp only [FibonacciMAP.maximumLength, D5.S1.Words.goldenMAPMaximum, fibonacciWord_eq]

private theorem firstStart_eq (d : ℕ) :
    FibonacciMAP.firstStart d = D5.S1.Words.FibonacciMapFirstStart.goldenMAPFirstStart d := by
  simp only [FibonacciMAP.firstStart, D5.S1.Words.FibonacciMapFirstStart.goldenMAPFirstStart,
    maximumLength_eq, fibonacciWord_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [firstStart_eq] using D5.S1.Words.FibonacciMapFirstStart.result n hn
