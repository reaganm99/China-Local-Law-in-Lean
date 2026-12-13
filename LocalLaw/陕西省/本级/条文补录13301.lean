import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家。
同一义务下的连续要求记录
-/
def check_83bf6fcfef56_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进中国特色社会主义法治体系建设", "保障在法治轨道上全面建设社会主义现代化国家"]⟩
theorem rule_83bf6fcfef56_3 (e : Evidence) :
    complete check_83bf6fcfef56_3 e = true ↔ e.sameCase = true ∧ e.context check_83bf6fcfef56_3.subject = .yes ∧
      (∃ a ∈ check_83bf6fcfef56_3.actions, documented check_83bf6fcfef56_3 e a = true) ∧
      ∀ a ∈ check_83bf6fcfef56_3.actions, e.applicable a = .no ∨ documented check_83bf6fcfef56_3 e a = true :=
  complete_iff check_83bf6fcfef56_3 e
set_option maxRecDepth 4096 in
example : tests check_83bf6fcfef56_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第五条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照《中国工会章程》独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_1e5dcf0eaa52_5 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照《中国工会章程》独立自主地开展工作"]⟩
theorem rule_1e5dcf0eaa52_5 (e : Evidence) :
    complete check_1e5dcf0eaa52_5 e = true ↔ e.sameCase = true ∧ e.context check_1e5dcf0eaa52_5.subject = .yes ∧
      (∃ a ∈ check_1e5dcf0eaa52_5.actions, documented check_1e5dcf0eaa52_5 e a = true) ∧
      ∀ a ∈ check_1e5dcf0eaa52_5.actions, e.applicable a = .no ∨ documented check_1e5dcf0eaa52_5 e a = true :=
  complete_iff check_1e5dcf0eaa52_5 e
set_option maxRecDepth 4096 in
example : tests check_1e5dcf0eaa52_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
