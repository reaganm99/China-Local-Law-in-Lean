import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五条（节选）　制定地方性法规，应当从国家整体利益出发，维护社会主义法制的统一和尊严，不得同宪法、法律、行政法规和山东省地方性法规相抵触。
对应履行行为与禁止行为
-/
def check_8cc1596624e5_5 : Rule :=
  ⟨"制定地方性法规，", "从国家整体利益出发，维护社会主义法制的统一和尊严", "同宪法、法律、行政法规和山东省地方性法规相抵触"⟩
theorem rule_8cc1596624e5_5 (e : Evidence) :
    (review check_8cc1596624e5_5 e = .bothMet ↔
      e.scope check_8cc1596624e5_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8cc1596624e5_5.required = .yes ∧ e.occurred check_8cc1596624e5_5.forbidden = .no) ∧
    (review check_8cc1596624e5_5 e = .bothFailed ↔
      e.scope check_8cc1596624e5_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8cc1596624e5_5.required = .no ∧ e.occurred check_8cc1596624e5_5.forbidden = .yes) :=
  outcomes check_8cc1596624e5_5 e
example : tests check_8cc1596624e5_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
