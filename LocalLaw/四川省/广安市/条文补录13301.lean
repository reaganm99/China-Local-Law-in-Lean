import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，为本市全面建设社会主义现代化提供法治保障。
同一义务下的连续要求记录
-/
def check_a86f31bf00d7_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展", "为本市全面建设社会主义现代化提供法治保障"]⟩
theorem rule_a86f31bf00d7_3 (e : Evidence) :
    complete check_a86f31bf00d7_3 e = true ↔ e.sameCase = true ∧ e.context check_a86f31bf00d7_3.subject = .yes ∧
      (∃ a ∈ check_a86f31bf00d7_3.actions, documented check_a86f31bf00d7_3 e a = true) ∧
      ∀ a ∈ check_a86f31bf00d7_3.actions, e.applicable a = .no ∨ documented check_a86f31bf00d7_3 e a = true :=
  complete_iff check_a86f31bf00d7_3 e
set_option maxRecDepth 4096 in
example : tests check_a86f31bf00d7_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
