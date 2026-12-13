import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十五条（节选）　城市绿化建设应当结合本地地理气候特征，优先选用乡土和适生植物，合理配置植物类型，不得栽植不适合本地生长的树种。
对应履行行为与禁止行为
-/
def check_9a0586dae762_15 : Rule :=
  ⟨"城市绿化建设", "结合本地地理气候特征，优先选用乡土和适生植物，合理配置植物类型", "栽植不适合本地生长的树种"⟩
theorem rule_9a0586dae762_15 (e : Evidence) :
    (review check_9a0586dae762_15 e = .bothMet ↔
      e.scope check_9a0586dae762_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9a0586dae762_15.required = .yes ∧ e.occurred check_9a0586dae762_15.forbidden = .no) ∧
    (review check_9a0586dae762_15 e = .bothFailed ↔
      e.scope check_9a0586dae762_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9a0586dae762_15.required = .no ∧ e.occurred check_9a0586dae762_15.forbidden = .yes) :=
  outcomes check_9a0586dae762_15 e
example : tests check_9a0586dae762_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
