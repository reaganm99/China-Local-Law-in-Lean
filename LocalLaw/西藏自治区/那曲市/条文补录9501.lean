import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十三条（节选）　设置大型户外广告设施应当经市容和环境卫生主管部门同意，不得影响市容。
对应履行行为与禁止行为
-/
def check_758078a36296_23 : Rule :=
  ⟨"设置大型户外广告设施", "经市容和环境卫生主管部门同意", "影响市容"⟩
theorem rule_758078a36296_23 (e : Evidence) :
    (review check_758078a36296_23 e = .bothMet ↔
      e.scope check_758078a36296_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_758078a36296_23.required = .yes ∧ e.occurred check_758078a36296_23.forbidden = .no) ∧
    (review check_758078a36296_23 e = .bothFailed ↔
      e.scope check_758078a36296_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_758078a36296_23.required = .no ∧ e.occurred check_758078a36296_23.forbidden = .yes) :=
  outcomes check_758078a36296_23 e
example : tests check_758078a36296_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
