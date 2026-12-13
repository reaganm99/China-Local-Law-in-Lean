import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关主管部门应当鼓励茶叶生产经营主体依法使用“凤凰单丛（枞）茶”“岭头单丛茶”“凤凰单丛”“潮州单丛茶”等国家地理标志主管部门批准、注册、登记的地理标志，支持做强做优知名子品牌和企业产品品牌。
同一义务下的连续要求记录
-/
def check_11821b26a3c3_33 : Rule :=
  ⟨"市、县（区）人民政府及其有关主管部门", ["鼓励茶叶生产经营主体依法使用“凤凰单丛（枞）茶”“岭头单丛茶”“凤凰单丛”“潮州单丛茶”等国家地理标志主管部门批准、注册、登记的地理标志", "支持做强做优知名子品牌和企业产品品牌"]⟩
theorem rule_11821b26a3c3_33 (e : Evidence) :
    complete check_11821b26a3c3_33 e = true ↔ e.sameCase = true ∧ e.context check_11821b26a3c3_33.subject = .yes ∧
      (∃ a ∈ check_11821b26a3c3_33.actions, documented check_11821b26a3c3_33 e a = true) ∧
      ∀ a ∈ check_11821b26a3c3_33.actions, e.applicable a = .no ∨ documented check_11821b26a3c3_33 e a = true :=
  complete_iff check_11821b26a3c3_33 e
set_option maxRecDepth 4096 in
example : tests check_11821b26a3c3_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_03071e0ac407_3 : Rule :=
  ⟨"制定地方性法规", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_03071e0ac407_3 (e : Evidence) :
    complete check_03071e0ac407_3 e = true ↔ e.sameCase = true ∧ e.context check_03071e0ac407_3.subject = .yes ∧
      (∃ a ∈ check_03071e0ac407_3.actions, documented check_03071e0ac407_3 e a = true) ∧
      ∀ a ∈ check_03071e0ac407_3.actions, e.applicable a = .no ∨ documented check_03071e0ac407_3 e a = true :=
  complete_iff check_03071e0ac407_3 e
set_option maxRecDepth 4096 in
example : tests check_03071e0ac407_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
