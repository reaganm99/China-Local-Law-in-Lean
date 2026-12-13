import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十五条（节选）　自贸试验区应当以空中、陆上、网上、海上四条丝绸之路建设为支撑，发挥现代综合交通枢纽功能，加强与“一带一路”沿线国家和地区的沟通往来。
同一义务下的连续要求记录
-/
def check_47349151b751_35 : Rule :=
  ⟨"自贸试验区", ["以空中、陆上、网上、海上四条丝绸之路建设为支撑", "发挥现代综合交通枢纽功能", "加强与“一带一路”沿线国家和地区的沟通往来"]⟩
theorem rule_47349151b751_35 (e : Evidence) :
    complete check_47349151b751_35 e = true ↔ e.sameCase = true ∧ e.context check_47349151b751_35.subject = .yes ∧
      (∃ a ∈ check_47349151b751_35.actions, documented check_47349151b751_35 e a = true) ∧
      ∀ a ∈ check_47349151b751_35.actions, e.applicable a = .no ∨ documented check_47349151b751_35 e a = true :=
  complete_iff check_47349151b751_35 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家。
同一义务下的连续要求记录
-/
def check_8f72b9c1c125_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "推进中国特色社会主义法治体系建设", "保障在法治轨道上全面建设社会主义现代化国家"]⟩
theorem rule_8f72b9c1c125_3 (e : Evidence) :
    complete check_8f72b9c1c125_3 e = true ↔ e.sameCase = true ∧ e.context check_8f72b9c1c125_3.subject = .yes ∧
      (∃ a ∈ check_8f72b9c1c125_3.actions, documented check_8f72b9c1c125_3 e a = true) ∧
      ∀ a ∈ check_8f72b9c1c125_3.actions, e.applicable a = .no ∨ documented check_8f72b9c1c125_3 e a = true :=
  complete_iff check_8f72b9c1c125_3 e
set_option maxRecDepth 4096 in
example : tests check_8f72b9c1c125_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十五条（节选）　实验区应当以建设国际化、现代化航空都市为目标，在规划建设中突出交通枢纽特色，加强对多式联运综合性场站、航空货运枢纽、卡车转运中心、保税燃油基地、航空物流配套服务等场站和设施的安排。
同一义务下的连续要求记录
-/
def check_06a9b1e47c9b_15 : Rule :=
  ⟨"实验区", ["以建设国际化、现代化航空都市为目标", "在规划建设中突出交通枢纽特色", "加强对多式联运综合性场站、航空货运枢纽、卡车转运中心、保税燃油基地、航空物流配套服务等场站和设施的安排"]⟩
theorem rule_06a9b1e47c9b_15 (e : Evidence) :
    complete check_06a9b1e47c9b_15 e = true ↔ e.sameCase = true ∧ e.context check_06a9b1e47c9b_15.subject = .yes ∧
      (∃ a ∈ check_06a9b1e47c9b_15.actions, documented check_06a9b1e47c9b_15 e a = true) ∧
      ∀ a ∈ check_06a9b1e47c9b_15.actions, e.applicable a = .no ∨ documented check_06a9b1e47c9b_15 e a = true :=
  complete_iff check_06a9b1e47c9b_15 e
set_option maxRecDepth 4096 in
example : tests check_06a9b1e47c9b_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十九条（节选）　实验区应当围绕航空物流、高端制造和现代服务业，制定发布产业发展指导目录并适时更新。
同一义务下的连续要求记录
-/
def check_06a9b1e47c9b_19 : Rule :=
  ⟨"实验区", ["围绕航空物流、高端制造和现代服务业", "制定发布产业发展指导目录并适时更新"]⟩
theorem rule_06a9b1e47c9b_19 (e : Evidence) :
    complete check_06a9b1e47c9b_19 e = true ↔ e.sameCase = true ∧ e.context check_06a9b1e47c9b_19.subject = .yes ∧
      (∃ a ∈ check_06a9b1e47c9b_19.actions, documented check_06a9b1e47c9b_19 e a = true) ∧
      ∀ a ∈ check_06a9b1e47c9b_19.actions, e.applicable a = .no ∨ documented check_06a9b1e47c9b_19 e a = true :=
  complete_iff check_06a9b1e47c9b_19 e
set_option maxRecDepth 4096 in
example : tests check_06a9b1e47c9b_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十六条（节选）　自主创新示范区应当与郑州航空港经济综合实验区、中国（河南）自由贸易试验区、中国（郑州、洛阳）跨境电子商务综合试验区、国家大数据（河南）综合试验区等国家级战略平台协同发展，推广实施其他国家级战略平台的改革经验和创新政策。
同一义务下的连续要求记录
-/
def check_031ee4911312_36 : Rule :=
  ⟨"自主创新示范区", ["与郑州航空港经济综合实验区、中国（河南）自由贸易试验区、中国（郑州、洛阳）跨境电子商务综合试验区、国家大数据（河南）综合试验区等国家级战略平台协同发展", "推广实施其他国家级战略平台的改革经验和创新政策"]⟩
theorem rule_031ee4911312_36 (e : Evidence) :
    complete check_031ee4911312_36 e = true ↔ e.sameCase = true ∧ e.context check_031ee4911312_36.subject = .yes ∧
      (∃ a ∈ check_031ee4911312_36.actions, documented check_031ee4911312_36 e a = true) ∧
      ∀ a ∈ check_031ee4911312_36.actions, e.applicable a = .no ∨ documented check_031ee4911312_36 e a = true :=
  complete_iff check_031ee4911312_36 e
set_option maxRecDepth 4096 in
example : tests check_031ee4911312_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
