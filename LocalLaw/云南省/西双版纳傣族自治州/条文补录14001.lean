import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁工作纳入国民经济和社会发展规划，加大财政投入，加强基础设施建设，建立健全考核评价机制。
同一义务下的连续要求记录
-/
def check_7444f6a4f3d9_4 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对乡村清洁工作的领导", "将乡村清洁工作纳入国民经济和社会发展规划", "加大财政投入", "加强基础设施建设", "建立健全考核评价机制"]⟩
theorem rule_7444f6a4f3d9_4 (e : Evidence) :
    complete check_7444f6a4f3d9_4 e = true ↔ e.sameCase = true ∧ e.context check_7444f6a4f3d9_4.subject = .yes ∧
      (∃ a ∈ check_7444f6a4f3d9_4.actions, documented check_7444f6a4f3d9_4 e a = true) ∧
      ∀ a ∈ check_7444f6a4f3d9_4.actions, e.applicable a = .no ∨ documented check_7444f6a4f3d9_4 e a = true :=
  complete_iff check_7444f6a4f3d9_4 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第九条（节选）　村（居）民委员会、村（居）民小组应当通过村规民约、居民公约等方式约定乡村清洁管理制度，组织指导本区域村（居）民按照规定实施垃圾源头减量、分类投放，开展村道路、广场、沟渠、河流等公共区域的环境整治和净化绿化亮化美化。
同一义务下的连续要求记录
-/
def check_7444f6a4f3d9_9 : Rule :=
  ⟨"村（居）民委员会、村（居）民小组", ["通过村规民约、居民公约等方式约定乡村清洁管理制度", "组织指导本区域村（居）民按照规定实施垃圾源头减量、分类投放", "开展村道路、广场、沟渠、河流等公共区域的环境整治和净化绿化亮化美化"]⟩
theorem rule_7444f6a4f3d9_9 (e : Evidence) :
    complete check_7444f6a4f3d9_9 e = true ↔ e.sameCase = true ∧ e.context check_7444f6a4f3d9_9.subject = .yes ∧
      (∃ a ∈ check_7444f6a4f3d9_9.actions, documented check_7444f6a4f3d9_9 e a = true) ∧
      ∀ a ∈ check_7444f6a4f3d9_9.actions, e.applicable a = .no ∨ documented check_7444f6a4f3d9_9 e a = true :=
  complete_iff check_7444f6a4f3d9_9 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十二条（节选）　县（市）人民政府、乡（镇）人民政府、街道办事处、农场社区管委会应当推进辖区内集贸市场、旅游景点和人口集中居住区生活污水集中处理设施和公共卫生厕所的规划建设，支持村（居）民按照要求建设卫生户厕。
同一义务下的连续要求记录
-/
def check_7444f6a4f3d9_12 : Rule :=
  ⟨"县（市）人民政府、乡（镇）人民政府、街道办事处、农场社区管委会", ["推进辖区内集贸市场、旅游景点和人口集中居住区生活污水集中处理设施和公共卫生厕所的规划建设", "支持村（居）民按照要求建设卫生户厕"]⟩
theorem rule_7444f6a4f3d9_12 (e : Evidence) :
    complete check_7444f6a4f3d9_12 e = true ↔ e.sameCase = true ∧ e.context check_7444f6a4f3d9_12.subject = .yes ∧
      (∃ a ∈ check_7444f6a4f3d9_12.actions, documented check_7444f6a4f3d9_12 e a = true) ∧
      ∀ a ∈ check_7444f6a4f3d9_12.actions, e.applicable a = .no ∨ documented check_7444f6a4f3d9_12 e a = true :=
  complete_iff check_7444f6a4f3d9_12 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第二十条（节选）　县（市）人民政府、乡（镇）人民政府、街道办事处、农场社区管委会应当建立乡村清洁监督举报制度，设立公布举报信箱、投诉电话，及时处理回应举报投诉。
同一义务下的连续要求记录
-/
def check_7444f6a4f3d9_20 : Rule :=
  ⟨"县（市）人民政府、乡（镇）人民政府、街道办事处、农场社区管委会", ["建立乡村清洁监督举报制度", "设立公布举报信箱、投诉电话", "及时处理回应举报投诉"]⟩
theorem rule_7444f6a4f3d9_20 (e : Evidence) :
    complete check_7444f6a4f3d9_20 e = true ↔ e.sameCase = true ∧ e.context check_7444f6a4f3d9_20.subject = .yes ∧
      (∃ a ∈ check_7444f6a4f3d9_20.actions, documented check_7444f6a4f3d9_20 e a = true) ∧
      ∀ a ∈ check_7444f6a4f3d9_20.actions, e.applicable a = .no ∨ documented check_7444f6a4f3d9_20 e a = true :=
  complete_iff check_7444f6a4f3d9_20 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
