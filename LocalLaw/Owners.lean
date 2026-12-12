import LocalLaw.Limits

namespace LocalLaw.Owners
open LocalLaw.Limits

/-- 分别记录整个范围、参与者、同意者的人数和专有部分面积。面积使用相同的整数单位。 -/
structure Count where
  people : Nat
  area : Nat

/-- 参与比例的分母是整个表决范围。 -/
def participation (allOwners voters : Count) : Bool :=
  fractionMin 2 3 allOwners.people voters.people &&
  fractionMin 2 3 allOwners.area voters.area

/-- 同意比例以参与者为分母。适用档次由条文所涉事项决定，须另行确定。 -/
def agreement (special : Bool) (voters yes : Count) : Bool :=
  if special then
    fractionMin 3 4 voters.people yes.people && fractionMin 3 4 voters.area yes.area
  else
    moreThanHalf voters.people yes.people && moreThanHalf voters.area yes.area

def meets (special : Bool) (allOwners voters yes : Count) : Bool :=
  participation allOwners voters && agreement special voters yes

/-- 达到四分之三的有效份额也严格超过一半。 -/
theorem strict_half_of_three_quarters (x y : Nat) (h : fractionMin 3 4 x y = true) :
    moreThanHalf x y = true := by
  simp only [fractionMin, moreThanHalf, decide_eq_true_eq] at *
  omega

theorem weaker (a v y : Count) (h : meets true a v y = true) :
    meets false a v y = true := by
  simp only [meets, agreement, if_true, Bool.and_eq_true] at h
  change (participation a v && (moreThanHalf v.people y.people && moreThanHalf v.area y.area)) = true
  simp only [Bool.and_eq_true]
  exact ⟨h.1,
    ⟨strict_half_of_three_quarters _ _ h.2.1, strict_half_of_three_quarters _ _ h.2.2⟩⟩

theorem minimum_turnout (s : Bool) (a v y : Count) (h : meets s a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area := by
  simp only [meets, participation, fractionMin, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.2.2, h.1.2.2.2⟩

end LocalLaw.Owners
