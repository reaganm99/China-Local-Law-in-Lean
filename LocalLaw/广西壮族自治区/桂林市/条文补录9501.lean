import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第七条（节选）　饲养犬只应当遵守法律法规，尊重社会公德，不得妨碍他人生活。
对应履行行为与禁止行为
-/
def check_01e2342ef382_7 : Rule :=
  ⟨"饲养犬只", "遵守法律法规，尊重社会公德", "妨碍他人生活"⟩
theorem rule_01e2342ef382_7 (e : Evidence) :
    (review check_01e2342ef382_7 e = .bothMet ↔
      e.scope check_01e2342ef382_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01e2342ef382_7.required = .yes ∧ e.occurred check_01e2342ef382_7.forbidden = .no) ∧
    (review check_01e2342ef382_7 e = .bothFailed ↔
      e.scope check_01e2342ef382_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_01e2342ef382_7.required = .no ∧ e.occurred check_01e2342ef382_7.forbidden = .yes) :=
  outcomes check_01e2342ef382_7 e
example : tests check_01e2342ef382_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
