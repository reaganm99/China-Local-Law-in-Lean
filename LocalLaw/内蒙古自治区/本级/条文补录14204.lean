import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十三条（节选）　自然资源督察机构进行土地督察时，有关人民政府及其部门、有关单位和个人应当协助，如实反映情况，提供有关材料，不得拒绝、阻碍督察机构依法履行职责。
对应履行行为与禁止行为
-/
def check_6e04ed47fe64_63 : Rule :=
  ⟨"自然资源督察机构进行土地督察时，有关人民政府及其部门、有关单位和个人", "协助，如实反映情况，提供有关材料", "拒绝、阻碍督察机构依法履行职责"⟩
theorem rule_6e04ed47fe64_63 (e : Evidence) :
    (review check_6e04ed47fe64_63 e = .bothMet ↔
      e.scope check_6e04ed47fe64_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6e04ed47fe64_63.required = .yes ∧ e.occurred check_6e04ed47fe64_63.forbidden = .no) ∧
    (review check_6e04ed47fe64_63 e = .bothFailed ↔
      e.scope check_6e04ed47fe64_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6e04ed47fe64_63.required = .no ∧ e.occurred check_6e04ed47fe64_63.forbidden = .yes) :=
  outcomes check_6e04ed47fe64_63 e
example : tests check_6e04ed47fe64_63 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
