import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十七条（节选）　选举村民委员会，有选举权的村民过半数投票，选举有效。
过半数参选条件
-/
def check_86caae73d734_27 (voters electorate : Nat) : Bool := decide (2 * voters > electorate)
theorem rule_86caae73d734_27 (voters electorate : Nat) : check_86caae73d734_27 voters electorate = true ↔ ¬ (voters * 2 ≤ electorate) := by
  simp only [check_86caae73d734_27, decide_eq_true_eq]
  omega
example : check_86caae73d734_27 4 8 = false := rfl
example : check_86caae73d734_27 5 8 = true := rfl
example : check_86caae73d734_27 4 7 = true := rfl
example : check_86caae73d734_27 3 7 = false := rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十八条（节选）　投票选举的每一个选票所选人数，等于或者少于应选人数的选票有效，多于应选人数的选票无效。
单张选票人选与应选名额的上界
-/
def check_86caae73d734_28 (choices seats : Nat) : Bool := decide (choices ≤ seats)
theorem rule_86caae73d734_28 (choices seats : Nat) : check_86caae73d734_28 choices seats = true ↔ ¬ (seats < choices) := by
  simp only [check_86caae73d734_28, decide_eq_true_eq]
  omega
example : check_86caae73d734_28 4 5 = true := rfl
example : check_86caae73d734_28 5 5 = true := rfl
example : check_86caae73d734_28 6 5 = false := rfl

end LocalLaw.Supplement
