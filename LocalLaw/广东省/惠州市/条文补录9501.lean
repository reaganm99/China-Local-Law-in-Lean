import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第十条（节选）　配电房确需设置在负楼层的，地面设计标高应当高于小区周边市政道路标高，且不得设置在有多层负楼层建筑物的最底层。
对应履行行为与禁止行为
-/
def check_8f5ab9f310b9_10 : Rule :=
  ⟨"配电房确需设置在负楼层的，地面设计标高", "高于小区周边市政道路标高", "设置在有多层负楼层建筑物的最底层"⟩
theorem rule_8f5ab9f310b9_10 (e : Evidence) :
    (review check_8f5ab9f310b9_10 e = .bothMet ↔
      e.scope check_8f5ab9f310b9_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8f5ab9f310b9_10.required = .yes ∧ e.occurred check_8f5ab9f310b9_10.forbidden = .no) ∧
    (review check_8f5ab9f310b9_10 e = .bothFailed ↔
      e.scope check_8f5ab9f310b9_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8f5ab9f310b9_10.required = .no ∧ e.occurred check_8f5ab9f310b9_10.forbidden = .yes) :=
  outcomes check_8f5ab9f310b9_10 e
example : tests check_8f5ab9f310b9_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
