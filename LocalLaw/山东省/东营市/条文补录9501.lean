import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十九条（节选）　犬只经营、诊疗机构对在本场所内病死的犬只及犬只诊疗产生的废弃物应当进行无害化处理，不得随意丢弃。
对应履行行为与禁止行为
-/
def check_9ef7b94ca5c5_29 : Rule :=
  ⟨"犬只经营、诊疗机构对在本场所内病死的犬只及犬只诊疗产生的废弃物", "进行无害化处理", "随意丢弃"⟩
theorem rule_9ef7b94ca5c5_29 (e : Evidence) :
    (review check_9ef7b94ca5c5_29 e = .bothMet ↔
      e.scope check_9ef7b94ca5c5_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9ef7b94ca5c5_29.required = .yes ∧ e.occurred check_9ef7b94ca5c5_29.forbidden = .no) ∧
    (review check_9ef7b94ca5c5_29 e = .bothFailed ↔
      e.scope check_9ef7b94ca5c5_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9ef7b94ca5c5_29.required = .no ∧ e.occurred check_9ef7b94ca5c5_29.forbidden = .yes) :=
  outcomes check_9ef7b94ca5c5_29 e
example : tests check_9ef7b94ca5c5_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
