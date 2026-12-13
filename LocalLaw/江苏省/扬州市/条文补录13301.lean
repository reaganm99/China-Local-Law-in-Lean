import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，对标国际高标准市场规则体系，以市场主体需求为导向，以政府转变职能为核心，以创新体制机制为支撑，以市场主体获得感为主要评价标准，持续打造“好地方、事好办”营商环境品牌，为各类市场主体投资兴业营造稳定、公平、透明、可预期的营商环境。
同一义务下的连续要求记录
-/
def check_e58a39aaac9d_3 : Rule :=
  ⟨"优化营商环境", ["坚持市场化、法治化、国际化原则", "对标国际高标准市场规则体系", "以市场主体需求为导向", "以政府转变职能为核心", "以创新体制机制为支撑", "以市场主体获得感为主要评价标准", "持续打造“好地方、事好办”营商环境品牌", "为各类市场主体投资兴业营造稳定、公平、透明、可预期的营商环境"]⟩
theorem rule_e58a39aaac9d_3 (e : Evidence) :
    complete check_e58a39aaac9d_3 e = true ↔ e.sameCase = true ∧ e.context check_e58a39aaac9d_3.subject = .yes ∧
      (∃ a ∈ check_e58a39aaac9d_3.actions, documented check_e58a39aaac9d_3 e a = true) ∧
      ∀ a ∈ check_e58a39aaac9d_3.actions, e.applicable a = .no ∨ documented check_e58a39aaac9d_3 e a = true :=
  complete_iff check_e58a39aaac9d_3 e
set_option maxRecDepth 4096 in
example : tests check_e58a39aaac9d_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动法治扬州建设，保障在法治轨道上全面推进中国式现代化扬州新实践。
同一义务下的连续要求记录
-/
def check_3416fc61315e_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动法治扬州建设", "保障在法治轨道上全面推进中国式现代化扬州新实践"]⟩
theorem rule_3416fc61315e_3 (e : Evidence) :
    complete check_3416fc61315e_3 e = true ↔ e.sameCase = true ∧ e.context check_3416fc61315e_3.subject = .yes ∧
      (∃ a ∈ check_3416fc61315e_3.actions, documented check_3416fc61315e_3 e a = true) ∧
      ∀ a ∈ check_3416fc61315e_3.actions, e.applicable a = .no ∨ documented check_3416fc61315e_3 e a = true :=
  complete_iff check_3416fc61315e_3 e
set_option maxRecDepth 4096 in
example : tests check_3416fc61315e_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第七条（节选）　大运河文化遗产保护、传承和利用应当与共建“一带一路”倡议、长江经济带发展、长三角一体化发展、大运河文化带和大运河国家文化公园建设等战略紧密衔接、统筹联动，强化协同发展。
同一义务下的连续要求记录
-/
def check_cf5176a3d232_7 : Rule :=
  ⟨"大运河文化遗产保护、传承和利用", ["与共建“一带一路”倡议、长江经济带发展、长三角一体化发展、大运河文化带和大运河国家文化公园建设等战略紧密衔接、统筹联动", "强化协同发展"]⟩
theorem rule_cf5176a3d232_7 (e : Evidence) :
    complete check_cf5176a3d232_7 e = true ↔ e.sameCase = true ∧ e.context check_cf5176a3d232_7.subject = .yes ∧
      (∃ a ∈ check_cf5176a3d232_7.actions, documented check_cf5176a3d232_7 e a = true) ∧
      ∀ a ∈ check_cf5176a3d232_7.actions, e.applicable a = .no ∨ documented check_cf5176a3d232_7 e a = true :=
  complete_iff check_cf5176a3d232_7 e
set_option maxRecDepth 4096 in
example : tests check_cf5176a3d232_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
