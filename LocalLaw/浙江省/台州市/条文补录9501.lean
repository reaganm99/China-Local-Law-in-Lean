import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十七条（节选）　居家养老服务用房应当方便老年人出入和活动，设置在三层以下，不得设置在地下室、半地下室。
对应履行行为与禁止行为
-/
def check_173307afd12c_17 : Rule :=
  ⟨"居家养老服务用房", "方便老年人出入和活动，设置在三层以下", "设置在地下室、半地下室"⟩
theorem rule_173307afd12c_17 (e : Evidence) :
    (review check_173307afd12c_17 e = .bothMet ↔
      e.scope check_173307afd12c_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_173307afd12c_17.required = .yes ∧ e.occurred check_173307afd12c_17.forbidden = .no) ∧
    (review check_173307afd12c_17 e = .bothFailed ↔
      e.scope check_173307afd12c_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_173307afd12c_17.required = .no ∧ e.occurred check_173307afd12c_17.forbidden = .yes) :=
  outcomes check_173307afd12c_17 e
example : tests check_173307afd12c_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
