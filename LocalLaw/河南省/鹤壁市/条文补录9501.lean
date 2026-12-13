import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十二条（节选）　取用地下水的单位和个人应当按照批准的用途使用地下水，不得转供或者擅自改变用途。
对应履行行为与禁止行为
-/
def check_dbaa281283b3_12 : Rule :=
  ⟨"取用地下水的单位和个人", "按照批准的用途使用地下水", "转供或者擅自改变用途"⟩
theorem rule_dbaa281283b3_12 (e : Evidence) :
    (review check_dbaa281283b3_12 e = .bothMet ↔
      e.scope check_dbaa281283b3_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dbaa281283b3_12.required = .yes ∧ e.occurred check_dbaa281283b3_12.forbidden = .no) ∧
    (review check_dbaa281283b3_12 e = .bothFailed ↔
      e.scope check_dbaa281283b3_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dbaa281283b3_12.required = .no ∧ e.occurred check_dbaa281283b3_12.forbidden = .yes) :=
  outcomes check_dbaa281283b3_12 e
example : tests check_dbaa281283b3_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
