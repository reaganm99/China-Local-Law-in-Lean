import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_90a8829823c6_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_90a8829823c6_3 (e : Evidence) :
    complete check_90a8829823c6_3 e = true ↔ e.sameCase = true ∧ e.context check_90a8829823c6_3.subject = .yes ∧
      (∃ a ∈ check_90a8829823c6_3.actions, documented check_90a8829823c6_3 e a = true) ∧
      ∀ a ∈ check_90a8829823c6_3.actions, e.applicable a = .no ∨ documented check_90a8829823c6_3 e a = true :=
  complete_iff check_90a8829823c6_3 e
set_option maxRecDepth 4096 in
example : tests check_90a8829823c6_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十七条（节选）　有关部门应当依托“12345政府服务热线”等平台，建立不文明行为投诉、举报和反馈工作机制。
同一义务下的连续要求记录
-/
def check_d5f9d5512713_17 : Rule :=
  ⟨"有关部门", ["依托“12345政府服务热线”等平台", "建立不文明行为投诉、举报和反馈工作机制"]⟩
theorem rule_d5f9d5512713_17 (e : Evidence) :
    complete check_d5f9d5512713_17 e = true ↔ e.sameCase = true ∧ e.context check_d5f9d5512713_17.subject = .yes ∧
      (∃ a ∈ check_d5f9d5512713_17.actions, documented check_d5f9d5512713_17 e a = true) ∧
      ∀ a ∈ check_d5f9d5512713_17.actions, e.applicable a = .no ∨ documented check_d5f9d5512713_17 e a = true :=
  complete_iff check_d5f9d5512713_17 e
set_option maxRecDepth 4096 in
example : tests check_d5f9d5512713_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
