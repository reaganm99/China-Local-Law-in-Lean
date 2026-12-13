import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十六条（节选）　转让方、受让方应当在转让合同中明确配套建设基础设施和公共服务设施的义务，并不得改变规划确定的使用性质。
对应履行行为与禁止行为
-/
def check_61601bbe5521_36 : Rule :=
  ⟨"转让方、受让方", "在转让合同中明确配套建设基础设施和公共服务设施的义务", "改变规划确定的使用性质"⟩
theorem rule_61601bbe5521_36 (e : Evidence) :
    (review check_61601bbe5521_36 e = .bothMet ↔
      e.scope check_61601bbe5521_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_61601bbe5521_36.required = .yes ∧ e.occurred check_61601bbe5521_36.forbidden = .no) ∧
    (review check_61601bbe5521_36 e = .bothFailed ↔
      e.scope check_61601bbe5521_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_61601bbe5521_36.required = .no ∧ e.occurred check_61601bbe5521_36.forbidden = .yes) :=
  outcomes check_61601bbe5521_36 e
example : tests check_61601bbe5521_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
