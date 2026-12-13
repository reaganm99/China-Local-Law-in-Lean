import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十五条（节选）　被检查单位或者个人应当配合检查，如实反映相关情况、提供相关资料，不得拒绝、阻挠、拖延。
对应履行行为与禁止行为
-/
def check_7b82deb6ddfb_25 : Rule :=
  ⟨"被检查单位或者个人", "配合检查，如实反映相关情况、提供相关资料", "拒绝、阻挠、拖延"⟩
theorem rule_7b82deb6ddfb_25 (e : Evidence) :
    (review check_7b82deb6ddfb_25 e = .bothMet ↔
      e.scope check_7b82deb6ddfb_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7b82deb6ddfb_25.required = .yes ∧ e.occurred check_7b82deb6ddfb_25.forbidden = .no) ∧
    (review check_7b82deb6ddfb_25 e = .bothFailed ↔
      e.scope check_7b82deb6ddfb_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7b82deb6ddfb_25.required = .no ∧ e.occurred check_7b82deb6ddfb_25.forbidden = .yes) :=
  outcomes check_7b82deb6ddfb_25 e
example : tests check_7b82deb6ddfb_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
