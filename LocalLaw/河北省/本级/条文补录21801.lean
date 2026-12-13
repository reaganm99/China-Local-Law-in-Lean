import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十八条（节选）　乡镇人民代表大会代表任期与本级人民代表大会任期相同。
明示任期相同时段核对
-/
def check_adb475454362_28 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_adb475454362_28 (s t l r : Nat) : check_adb475454362_28 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_adb475454362_28]
example : check_adb475454362_28 2 7 2 7 = true := rfl
example : check_adb475454362_28 3 8 2 7 = false := rfl
example : check_adb475454362_28 2 6 2 7 = false := rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十条（节选）　每次选举所投的票数，多于投票人数的无效，等于或少于投票人数的有效。
投出票数与投票人数的上界
-/
def check_8cc259167bfe_40 (ballots voters : Nat) : Bool := decide (ballots ≤ voters)
theorem rule_8cc259167bfe_40 (ballots voters : Nat) : check_8cc259167bfe_40 ballots voters = true ↔ ¬ (voters < ballots) := by
  simp only [check_8cc259167bfe_40, decide_eq_true_eq]
  omega
example : check_8cc259167bfe_40 4 5 = true := rfl
example : check_8cc259167bfe_40 5 5 = true := rfl
example : check_8cc259167bfe_40 6 5 = false := rfl

end LocalLaw.Supplement
