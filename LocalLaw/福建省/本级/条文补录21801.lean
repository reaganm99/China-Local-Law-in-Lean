import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十二条（节选）　每一选票所选的人数，多于规定应选代表人数的作废，等于或者少于规定应选代表人数的有效。
单张选票人选与应选名额的上界
-/
def check_27c48bbf3fdd_42 (choices seats : Nat) : Bool := decide (choices ≤ seats)
theorem rule_27c48bbf3fdd_42 (choices seats : Nat) : check_27c48bbf3fdd_42 choices seats = true ↔ ¬ (seats < choices) := by
  simp only [check_27c48bbf3fdd_42, decide_eq_true_eq]
  omega
example : check_27c48bbf3fdd_42 4 5 = true := rfl
example : check_27c48bbf3fdd_42 5 5 = true := rfl
example : check_27c48bbf3fdd_42 6 5 = false := rfl

end LocalLaw.Supplement
