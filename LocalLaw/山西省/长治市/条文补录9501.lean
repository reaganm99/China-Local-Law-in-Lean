import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十九条（节选）　发展改革主管部门应当对辛安泉饮用水水源地保护区范围内新建、改建、扩建项目依法严格审查，未取得辛安泉饮用水水源地和辛安泉域水环境影响评价报告，不得立项。
对应履行行为与禁止行为
-/
def check_2d76088cec0c_29 : Rule :=
  ⟨"发展改革主管部门", "对辛安泉饮用水水源地保护区范围内新建、改建、扩建项目依法严格审查，未取得辛安泉饮用水水源地和辛安泉域水环境影响评价报告", "立项"⟩
theorem rule_2d76088cec0c_29 (e : Evidence) :
    (review check_2d76088cec0c_29 e = .bothMet ↔
      e.scope check_2d76088cec0c_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2d76088cec0c_29.required = .yes ∧ e.occurred check_2d76088cec0c_29.forbidden = .no) ∧
    (review check_2d76088cec0c_29 e = .bothFailed ↔
      e.scope check_2d76088cec0c_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2d76088cec0c_29.required = .no ∧ e.occurred check_2d76088cec0c_29.forbidden = .yes) :=
  outcomes check_2d76088cec0c_29 e
example : tests check_2d76088cec0c_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
