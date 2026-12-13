import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三条（节选）　优化营商环境应当以市场化、法治化、国际化为原则，以政府职能转变为核心，以创新体制机制为支撑，以经营主体获得感为评价标准，持续打造“盐诚办”营商环境品牌，为各类经营主体投资兴业营造稳定、公平、透明、可预期的营商环境。
同一义务下的连续要求记录
-/
def check_6933ba02e798_3 : Rule :=
  ⟨"优化营商环境", ["以市场化、法治化、国际化为原则", "以政府职能转变为核心", "以创新体制机制为支撑", "以经营主体获得感为评价标准", "持续打造“盐诚办”营商环境品牌", "为各类经营主体投资兴业营造稳定、公平、透明、可预期的营商环境"]⟩
theorem rule_6933ba02e798_3 (e : Evidence) :
    complete check_6933ba02e798_3 e = true ↔ e.sameCase = true ∧ e.context check_6933ba02e798_3.subject = .yes ∧
      (∃ a ∈ check_6933ba02e798_3.actions, documented check_6933ba02e798_3 e a = true) ∧
      ∀ a ∈ check_6933ba02e798_3.actions, e.applicable a = .no ∨ documented check_6933ba02e798_3 e a = true :=
  complete_iff check_6933ba02e798_3 e
set_option maxRecDepth 4096 in
example : tests check_6933ba02e798_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动法治盐城建设，保障在法治轨道上全面推进中国式现代化盐城新实践。
同一义务下的连续要求记录
-/
def check_3cc0e546483a_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动法治盐城建设", "保障在法治轨道上全面推进中国式现代化盐城新实践"]⟩
theorem rule_3cc0e546483a_3 (e : Evidence) :
    complete check_3cc0e546483a_3 e = true ↔ e.sameCase = true ∧ e.context check_3cc0e546483a_3.subject = .yes ∧
      (∃ a ∈ check_3cc0e546483a_3.actions, documented check_3cc0e546483a_3 e a = true) ∧
      ∀ a ∈ check_3cc0e546483a_3.actions, e.applicable a = .no ∨ documented check_3cc0e546483a_3 e a = true :=
  complete_iff check_3cc0e546483a_3 e
set_option maxRecDepth 4096 in
example : tests check_3cc0e546483a_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
