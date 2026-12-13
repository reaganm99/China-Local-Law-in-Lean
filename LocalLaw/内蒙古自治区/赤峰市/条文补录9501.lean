import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十八条（节选）　旅游者投诉应当坚持目的正当性原则，客观说明情况，不得夸大、歪曲、捏造事实恶意投诉。
对应履行行为与禁止行为
-/
def check_d778c271d5ab_28 : Rule :=
  ⟨"旅游者投诉", "坚持目的正当性原则，客观说明情况", "夸大、歪曲、捏造事实恶意投诉"⟩
theorem rule_d778c271d5ab_28 (e : Evidence) :
    (review check_d778c271d5ab_28 e = .bothMet ↔
      e.scope check_d778c271d5ab_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d778c271d5ab_28.required = .yes ∧ e.occurred check_d778c271d5ab_28.forbidden = .no) ∧
    (review check_d778c271d5ab_28 e = .bothFailed ↔
      e.scope check_d778c271d5ab_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d778c271d5ab_28.required = .no ∧ e.occurred check_d778c271d5ab_28.forbidden = .yes) :=
  outcomes check_d778c271d5ab_28 e
example : tests check_d778c271d5ab_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
