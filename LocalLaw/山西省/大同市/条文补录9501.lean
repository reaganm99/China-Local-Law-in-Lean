import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第十七条（节选）　在城市道路上运输施工物料、渣土、建筑垃圾、生活垃圾、餐厨垃圾等散体、液体物质的车辆，应当按照规定的时间、路线行驶，采取密封、包扎、覆盖等措施，不得泄漏抛洒和混合倾倒。
对应履行行为与禁止行为
-/
def check_c4f271ab3711_17 : Rule :=
  ⟨"在城市道路上运输施工物料、渣土、建筑垃圾、生活垃圾、餐厨垃圾等散体、液体物质的车辆，", "按照规定的时间、路线行驶，采取密封、包扎、覆盖等措施", "泄漏抛洒和混合倾倒"⟩
theorem rule_c4f271ab3711_17 (e : Evidence) :
    (review check_c4f271ab3711_17 e = .bothMet ↔
      e.scope check_c4f271ab3711_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c4f271ab3711_17.required = .yes ∧ e.occurred check_c4f271ab3711_17.forbidden = .no) ∧
    (review check_c4f271ab3711_17 e = .bothFailed ↔
      e.scope check_c4f271ab3711_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c4f271ab3711_17.required = .no ∧ e.occurred check_c4f271ab3711_17.forbidden = .yes) :=
  outcomes check_c4f271ab3711_17 e
example : tests check_c4f271ab3711_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
