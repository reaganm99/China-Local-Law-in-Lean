import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第六条（节选）　乡镇人民代表大会设专职主席一人，设副主席一人至二人，由本级人民代表大会从代表中选出，任期同本级人民代表大会每届任期相同。
明示任期相同时段核对
-/
def check_a5e50f10c443_6 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_a5e50f10c443_6 (s t l r : Nat) : check_a5e50f10c443_6 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_a5e50f10c443_6]
example : check_a5e50f10c443_6 2 7 2 7 = true := rfl
example : check_a5e50f10c443_6 3 8 2 7 = false := rfl
example : check_a5e50f10c443_6 2 6 2 7 = false := rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二十六条（节选）　乡镇人民代表大会代表任期与本级人民代表大会任期相同，即从本届人民代表大会第一次会议开始到下届本级人民代表大会举行第一次会议为止。
明示任期相同时段核对
-/
def check_a5e50f10c443_26 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_a5e50f10c443_26 (s t l r : Nat) : check_a5e50f10c443_26 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_a5e50f10c443_26]
example : check_a5e50f10c443_26 2 7 2 7 = true := rfl
example : check_a5e50f10c443_26 3 8 2 7 = false := rfl
example : check_a5e50f10c443_26 2 6 2 7 = false := rfl

end LocalLaw.Supplement
