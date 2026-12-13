import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十六条（节选）　业主、物业使用人在住宅装饰装修工程开工前，应当持有关资料向物业服务人办理登记手续，签订并严格遵守住宅装饰装修管理协议，不得影响他人生活。
对应履行行为与禁止行为
-/
def check_fe2ad679a073_66 : Rule :=
  ⟨"业主、物业使用人在住宅装饰装修工程开工前，", "持有关资料向物业服务人办理登记手续，签订并严格遵守住宅装饰装修管理协议", "影响他人生活"⟩
theorem rule_fe2ad679a073_66 (e : Evidence) :
    (review check_fe2ad679a073_66 e = .bothMet ↔
      e.scope check_fe2ad679a073_66.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe2ad679a073_66.required = .yes ∧ e.occurred check_fe2ad679a073_66.forbidden = .no) ∧
    (review check_fe2ad679a073_66 e = .bothFailed ↔
      e.scope check_fe2ad679a073_66.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe2ad679a073_66.required = .no ∧ e.occurred check_fe2ad679a073_66.forbidden = .yes) :=
  outcomes check_fe2ad679a073_66 e
example : tests check_fe2ad679a073_66 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
