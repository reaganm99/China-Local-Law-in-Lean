import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第十七条（节选）　城市管理执法协管人员应当佩戴明显区别于综合执法人员的标志标识，协助综合执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性事务，不得从事具体城市管理综合执法工作。
对应履行行为与禁止行为
-/
def check_8915c30b0427_17 : Rule :=
  ⟨"城市管理执法协管人员", "佩戴明显区别于综合执法人员的标志标识，协助综合执法人员从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性事务", "从事具体城市管理综合执法工作"⟩
theorem rule_8915c30b0427_17 (e : Evidence) :
    (review check_8915c30b0427_17 e = .bothMet ↔
      e.scope check_8915c30b0427_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8915c30b0427_17.required = .yes ∧ e.occurred check_8915c30b0427_17.forbidden = .no) ∧
    (review check_8915c30b0427_17 e = .bothFailed ↔
      e.scope check_8915c30b0427_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8915c30b0427_17.required = .no ∧ e.occurred check_8915c30b0427_17.forbidden = .yes) :=
  outcomes check_8915c30b0427_17 e
example : tests check_8915c30b0427_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
