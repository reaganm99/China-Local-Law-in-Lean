import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第四条（节选）　市、县（市、区）人民政府市场监督管理部门以及有关部门应当推行一般经营项目“零成本”开办，提供线上线下咨询、帮办代办服务，推进企业开办服务标准化、规范化。
同一义务下的连续要求记录
-/
def check_cad716ad2233_4 : Rule :=
  ⟨"市、县（市、区）人民政府市场监督管理部门以及有关部门", ["推行一般经营项目“零成本”开办", "提供线上线下咨询、帮办代办服务", "推进企业开办服务标准化、规范化"]⟩
theorem rule_cad716ad2233_4 (e : Evidence) :
    complete check_cad716ad2233_4 e = true ↔ e.sameCase = true ∧ e.context check_cad716ad2233_4.subject = .yes ∧
      (∃ a ∈ check_cad716ad2233_4.actions, documented check_cad716ad2233_4 e a = true) ∧
      ∀ a ∈ check_cad716ad2233_4.actions, e.applicable a = .no ∨ documented check_cad716ad2233_4 e a = true :=
  complete_iff check_cad716ad2233_4 e
set_option maxRecDepth 4096 in
example : tests check_cad716ad2233_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_738e59bdae18_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_738e59bdae18_3 (e : Evidence) :
    complete check_738e59bdae18_3 e = true ↔ e.sameCase = true ∧ e.context check_738e59bdae18_3.subject = .yes ∧
      (∃ a ∈ check_738e59bdae18_3.actions, documented check_738e59bdae18_3 e a = true) ∧
      ∀ a ∈ check_738e59bdae18_3.actions, e.applicable a = .no ∨ documented check_738e59bdae18_3 e a = true :=
  complete_iff check_738e59bdae18_3 e
set_option maxRecDepth 4096 in
example : tests check_738e59bdae18_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
