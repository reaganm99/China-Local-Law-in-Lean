import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第三条（节选）　乡、民族乡、镇的人民代表大会主席团每届任期同本级人民代表大会的任期相同，它履行职责到下届本级人民代表大会第一次会议选出新的主席团为止。
明示任期相同时段核对
-/
def check_d5ca48b12460_3 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_d5ca48b12460_3 (s t l r : Nat) : check_d5ca48b12460_3 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_d5ca48b12460_3]
example : check_d5ca48b12460_3 2 7 2 7 = true := rfl
example : check_d5ca48b12460_3 3 8 2 7 = false := rfl
example : check_d5ca48b12460_3 2 6 2 7 = false := rfl

end LocalLaw.Supplement
