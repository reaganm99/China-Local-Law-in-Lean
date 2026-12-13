import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第八条（节选）　各专门委员会每届任期同市人民代表大会任期相同，履行职责到下届人民代表大会产生新的专门委员会为止。
明示任期相同时段核对
-/
def check_64dc60b689b6_8 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_64dc60b689b6_8 (s t l r : Nat) : check_64dc60b689b6_8 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_64dc60b689b6_8]
example : check_64dc60b689b6_8 2 7 2 7 = true := rfl
example : check_64dc60b689b6_8 3 8 2 7 = false := rfl
example : check_64dc60b689b6_8 2 6 2 7 = false := rfl

end LocalLaw.Supplement
