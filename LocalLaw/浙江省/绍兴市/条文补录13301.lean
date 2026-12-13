import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三条（节选）　人才发展促进工作应当坚持中国共产党的全面领导，坚持人才引领发展的战略地位，坚持全方位培养引进用好人才，坚持深化人才发展体制机制改革，坚持弘扬科学家精神，坚持教育、科技、人才“三位一体”高质量发展，促进人才规模、质量和结构与本市经济社会发展相适应。
同一义务下的连续要求记录
-/
def check_cfb2d66d102a_3 : Rule :=
  ⟨"人才发展促进工作", ["坚持中国共产党的全面领导", "坚持人才引领发展的战略地位", "坚持全方位培养引进用好人才", "坚持深化人才发展体制机制改革", "坚持弘扬科学家精神", "坚持教育、科技、人才“三位一体”高质量发展", "促进人才规模、质量和结构与本市经济社会发展相适应"]⟩
theorem rule_cfb2d66d102a_3 (e : Evidence) :
    complete check_cfb2d66d102a_3 e = true ↔ e.sameCase = true ∧ e.context check_cfb2d66d102a_3.subject = .yes ∧
      (∃ a ∈ check_cfb2d66d102a_3.actions, documented check_cfb2d66d102a_3 e a = true) ∧
      ∀ a ∈ check_cfb2d66d102a_3.actions, e.applicable a = .no ∨ documented check_cfb2d66d102a_3 e a = true :=
  complete_iff check_cfb2d66d102a_3 e
set_option maxRecDepth 4096 in
example : tests check_cfb2d66d102a_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
