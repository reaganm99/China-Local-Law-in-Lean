import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十八条（节选）　每次选举所投的票数多于投票人数的无效，等于或者少于投票人数的有效。
投出票数与投票人数的上界
-/
def check_1e09e07284c3_48 (ballots voters : Nat) : Bool := decide (ballots ≤ voters)
theorem rule_1e09e07284c3_48 (ballots voters : Nat) : check_1e09e07284c3_48 ballots voters = true ↔ ¬ (voters < ballots) := by
  simp only [check_1e09e07284c3_48, decide_eq_true_eq]
  omega
example : check_1e09e07284c3_48 4 5 = true := rfl
example : check_1e09e07284c3_48 5 5 = true := rfl
example : check_1e09e07284c3_48 6 5 = false := rfl

end LocalLaw.Supplement
