import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第十八条（节选）　百色市、德保县人民政府应当培育发展“德保矮马”区域公用品牌，建立健全品牌运营管理和保护机制，促进区域公用品牌、企业品牌、产品品牌协同发展。
同一义务下的连续要求记录
-/
def check_08596994b7e2_18 : Rule :=
  ⟨"百色市、德保县人民政府", ["培育发展“德保矮马”区域公用品牌", "建立健全品牌运营管理和保护机制", "促进区域公用品牌、企业品牌、产品品牌协同发展"]⟩
theorem rule_08596994b7e2_18 (e : Evidence) :
    complete check_08596994b7e2_18 e = true ↔ e.sameCase = true ∧ e.context check_08596994b7e2_18.subject = .yes ∧
      (∃ a ∈ check_08596994b7e2_18.actions, documented check_08596994b7e2_18 e a = true) ∧
      ∀ a ∈ check_08596994b7e2_18.actions, e.applicable a = .no ∨ documented check_08596994b7e2_18 e a = true :=
  complete_iff check_08596994b7e2_18 e
set_option maxRecDepth 4096 in
example : tests check_08596994b7e2_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，保障在法治轨道上全面建设社会主义现代化国家。
同一义务下的连续要求记录
-/
def check_a34a827487c2_3 : Rule :=
  ⟨"立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "保障在法治轨道上全面建设社会主义现代化国家"]⟩
theorem rule_a34a827487c2_3 (e : Evidence) :
    complete check_a34a827487c2_3 e = true ↔ e.sameCase = true ∧ e.context check_a34a827487c2_3.subject = .yes ∧
      (∃ a ∈ check_a34a827487c2_3.actions, documented check_a34a827487c2_3 e a = true) ∧
      ∀ a ∈ check_a34a827487c2_3.actions, e.applicable a = .no ∨ documented check_a34a827487c2_3 e a = true :=
  complete_iff check_a34a827487c2_3 e
set_option maxRecDepth 4096 in
example : tests check_a34a827487c2_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十三条（节选）　市、县（市、区）人民政府及其文化和旅游主管部门应当结合本市“非物质文化遗产宣传月”以及民族传统节庆、民间民俗重大活动，组织开展非物质文化遗产代表性项目展示、展演和传统工艺品展销等活动。
同一义务下的连续要求记录
-/
def check_7c6bd195432b_13 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化和旅游主管部门", ["结合本市“非物质文化遗产宣传月”以及民族传统节庆、民间民俗重大活动", "组织开展非物质文化遗产代表性项目展示、展演和传统工艺品展销等活动"]⟩
theorem rule_7c6bd195432b_13 (e : Evidence) :
    complete check_7c6bd195432b_13 e = true ↔ e.sameCase = true ∧ e.context check_7c6bd195432b_13.subject = .yes ∧
      (∃ a ∈ check_7c6bd195432b_13.actions, documented check_7c6bd195432b_13 e a = true) ∧
      ∀ a ∈ check_7c6bd195432b_13.actions, e.applicable a = .no ∨ documented check_7c6bd195432b_13 e a = true :=
  complete_iff check_7c6bd195432b_13 e
set_option maxRecDepth 4096 in
example : tests check_7c6bd195432b_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
