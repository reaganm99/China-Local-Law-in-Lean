import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第十六条（节选）　广州市知识产权公共服务平台应当建立健全本市专利信息资源数据中心和专利服务“一站式”办理中心，加强专利信息资源采集、研究和运用，推进专利服务全流程电子化。
同一义务下的连续要求记录
-/
def check_710ef395e3dc_16 : Rule :=
  ⟨"广州市知识产权公共服务平台", ["建立健全本市专利信息资源数据中心和专利服务“一站式”办理中心", "加强专利信息资源采集、研究和运用", "推进专利服务全流程电子化"]⟩
theorem rule_710ef395e3dc_16 (e : Evidence) :
    complete check_710ef395e3dc_16 e = true ↔ e.sameCase = true ∧ e.context check_710ef395e3dc_16.subject = .yes ∧
      (∃ a ∈ check_710ef395e3dc_16.actions, documented check_710ef395e3dc_16 e a = true) ∧
      ∀ a ∈ check_710ef395e3dc_16.actions, e.applicable a = .no ∨ documented check_710ef395e3dc_16 e a = true :=
  complete_iff check_710ef395e3dc_16 e
set_option maxRecDepth 4096 in
example : tests check_710ef395e3dc_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_c864b564e634_3 : Rule :=
  ⟨"制定地方性法规", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_c864b564e634_3 (e : Evidence) :
    complete check_c864b564e634_3 e = true ↔ e.sameCase = true ∧ e.context check_c864b564e634_3.subject = .yes ∧
      (∃ a ∈ check_c864b564e634_3.actions, documented check_c864b564e634_3 e a = true) ∧
      ∀ a ∈ check_c864b564e634_3.actions, e.applicable a = .no ∨ documented check_c864b564e634_3 e a = true :=
  complete_iff check_c864b564e634_3 e
set_option maxRecDepth 4096 in
example : tests check_c864b564e634_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第三条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_74b8b6e1b7e0_3 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_74b8b6e1b7e0_3 (e : Evidence) :
    complete check_74b8b6e1b7e0_3 e = true ↔ e.sameCase = true ∧ e.context check_74b8b6e1b7e0_3.subject = .yes ∧
      (∃ a ∈ check_74b8b6e1b7e0_3.actions, documented check_74b8b6e1b7e0_3 e a = true) ∧
      ∀ a ∈ check_74b8b6e1b7e0_3.actions, e.applicable a = .no ∨ documented check_74b8b6e1b7e0_3 e a = true :=
  complete_iff check_74b8b6e1b7e0_3 e
set_option maxRecDepth 4096 in
example : tests check_74b8b6e1b7e0_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
