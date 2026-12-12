import Std

/-!
《徐州市集中供热条例》 · 2025年6月27日修订，2025年7月30日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202508/t20250805_1191906.shtml

第24条全条　已具备供热条件的小区，用热户数达到总户数的 40% 时企业应当供热。未达到的，供用热双方依法协商一致后可以供热。

假定住宅小区具备供热条件。总户数须为正，用热户数不得超过总户数。
协商一致指供用热双方已依法达成一致。undetermined 仅表示本条没有直接给出结论。
-/

namespace LocalLaw.«江苏省».«徐州市».«集中供热»

/- 原文 · 第二十四条（全文）
第二十四条　已具备供热条件的住宅小区，用热户数达到小区总户数百分之四十以上的，供热企业应当供热。未达到上述标准的，由供用热双方依法协商达成一致后，可以供热。
-/
inductive Result where
  | must | may | undetermined | invalid
  deriving DecidableEq, Repr

def classify (total users : Nat) (agreed : Bool) : Result :=
  if total = 0 ∨ total < users then .invalid
  else if 40 * total ≤ 100 * users then .must
  else if agreed then .may else .undetermined

theorem must_iff (total users : Nat) (agreed : Bool)
    (ht : 0 < total) (hu : users ≤ total) :
    classify total users agreed = .must ↔ (2 * total + 4) / 5 ≤ users := by
  unfold classify
  rw [if_neg (by omega)]
  split
  · simp <;> omega
  · cases agreed <;> simp <;> omega

example : classify 100 40 false = .must := by decide
example : classify 101 40 true = .may ∧ classify 101 40 false = .undetermined := by decide
example : classify 101 41 false = .must ∧ classify 0 0 true = .invalid := by decide

end LocalLaw.«江苏省».«徐州市».«集中供热»
