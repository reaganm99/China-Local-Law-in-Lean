import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上书写中国式现代化云南实践新篇章。
同一义务下的连续要求记录
-/
def check_97c3cc85b930_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上书写中国式现代化云南实践新篇章"]⟩
theorem rule_97c3cc85b930_3 (e : Evidence) :
    complete check_97c3cc85b930_3 e = true ↔ e.sameCase = true ∧ e.context check_97c3cc85b930_3.subject = .yes ∧
      (∃ a ∈ check_97c3cc85b930_3.actions, documented check_97c3cc85b930_3 e a = true) ∧
      ∀ a ∈ check_97c3cc85b930_3.actions, e.applicable a = .no ∨ documented check_97c3cc85b930_3 e a = true :=
  complete_iff check_97c3cc85b930_3 e
set_option maxRecDepth 4096 in
example : tests check_97c3cc85b930_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十六条（节选）　行政执法机关在行政执法过程中应当推广运用说服教育、劝导示范、行政指导等非强制性手段，依法慎重实施行政强制。
同一义务下的连续要求记录
-/
def check_dbcf27b4b922_56 : Rule :=
  ⟨"行政执法机关在行政执法过程中", ["推广运用说服教育、劝导示范、行政指导等非强制性手段", "依法慎重实施行政强制"]⟩
theorem rule_dbcf27b4b922_56 (e : Evidence) :
    complete check_dbcf27b4b922_56 e = true ↔ e.sameCase = true ∧ e.context check_dbcf27b4b922_56.subject = .yes ∧
      (∃ a ∈ check_dbcf27b4b922_56.actions, documented check_dbcf27b4b922_56 e a = true) ∧
      ∀ a ∈ check_dbcf27b4b922_56.actions, e.applicable a = .no ∨ documented check_dbcf27b4b922_56 e a = true :=
  complete_iff check_dbcf27b4b922_56 e
set_option maxRecDepth 4096 in
example : tests check_dbcf27b4b922_56 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第二条（节选）　代表资格审查应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，严格遵守法定条件和程序，确保代表资格审查工作合法、有效。
同一义务下的连续要求记录
-/
def check_123ccfc81673_2 : Rule :=
  ⟨"代表资格审查", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "严格遵守法定条件和程序", "确保代表资格审查工作合法、有效"]⟩
theorem rule_123ccfc81673_2 (e : Evidence) :
    complete check_123ccfc81673_2 e = true ↔ e.sameCase = true ∧ e.context check_123ccfc81673_2.subject = .yes ∧
      (∃ a ∈ check_123ccfc81673_2.actions, documented check_123ccfc81673_2 e a = true) ∧
      ∀ a ∈ check_123ccfc81673_2.actions, e.applicable a = .no ∨ documented check_123ccfc81673_2 e a = true :=
  complete_iff check_123ccfc81673_2 e
set_option maxRecDepth 4096 in
example : tests check_123ccfc81673_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_422f3b11db0d_2 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_422f3b11db0d_2 (e : Evidence) :
    complete check_422f3b11db0d_2 e = true ↔ e.sameCase = true ∧ e.context check_422f3b11db0d_2.subject = .yes ∧
      (∃ a ∈ check_422f3b11db0d_2.actions, documented check_422f3b11db0d_2 e a = true) ∧
      ∀ a ∈ check_422f3b11db0d_2.actions, e.applicable a = .no ∨ documented check_422f3b11db0d_2 e a = true :=
  complete_iff check_422f3b11db0d_2 e
set_option maxRecDepth 4096 in
example : tests check_422f3b11db0d_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三十条（节选）　非税收入征收、使用和管理情况应当纳入县级以上人民政府向本级人民代表大会及其常务委员会提交的财政预决算报告，接受本级人民代表大会及其常务委员会的监督。
同一义务下的连续要求记录
-/
def check_177328e32259_30 : Rule :=
  ⟨"非税收入征收、使用和管理情况", ["纳入县级以上人民政府向本级人民代表大会及其常务委员会提交的财政预决算报告", "接受本级人民代表大会及其常务委员会的监督"]⟩
theorem rule_177328e32259_30 (e : Evidence) :
    complete check_177328e32259_30 e = true ↔ e.sameCase = true ∧ e.context check_177328e32259_30.subject = .yes ∧
      (∃ a ∈ check_177328e32259_30.actions, documented check_177328e32259_30 e a = true) ∧
      ∀ a ∈ check_177328e32259_30.actions, e.applicable a = .no ∨ documented check_177328e32259_30 e a = true :=
  complete_iff check_177328e32259_30 e
set_option maxRecDepth 4096 in
example : tests check_177328e32259_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
