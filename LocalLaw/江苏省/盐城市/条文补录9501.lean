import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十九条（节选）　建设单位或者个人应当按照建设工程规划许可证的内容进行建设，不得擅自变更。
对应履行行为与禁止行为
-/
def check_28c886dec12c_39 : Rule :=
  ⟨"建设单位或者个人", "按照建设工程规划许可证的内容进行建设", "擅自变更"⟩
theorem rule_28c886dec12c_39 (e : Evidence) :
    (review check_28c886dec12c_39 e = .bothMet ↔
      e.scope check_28c886dec12c_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_28c886dec12c_39.required = .yes ∧ e.occurred check_28c886dec12c_39.forbidden = .no) ∧
    (review check_28c886dec12c_39 e = .bothFailed ↔
      e.scope check_28c886dec12c_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_28c886dec12c_39.required = .no ∧ e.occurred check_28c886dec12c_39.forbidden = .yes) :=
  outcomes check_28c886dec12c_39 e
example : tests check_28c886dec12c_39 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
