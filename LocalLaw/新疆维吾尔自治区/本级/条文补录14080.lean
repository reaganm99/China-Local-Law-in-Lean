import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十九条（节选）　农业机械安全监督管理机构应当公开办事制度，简化办事程序，提高办事效率，秉公执法，不得以权谋私。
对应履行行为与禁止行为
-/
def check_b1ab13f06661_19 : Rule :=
  ⟨"农业机械安全监督管理机构", "公开办事制度，简化办事程序，提高办事效率，秉公执法", "以权谋私"⟩
theorem rule_b1ab13f06661_19 (e : Evidence) :
    (review check_b1ab13f06661_19 e = .bothMet ↔
      e.scope check_b1ab13f06661_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1ab13f06661_19.required = .yes ∧ e.occurred check_b1ab13f06661_19.forbidden = .no) ∧
    (review check_b1ab13f06661_19 e = .bothFailed ↔
      e.scope check_b1ab13f06661_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1ab13f06661_19.required = .no ∧ e.occurred check_b1ab13f06661_19.forbidden = .yes) :=
  outcomes check_b1ab13f06661_19 e
example : tests check_b1ab13f06661_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法接受、支持和配合档案主管部门监督检查，如实反映情况，提供有关资料，不得拒绝、阻碍档案主管部门依法履行职责。
对应履行行为与禁止行为
-/
def check_0a95932082e7_40 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "依法接受、支持和配合档案主管部门监督检查，如实反映情况，提供有关资料", "拒绝、阻碍档案主管部门依法履行职责"⟩
theorem rule_0a95932082e7_40 (e : Evidence) :
    (review check_0a95932082e7_40 e = .bothMet ↔
      e.scope check_0a95932082e7_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0a95932082e7_40.required = .yes ∧ e.occurred check_0a95932082e7_40.forbidden = .no) ∧
    (review check_0a95932082e7_40 e = .bothFailed ↔
      e.scope check_0a95932082e7_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0a95932082e7_40.required = .no ∧ e.occurred check_0a95932082e7_40.forbidden = .yes) :=
  outcomes check_0a95932082e7_40 e
example : tests check_0a95932082e7_40 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
