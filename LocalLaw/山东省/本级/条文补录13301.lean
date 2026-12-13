import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第五条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_b99f33e7e036_5 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_b99f33e7e036_5 (e : Evidence) :
    complete check_b99f33e7e036_5 e = true ↔ e.sameCase = true ∧ e.context check_b99f33e7e036_5.subject = .yes ∧
      (∃ a ∈ check_b99f33e7e036_5.actions, documented check_b99f33e7e036_5 e a = true) ∧
      ∀ a ∈ check_b99f33e7e036_5.actions, e.applicable a = .no ∨ documented check_b99f33e7e036_5 e a = true :=
  complete_iff check_b99f33e7e036_5 e
set_option maxRecDepth 4096 in
example : tests check_b99f33e7e036_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十条（节选）　工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等应当结合自身工作，积极开展家庭教育工作，为家庭教育提供社会支持。
同一义务下的连续要求记录
-/
def check_472da91e071c_10 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会、科学技术协会、关心下一代工作委员会以及居民委员会、村民委员会等", ["结合自身工作", "积极开展家庭教育工作", "为家庭教育提供社会支持"]⟩
theorem rule_472da91e071c_10 (e : Evidence) :
    complete check_472da91e071c_10 e = true ↔ e.sameCase = true ∧ e.context check_472da91e071c_10.subject = .yes ∧
      (∃ a ∈ check_472da91e071c_10.actions, documented check_472da91e071c_10 e a = true) ∧
      ∀ a ∈ check_472da91e071c_10.actions, e.applicable a = .no ∨ documented check_472da91e071c_10 e a = true :=
  complete_iff check_472da91e071c_10 e
set_option maxRecDepth 4096 in
example : tests check_472da91e071c_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
