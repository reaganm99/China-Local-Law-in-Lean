import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十七条（节选）　市、县（市）区监察机关应当建立与民营经济组织的联系制度，定期听取民营经济组织的意见和建议，依据职责和管理权限及时处理并反馈。
同一义务下的连续要求记录
-/
def check_a9054735f30c_37 : Rule :=
  ⟨"市、县（市）区监察机关", ["建立与民营经济组织的联系制度", "定期听取民营经济组织的意见和建议", "依据职责和管理权限及时处理并反馈"]⟩
theorem rule_a9054735f30c_37 (e : Evidence) :
    complete check_a9054735f30c_37 e = true ↔ e.sameCase = true ∧ e.context check_a9054735f30c_37.subject = .yes ∧
      (∃ a ∈ check_a9054735f30c_37.actions, documented check_a9054735f30c_37 e a = true) ∧
      ∀ a ∈ check_a9054735f30c_37.actions, e.applicable a = .no ∨ documented check_a9054735f30c_37 e a = true :=
  complete_iff check_a9054735f30c_37 e
set_option maxRecDepth 4096 in
example : tests check_a9054735f30c_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
