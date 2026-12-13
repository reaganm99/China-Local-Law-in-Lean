import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十五条（节选）　探矿权人、采矿权人必须遵守法律、法规，接受地质矿产行政主管部门的监督管理，如实报告并提供有关资料，不得拒绝检查。
对应履行行为与禁止行为
-/
def check_0f49f4e0d995_25 : Rule :=
  ⟨"探矿权人、采矿权人", "遵守法律、法规，接受地质矿产行政主管部门的监督管理，如实报告并提供有关资料", "拒绝检查"⟩
theorem rule_0f49f4e0d995_25 (e : Evidence) :
    (review check_0f49f4e0d995_25 e = .bothMet ↔
      e.scope check_0f49f4e0d995_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0f49f4e0d995_25.required = .yes ∧ e.occurred check_0f49f4e0d995_25.forbidden = .no) ∧
    (review check_0f49f4e0d995_25 e = .bothFailed ↔
      e.scope check_0f49f4e0d995_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0f49f4e0d995_25.required = .no ∧ e.occurred check_0f49f4e0d995_25.forbidden = .yes) :=
  outcomes check_0f49f4e0d995_25 e
example : tests check_0f49f4e0d995_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
