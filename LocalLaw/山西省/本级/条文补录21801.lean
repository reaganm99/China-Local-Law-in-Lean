import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十八条（节选）　常务委员会表决人事任免案，采用无记名方式，以常务委员会全体组成人员的过半数赞成通过。
过半数赞成条件
-/
def check_8e9e37f1adf5_18 (ayes baseCount : Nat) : Bool := decide (2 * ayes > baseCount)
theorem rule_8e9e37f1adf5_18 (ayes baseCount : Nat) : check_8e9e37f1adf5_18 ayes baseCount = true ↔ ¬ (ayes * 2 ≤ baseCount) := by
  simp only [check_8e9e37f1adf5_18, decide_eq_true_eq]
  omega
example : check_8e9e37f1adf5_18 4 8 = false := rfl
example : check_8e9e37f1adf5_18 5 8 = true := rfl
example : check_8e9e37f1adf5_18 4 7 = true := rfl
example : check_8e9e37f1adf5_18 3 7 = false := rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十七条（节选）　每次选举所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。
投出票数与投票人数的上界
-/
def check_4d4f4eb0ccae_47 (ballots voters : Nat) : Bool := decide (ballots ≤ voters)
theorem rule_4d4f4eb0ccae_47 (ballots voters : Nat) : check_4d4f4eb0ccae_47 ballots voters = true ↔ ¬ (voters < ballots) := by
  simp only [check_4d4f4eb0ccae_47, decide_eq_true_eq]
  omega
example : check_4d4f4eb0ccae_47 4 5 = true := rfl
example : check_4d4f4eb0ccae_47 5 5 = true := rfl
example : check_4d4f4eb0ccae_47 6 5 = false := rfl

end LocalLaw.Supplement
