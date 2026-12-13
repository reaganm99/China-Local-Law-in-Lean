import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第六十六条（节选）　旅游行业协会应当发挥服务、引导、协调和监督作用，依法维护行业和会员的合法权益和公平竞争秩序，反映行业和会员的合理诉求，制定行业经营规范和服务标准，对其会员的经营行为和服务质量进行自律管理。
同一义务下的连续要求记录
-/
def check_d2e73a7c2a80_66 : Rule :=
  ⟨"旅游行业协会", ["发挥服务、引导、协调和监督作用", "依法维护行业和会员的合法权益和公平竞争秩序", "反映行业和会员的合理诉求", "制定行业经营规范和服务标准", "对其会员的经营行为和服务质量进行自律管理"]⟩
theorem rule_d2e73a7c2a80_66 (e : Evidence) :
    complete check_d2e73a7c2a80_66 e = true ↔ e.sameCase = true ∧ e.context check_d2e73a7c2a80_66.subject = .yes ∧
      (∃ a ∈ check_d2e73a7c2a80_66.actions, documented check_d2e73a7c2a80_66 e a = true) ∧
      ∀ a ∈ check_d2e73a7c2a80_66.actions, e.applicable a = .no ∨ documented check_d2e73a7c2a80_66 e a = true :=
  complete_iff check_d2e73a7c2a80_66 e
set_option maxRecDepth 4096 in
example : tests check_d2e73a7c2a80_66 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推动法治江西建设，为奋力谱写中国式现代化江西篇章提供法治保障。
同一义务下的连续要求记录
-/
def check_797d3d25c0f4_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推动法治江西建设", "为奋力谱写中国式现代化江西篇章提供法治保障"]⟩
theorem rule_797d3d25c0f4_3 (e : Evidence) :
    complete check_797d3d25c0f4_3 e = true ↔ e.sameCase = true ∧ e.context check_797d3d25c0f4_3.subject = .yes ∧
      (∃ a ∈ check_797d3d25c0f4_3.actions, documented check_797d3d25c0f4_3 e a = true) ∧
      ∀ a ∈ check_797d3d25c0f4_3.actions, e.applicable a = .no ∨ documented check_797d3d25c0f4_3 e a = true :=
  complete_iff check_797d3d25c0f4_3 e
set_option maxRecDepth 4096 in
example : tests check_797d3d25c0f4_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第七条（节选）　食品小作坊、小餐饮、小食杂店和食品小摊贩应当依法从事食品生产经营活动，遵守食品安全法律法规和管理制度，对其生产经营的食品安全负责。
同一义务下的连续要求记录
-/
def check_b335a1bc4d0c_7 : Rule :=
  ⟨"食品小作坊、小餐饮、小食杂店和食品小摊贩", ["依法从事食品生产经营活动", "遵守食品安全法律法规和管理制度", "对其生产经营的食品安全负责"]⟩
theorem rule_b335a1bc4d0c_7 (e : Evidence) :
    complete check_b335a1bc4d0c_7 e = true ↔ e.sameCase = true ∧ e.context check_b335a1bc4d0c_7.subject = .yes ∧
      (∃ a ∈ check_b335a1bc4d0c_7.actions, documented check_b335a1bc4d0c_7 e a = true) ∧
      ∀ a ∈ check_b335a1bc4d0c_7.actions, e.applicable a = .no ∨ documented check_b335a1bc4d0c_7 e a = true :=
  complete_iff check_b335a1bc4d0c_7 e
set_option maxRecDepth 4096 in
example : tests check_b335a1bc4d0c_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
