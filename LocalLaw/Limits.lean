import Std

namespace LocalLaw.Limits

/-- 参数以所引条文的同一单位给出，不换算年、月、日或工作日。 -/
def floorMet (n x : Nat) : Bool := decide (n ≤ x)
def ceilingMet (n x : Nat) : Bool := decide (x ≤ n)
def younger (n x : Nat) : Bool := decide (x < n)
def leadDifference (n x : Nat) : Int := (x : Int) - n

theorem floor_gap (n x : Nat) : floorMet n x = true ↔ n - x = 0 := by
  simp only [floorMet, decide_eq_true_eq]
  omega

theorem ceiling_excess (n x : Nat) : ceilingMet n x = true ↔ x - n = 0 := by
  simp only [ceilingMet, decide_eq_true_eq]
  omega

theorem younger_gap (n x : Nat) : younger n x = true ↔ 0 < n - x := by
  simp only [younger, decide_eq_true_eq]
  omega

theorem lead_exact (n x : Nat) : leadDifference n x = 0 ↔ x = n := by
  unfold leadDifference
  omega

/-- 单独核对人数或比例。总量必须为正，所计份额不能超过总量。 -/
def moreThanHalf (total yes : Nat) : Bool := decide (yes ≤ total ∧ total < 2 * yes)
def fractionMin (num den total part : Nat) : Bool :=
  decide (0 < total ∧ part ≤ total ∧ num * total ≤ den * part)
def fractionMax (num den total part : Nat) : Bool :=
  decide (0 < total ∧ part ≤ total ∧ den * part ≤ num * total)

theorem majority_floor (t y : Nat) :
    moreThanHalf t y = true ↔ y ≤ t ∧ t / 2 + 1 ≤ y := by
  simp only [moreThanHalf, decide_eq_true_eq]
  omega

theorem fraction_min_gap (n d t x : Nat) :
    fractionMin n d t x = true ↔ 0 < t ∧ x ≤ t ∧ n * t - d * x = 0 := by
  simp only [fractionMin, decide_eq_true_eq, Nat.sub_eq_zero_iff_le]

theorem fraction_max_excess (n d t x : Nat) :
    fractionMax n d t x = true ↔ 0 < t ∧ x ≤ t ∧ d * x - n * t = 0 := by
  simp only [fractionMax, decide_eq_true_eq, Nat.sub_eq_zero_iff_le]

/-- 输入已选的正数基数与罚款金额，统一用分。 -/
def scaledBand (lo hi base paid : Nat) : Bool :=
  decide (0 < base ∧ lo * base ≤ paid ∧ paid ≤ hi * base)

theorem scaled_offset (lo hi b x : Nat) (h : lo ≤ hi) :
    scaledBand lo hi b x = true ↔
      0 < b ∧ lo * b ≤ x ∧ x - lo * b ≤ (hi - lo) * b := by
  have h' := Nat.mul_le_mul_right b h
  simp only [scaledBand, decide_eq_true_eq, Nat.sub_mul]
  omega

end LocalLaw.Limits
