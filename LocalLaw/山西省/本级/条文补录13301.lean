import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第四条（节选）　企业联合会、企业家协会和行业协会应当代表企业利益，依法维护企业的合法权益，引导企业守法经营，规范企业经营行为，反映企业的建议和要求，为政府决策提供意见和建议，为企业提供信息咨询、人才培训等服务。
同一义务下的连续要求记录
-/
def check_375bd5577111_4 : Rule :=
  ⟨"企业联合会、企业家协会和行业协会", ["代表企业利益", "依法维护企业的合法权益", "引导企业守法经营", "规范企业经营行为", "反映企业的建议和要求", "为政府决策提供意见和建议", "为企业提供信息咨询、人才培训等服务"]⟩
theorem rule_375bd5577111_4 (e : Evidence) :
    complete check_375bd5577111_4 e = true ↔ e.sameCase = true ∧ e.context check_375bd5577111_4.subject = .yes ∧
      (∃ a ∈ check_375bd5577111_4.actions, documented check_375bd5577111_4 e a = true) ∧
      ∀ a ∈ check_375bd5577111_4.actions, e.applicable a = .no ∨ documented check_375bd5577111_4 e a = true :=
  complete_iff check_375bd5577111_4 e
set_option maxRecDepth 4096 in
example : tests check_375bd5577111_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十三条（节选）　哲学社会科学研究机构、高等院校和哲学社会科学研究团体等应当为公众提供哲学社会科学普及作品和服务，促进哲学社会科学研究成果的推广。
同一义务下的连续要求记录
-/
def check_2ea40d7bdc68_13 : Rule :=
  ⟨"哲学社会科学研究机构、高等院校和哲学社会科学研究团体等", ["为公众提供哲学社会科学普及作品和服务", "促进哲学社会科学研究成果的推广"]⟩
theorem rule_2ea40d7bdc68_13 (e : Evidence) :
    complete check_2ea40d7bdc68_13 e = true ↔ e.sameCase = true ∧ e.context check_2ea40d7bdc68_13.subject = .yes ∧
      (∃ a ∈ check_2ea40d7bdc68_13.actions, documented check_2ea40d7bdc68_13 e a = true) ∧
      ∀ a ∈ check_2ea40d7bdc68_13.actions, e.applicable a = .no ∨ documented check_2ea40d7bdc68_13 e a = true :=
  complete_iff check_2ea40d7bdc68_13 e
set_option maxRecDepth 4096 in
example : tests check_2ea40d7bdc68_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动本行政区域法治建设。
同一义务下的连续要求记录
-/
def check_5801dd930fe3_4 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动本行政区域法治建设"]⟩
theorem rule_5801dd930fe3_4 (e : Evidence) :
    complete check_5801dd930fe3_4 e = true ↔ e.sameCase = true ∧ e.context check_5801dd930fe3_4.subject = .yes ∧
      (∃ a ∈ check_5801dd930fe3_4.actions, documented check_5801dd930fe3_4 e a = true) ∧
      ∀ a ∈ check_5801dd930fe3_4.actions, e.applicable a = .no ∨ documented check_5801dd930fe3_4 e a = true :=
  complete_iff check_5801dd930fe3_4 e
set_option maxRecDepth 4096 in
example : tests check_5801dd930fe3_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_d71271ee31c6_4 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_d71271ee31c6_4 (e : Evidence) :
    complete check_d71271ee31c6_4 e = true ↔ e.sameCase = true ∧ e.context check_d71271ee31c6_4.subject = .yes ∧
      (∃ a ∈ check_d71271ee31c6_4.actions, documented check_d71271ee31c6_4 e a = true) ∧
      ∀ a ∈ check_d71271ee31c6_4.actions, e.applicable a = .no ∨ documented check_d71271ee31c6_4 e a = true :=
  complete_iff check_d71271ee31c6_4 e
set_option maxRecDepth 4096 in
example : tests check_d71271ee31c6_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
