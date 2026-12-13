import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十五条（节选）　历史文化街区应当整体保护，保持传统格局、历史风貌和空间尺度，不得擅自改变与其相互依存的自然景观和人文环境。
对应履行行为与禁止行为
-/
def check_32044757cabb_15 : Rule :=
  ⟨"历史文化街区", "整体保护，保持传统格局、历史风貌和空间尺度", "擅自改变与其相互依存的自然景观和人文环境"⟩
theorem rule_32044757cabb_15 (e : Evidence) :
    (review check_32044757cabb_15 e = .bothMet ↔
      e.scope check_32044757cabb_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32044757cabb_15.required = .yes ∧ e.occurred check_32044757cabb_15.forbidden = .no) ∧
    (review check_32044757cabb_15 e = .bothFailed ↔
      e.scope check_32044757cabb_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32044757cabb_15.required = .no ∧ e.occurred check_32044757cabb_15.forbidden = .yes) :=
  outcomes check_32044757cabb_15 e
example : tests check_32044757cabb_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第三十六条（节选）　接送学生的机动车，应当在学生上下学时段，按照划定的区域在道路右侧单排有序停靠，即停即走，不得影响其他车辆通行。
对应履行行为与禁止行为
-/
def check_70263bde4585_36 : Rule :=
  ⟨"接送学生的机动车，", "在学生上下学时段，按照划定的区域在道路右侧单排有序停靠，即停即走", "影响其他车辆通行"⟩
theorem rule_70263bde4585_36 (e : Evidence) :
    (review check_70263bde4585_36 e = .bothMet ↔
      e.scope check_70263bde4585_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_70263bde4585_36.required = .yes ∧ e.occurred check_70263bde4585_36.forbidden = .no) ∧
    (review check_70263bde4585_36 e = .bothFailed ↔
      e.scope check_70263bde4585_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_70263bde4585_36.required = .no ∧ e.occurred check_70263bde4585_36.forbidden = .yes) :=
  outcomes check_70263bde4585_36 e
example : tests check_70263bde4585_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
