import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进本省法治建设。
同一义务下的连续要求记录
-/
def check_e847b4816944_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进本省法治建设"]⟩
theorem rule_e847b4816944_3 (e : Evidence) :
    complete check_e847b4816944_3 e = true ↔ e.sameCase = true ∧ e.context check_e847b4816944_3.subject = .yes ∧
      (∃ a ∈ check_e847b4816944_3.actions, documented check_e847b4816944_3 e a = true) ∧
      ∀ a ∈ check_e847b4816944_3.actions, e.applicable a = .no ∨ documented check_e847b4816944_3 e a = true :=
  complete_iff check_e847b4816944_3 e
set_option maxRecDepth 4096 in
example : tests check_e847b4816944_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三条（节选）　工会必须遵守和维护宪法，以宪法为根本活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主开展工作。
同一义务下的连续要求记录
-/
def check_caa763980188_3 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主开展工作"]⟩
theorem rule_caa763980188_3 (e : Evidence) :
    complete check_caa763980188_3 e = true ↔ e.sameCase = true ∧ e.context check_caa763980188_3.subject = .yes ∧
      (∃ a ∈ check_caa763980188_3.actions, documented check_caa763980188_3 e a = true) ∧
      ∀ a ∈ check_caa763980188_3.actions, e.applicable a = .no ∨ documented check_caa763980188_3 e a = true :=
  complete_iff check_caa763980188_3 e
set_option maxRecDepth 4096 in
example : tests check_caa763980188_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十八条（节选）　全社会应当尊重、关心、爱护、教育未成年人，为其健康成长创造良好的社会环境。
同一义务下的连续要求记录
-/
def check_d6fcc620bbf9_28 : Rule :=
  ⟨"全社会", ["尊重、关心、爱护、教育未成年人", "为其健康成长创造良好的社会环境"]⟩
theorem rule_d6fcc620bbf9_28 (e : Evidence) :
    complete check_d6fcc620bbf9_28 e = true ↔ e.sameCase = true ∧ e.context check_d6fcc620bbf9_28.subject = .yes ∧
      (∃ a ∈ check_d6fcc620bbf9_28.actions, documented check_d6fcc620bbf9_28 e a = true) ∧
      ∀ a ∈ check_d6fcc620bbf9_28.actions, e.applicable a = .no ∨ documented check_d6fcc620bbf9_28 e a = true :=
  complete_iff check_d6fcc620bbf9_28 e
set_option maxRecDepth 4096 in
example : tests check_d6fcc620bbf9_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
