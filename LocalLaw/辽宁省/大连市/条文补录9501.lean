import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三十四条（节选）　新建、扩建必要的基础设施和公共服务设施，应当与历史风貌和传统格局相协调，保持街巷的原有宽度、走向、空间尺度，保护传统院落空间，不得随意搭建影响院落格局特色的建筑物、构筑物。
对应履行行为与禁止行为
-/
def check_2028b2c6187d_34 : Rule :=
  ⟨"新建、扩建必要的基础设施和公共服务设施，", "与历史风貌和传统格局相协调，保持街巷的原有宽度、走向、空间尺度，保护传统院落空间", "随意搭建影响院落格局特色的建筑物、构筑物"⟩
theorem rule_2028b2c6187d_34 (e : Evidence) :
    (review check_2028b2c6187d_34 e = .bothMet ↔
      e.scope check_2028b2c6187d_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2028b2c6187d_34.required = .yes ∧ e.occurred check_2028b2c6187d_34.forbidden = .no) ∧
    (review check_2028b2c6187d_34 e = .bothFailed ↔
      e.scope check_2028b2c6187d_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2028b2c6187d_34.required = .no ∧ e.occurred check_2028b2c6187d_34.forbidden = .yes) :=
  outcomes check_2028b2c6187d_34 e
example : tests check_2028b2c6187d_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
