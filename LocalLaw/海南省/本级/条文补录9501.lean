import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二十六条（节选）　被挖掘的道路沟槽回填时，施工单位应当分层夯实，符合土基密实度和沟槽回填标高等技术标准，不得将混有杂物或不能达到密实度标准的土质回填沟槽。
对应履行行为与禁止行为
-/
def check_814bb514de71_26 : Rule :=
  ⟨"被挖掘的道路沟槽回填时，施工单位", "分层夯实，符合土基密实度和沟槽回填标高等技术标准", "将混有杂物或不能达到密实度标准的土质回填沟槽"⟩
theorem rule_814bb514de71_26 (e : Evidence) :
    (review check_814bb514de71_26 e = .bothMet ↔
      e.scope check_814bb514de71_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_814bb514de71_26.required = .yes ∧ e.occurred check_814bb514de71_26.forbidden = .no) ∧
    (review check_814bb514de71_26 e = .bothFailed ↔
      e.scope check_814bb514de71_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_814bb514de71_26.required = .no ∧ e.occurred check_814bb514de71_26.forbidden = .yes) :=
  outcomes check_814bb514de71_26 e
example : tests check_814bb514de71_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
