import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十九条（节选）　企业工会经费审查委员会由会员大会或者会员代表大会选举产生，对企业工会经费收支和资产管理进行审查监督，并定期向会员大会或者会员代表大会报告工作，接受监督，其任期与工会委员会任期相同。
明示任期相同时段核对
-/
def check_a5e0560f81e7_19 (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_a5e0560f81e7_19 (s t l r : Nat) : check_a5e0560f81e7_19 s t l r = true ↔ s = l ∧ t = r := by
  simp [check_a5e0560f81e7_19]
example : check_a5e0560f81e7_19 2 7 2 7 = true := rfl
example : check_a5e0560f81e7_19 3 8 2 7 = false := rfl
example : check_a5e0560f81e7_19 2 6 2 7 = false := rfl

end LocalLaw.Supplement
