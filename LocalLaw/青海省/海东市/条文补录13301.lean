import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五条（节选）　市人民代表大会及其常务委员会立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进本市法治建设。
同一义务下的连续要求记录
-/
def check_64a97f9c26ef_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进本市法治建设"]⟩
theorem rule_64a97f9c26ef_5 (e : Evidence) :
    complete check_64a97f9c26ef_5 e = true ↔ e.sameCase = true ∧ e.context check_64a97f9c26ef_5.subject = .yes ∧
      (∃ a ∈ check_64a97f9c26ef_5.actions, documented check_64a97f9c26ef_5 e a = true) ∧
      ∀ a ∈ check_64a97f9c26ef_5.actions, e.applicable a = .no ∨ documented check_64a97f9c26ef_5 e a = true :=
  complete_iff check_64a97f9c26ef_5 e
set_option maxRecDepth 4096 in
example : tests check_64a97f9c26ef_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
