import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五十三条（节选）　有关单位和个人应当予以配合，如实反映情况，不得妨碍监督检查人员依法执行职务。
对应履行行为与禁止行为
-/
def check_087a2ec4ec71_53 : Rule :=
  ⟨"有关单位和个人", "予以配合，如实反映情况", "妨碍监督检查人员依法执行职务"⟩
theorem rule_087a2ec4ec71_53 (e : Evidence) :
    (review check_087a2ec4ec71_53 e = .bothMet ↔
      e.scope check_087a2ec4ec71_53.context = .yes ∧ e.linked = .yes ∧
      e.performed check_087a2ec4ec71_53.required = .yes ∧ e.occurred check_087a2ec4ec71_53.forbidden = .no) ∧
    (review check_087a2ec4ec71_53 e = .bothFailed ↔
      e.scope check_087a2ec4ec71_53.context = .yes ∧ e.linked = .yes ∧
      e.performed check_087a2ec4ec71_53.required = .no ∧ e.occurred check_087a2ec4ec71_53.forbidden = .yes) :=
  outcomes check_087a2ec4ec71_53 e
example : tests check_087a2ec4ec71_53 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
