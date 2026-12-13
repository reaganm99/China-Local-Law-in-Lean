import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，为本市全面建设社会主义现代化提供法治保障。
同一义务下的连续要求记录
-/
def check_a86a5b2b49ea_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "为本市全面建设社会主义现代化提供法治保障"]⟩
theorem rule_a86a5b2b49ea_3 (e : Evidence) :
    complete check_a86a5b2b49ea_3 e = true ↔ e.sameCase = true ∧ e.context check_a86a5b2b49ea_3.subject = .yes ∧
      (∃ a ∈ check_a86a5b2b49ea_3.actions, documented check_a86a5b2b49ea_3 e a = true) ∧
      ∀ a ∈ check_a86a5b2b49ea_3.actions, e.applicable a = .no ∨ documented check_a86a5b2b49ea_3 e a = true :=
  complete_iff check_a86a5b2b49ea_3 e
set_option maxRecDepth 4096 in
example : tests check_a86a5b2b49ea_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十条（节选）　市、县（区）人民政府应当建立以企业满意为导向的政务服务“好差评”制度，并建立差评和投诉问题调查核实、督促整改和反馈的工作机制，实现评价、核查、通报、整改、回访、监督、问责闭环管理。
同一义务下的连续要求记录
-/
def check_d43d648e1cc1_10 : Rule :=
  ⟨"市、县（区）人民政府", ["建立以企业满意为导向的政务服务“好差评”制度", "并建立差评和投诉问题调查核实、督促整改和反馈的工作机制", "实现评价、核查、通报、整改、回访、监督、问责闭环管理"]⟩
theorem rule_d43d648e1cc1_10 (e : Evidence) :
    complete check_d43d648e1cc1_10 e = true ↔ e.sameCase = true ∧ e.context check_d43d648e1cc1_10.subject = .yes ∧
      (∃ a ∈ check_d43d648e1cc1_10.actions, documented check_d43d648e1cc1_10 e a = true) ∧
      ∀ a ∈ check_d43d648e1cc1_10.actions, e.applicable a = .no ∨ documented check_d43d648e1cc1_10 e a = true :=
  complete_iff check_d43d648e1cc1_10 e
set_option maxRecDepth 4096 in
example : tests check_d43d648e1cc1_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
