import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十七条（节选）　被检查单位或者个人应当予以配合，提供真实情况，不得拒绝、阻挠、妨碍监督检查人员依法执行公务。
对应履行行为与禁止行为
-/
def check_53638b5fc022_27 : Rule :=
  ⟨"被检查单位或者个人", "予以配合，提供真实情况", "拒绝、阻挠、妨碍监督检查人员依法执行公务"⟩
theorem rule_53638b5fc022_27 (e : Evidence) :
    (review check_53638b5fc022_27 e = .bothMet ↔
      e.scope check_53638b5fc022_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53638b5fc022_27.required = .yes ∧ e.occurred check_53638b5fc022_27.forbidden = .no) ∧
    (review check_53638b5fc022_27 e = .bothFailed ↔
      e.scope check_53638b5fc022_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53638b5fc022_27.required = .no ∧ e.occurred check_53638b5fc022_27.forbidden = .yes) :=
  outcomes check_53638b5fc022_27 e
example : tests check_53638b5fc022_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
