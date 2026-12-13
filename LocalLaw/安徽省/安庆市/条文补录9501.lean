import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十八条（节选）　行政机关在行政审批过程中需要委托中介服务机构开展技术性服务时，应当自行承担服务费用，不得转嫁给市场主体承担。
对应履行行为与禁止行为
-/
def check_7cdc6358b6c6_28 : Rule :=
  ⟨"行政机关在行政审批过程中需要委托中介服务机构开展技术性服务时，", "自行承担服务费用", "转嫁给市场主体承担"⟩
theorem rule_7cdc6358b6c6_28 (e : Evidence) :
    (review check_7cdc6358b6c6_28 e = .bothMet ↔
      e.scope check_7cdc6358b6c6_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7cdc6358b6c6_28.required = .yes ∧ e.occurred check_7cdc6358b6c6_28.forbidden = .no) ∧
    (review check_7cdc6358b6c6_28 e = .bothFailed ↔
      e.scope check_7cdc6358b6c6_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7cdc6358b6c6_28.required = .no ∧ e.occurred check_7cdc6358b6c6_28.forbidden = .yes) :=
  outcomes check_7cdc6358b6c6_28 e
example : tests check_7cdc6358b6c6_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
