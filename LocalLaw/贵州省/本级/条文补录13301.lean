import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二条（节选）　各级人大常委会应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使人事任免权。
同一义务下的连续要求记录
-/
def check_9cd7689d1c35_2 : Rule :=
  ⟨"各级人大常委会", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "依照宪法和法律规定行使人事任免权"]⟩
theorem rule_9cd7689d1c35_2 (e : Evidence) :
    complete check_9cd7689d1c35_2 e = true ↔ e.sameCase = true ∧ e.context check_9cd7689d1c35_2.subject = .yes ∧
      (∃ a ∈ check_9cd7689d1c35_2.actions, documented check_9cd7689d1c35_2 e a = true) ∧
      ∀ a ∈ check_9cd7689d1c35_2.actions, e.applicable a = .no ∨ documented check_9cd7689d1c35_2 e a = true :=
  complete_iff check_9cd7689d1c35_2 e
set_option maxRecDepth 4096 in
example : tests check_9cd7689d1c35_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第四十六条（节选）　城市市容和环境卫生行政部门、城市综合行政执法部门和其他有关行政部门及其工作人员应当履行监督管理职责，依法受理单位和个人的申请事项以及对有损市容环境卫生行为的投诉，依法查处违法行为。
同一义务下的连续要求记录
-/
def check_6e072db017af_46 : Rule :=
  ⟨"城市市容和环境卫生行政部门、城市综合行政执法部门和其他有关行政部门及其工作人员", ["履行监督管理职责", "依法受理单位和个人的申请事项以及对有损市容环境卫生行为的投诉", "依法查处违法行为"]⟩
theorem rule_6e072db017af_46 (e : Evidence) :
    complete check_6e072db017af_46 e = true ↔ e.sameCase = true ∧ e.context check_6e072db017af_46.subject = .yes ∧
      (∃ a ∈ check_6e072db017af_46.actions, documented check_6e072db017af_46 e a = true) ∧
      ∀ a ∈ check_6e072db017af_46.actions, e.applicable a = .no ∨ documented check_6e072db017af_46 e a = true :=
  complete_iff check_6e072db017af_46 e
set_option maxRecDepth 4096 in
example : tests check_6e072db017af_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照《中国工会章程》独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_43176c0f8570_4 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照《中国工会章程》独立自主地开展工作"]⟩
theorem rule_43176c0f8570_4 (e : Evidence) :
    complete check_43176c0f8570_4 e = true ↔ e.sameCase = true ∧ e.context check_43176c0f8570_4.subject = .yes ∧
      (∃ a ∈ check_43176c0f8570_4.actions, documented check_43176c0f8570_4 e a = true) ∧
      ∀ a ∈ check_43176c0f8570_4.actions, e.applicable a = .no ∨ documented check_43176c0f8570_4 e a = true :=
  complete_iff check_43176c0f8570_4 e
set_option maxRecDepth 4096 in
example : tests check_43176c0f8570_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
