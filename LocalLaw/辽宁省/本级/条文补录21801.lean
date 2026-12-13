import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十七条（节选）　每次选举所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。
投出票数与投票人数的上界
-/
def check_d2e74a1f21c2_37 (ballots voters : Nat) : Bool := decide (ballots ≤ voters)
theorem rule_d2e74a1f21c2_37 (ballots voters : Nat) : check_d2e74a1f21c2_37 ballots voters = true ↔ ¬ (voters < ballots) := by
  simp only [check_d2e74a1f21c2_37, decide_eq_true_eq]
  omega
example : check_d2e74a1f21c2_37 4 5 = true := rfl
example : check_d2e74a1f21c2_37 5 5 = true := rfl
example : check_d2e74a1f21c2_37 6 5 = false := rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十五条（节选）　居民委员会成员候选人获得参加选举的居民过半数的选票始得当选；
过半数赞成条件
-/
def check_db8fea1af39f_25 (ayes baseCount : Nat) : Bool := decide (2 * ayes > baseCount)
theorem rule_db8fea1af39f_25 (ayes baseCount : Nat) : check_db8fea1af39f_25 ayes baseCount = true ↔ ¬ (ayes * 2 ≤ baseCount) := by
  simp only [check_db8fea1af39f_25, decide_eq_true_eq]
  omega
example : check_db8fea1af39f_25 4 8 = false := rfl
example : check_db8fea1af39f_25 5 8 = true := rfl
example : check_db8fea1af39f_25 4 7 = true := rfl
example : check_db8fea1af39f_25 3 7 = false := rfl

end LocalLaw.Supplement
