import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家。
同一义务下的连续要求记录
-/
def check_8d2ac0144783_4 : Rule :=
  ⟨"制定地方性法规", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进中国特色社会主义法治体系建设", "保障在法治轨道上全面建设社会主义现代化国家"]⟩
theorem rule_8d2ac0144783_4 (e : Evidence) :
    complete check_8d2ac0144783_4 e = true ↔ e.sameCase = true ∧ e.context check_8d2ac0144783_4.subject = .yes ∧
      (∃ a ∈ check_8d2ac0144783_4.actions, documented check_8d2ac0144783_4 e a = true) ∧
      ∀ a ∈ check_8d2ac0144783_4.actions, e.applicable a = .no ∨ documented check_8d2ac0144783_4 e a = true :=
  complete_iff check_8d2ac0144783_4 e
set_option maxRecDepth 4096 in
example : tests check_8d2ac0144783_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三条（节选）　北京城乡规划和建设应当依据城市战略定位，体现为中央党政军领导机关的工作服务，为国家的国际交往服务，为科技、文化和教育发展服务，为改善人民群众生活服务的要求。
同一义务下的连续要求记录
-/
def check_6265f046b122_3 : Rule :=
  ⟨"北京城乡规划和建设", ["依据城市战略定位", "体现为中央党政军领导机关的工作服务", "为国家的国际交往服务", "为科技、文化和教育发展服务", "为改善人民群众生活服务的要求"]⟩
theorem rule_6265f046b122_3 (e : Evidence) :
    complete check_6265f046b122_3 e = true ↔ e.sameCase = true ∧ e.context check_6265f046b122_3.subject = .yes ∧
      (∃ a ∈ check_6265f046b122_3.actions, documented check_6265f046b122_3 e a = true) ∧
      ∀ a ∈ check_6265f046b122_3.actions, e.applicable a = .no ∨ documented check_6265f046b122_3 e a = true :=
  complete_iff check_6265f046b122_3 e
set_option maxRecDepth 4096 in
example : tests check_6265f046b122_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_b6dee3f2f244_4 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_b6dee3f2f244_4 (e : Evidence) :
    complete check_b6dee3f2f244_4 e = true ↔ e.sameCase = true ∧ e.context check_b6dee3f2f244_4.subject = .yes ∧
      (∃ a ∈ check_b6dee3f2f244_4.actions, documented check_b6dee3f2f244_4 e a = true) ∧
      ∀ a ∈ check_b6dee3f2f244_4.actions, e.applicable a = .no ∨ documented check_b6dee3f2f244_4 e a = true :=
  complete_iff check_b6dee3f2f244_4 e
set_option maxRecDepth 4096 in
example : tests check_b6dee3f2f244_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
