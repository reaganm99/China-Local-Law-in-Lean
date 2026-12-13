import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十三条（节选）　市、县（市、区）人民政府应当坚持创新发展，围绕产业链部署创新链、围绕创新链布局产业链，推进产业链、创新链、资本链、人才链“多链合一”，加快建设实体经济、科技创新、现代金融、人力资源协同发展的现代产业体系。
同一义务下的连续要求记录
-/
def check_7cdc6358b6c6_13 : Rule :=
  ⟨"市、县（市、区）人民政府", ["坚持创新发展", "围绕产业链部署创新链、围绕创新链布局产业链", "推进产业链、创新链、资本链、人才链“多链合一”", "加快建设实体经济、科技创新、现代金融、人力资源协同发展的现代产业体系"]⟩
theorem rule_7cdc6358b6c6_13 (e : Evidence) :
    complete check_7cdc6358b6c6_13 e = true ↔ e.sameCase = true ∧ e.context check_7cdc6358b6c6_13.subject = .yes ∧
      (∃ a ∈ check_7cdc6358b6c6_13.actions, documented check_7cdc6358b6c6_13 e a = true) ∧
      ∀ a ∈ check_7cdc6358b6c6_13.actions, e.applicable a = .no ∨ documented check_7cdc6358b6c6_13 e a = true :=
  complete_iff check_7cdc6358b6c6_13 e
set_option maxRecDepth 4096 in
example : tests check_7cdc6358b6c6_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
