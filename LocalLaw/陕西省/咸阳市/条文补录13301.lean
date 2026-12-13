import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五十一条（节选）　社会监督员应当结合本职工作及时收集、反映与营商环境相关的意见建议等信息，发挥监督作用。
同一义务下的连续要求记录
-/
def check_5ba6611f49a4_51 : Rule :=
  ⟨"社会监督员", ["结合本职工作及时收集、反映与营商环境相关的意见建议等信息", "发挥监督作用"]⟩
theorem rule_5ba6611f49a4_51 (e : Evidence) :
    complete check_5ba6611f49a4_51 e = true ↔ e.sameCase = true ∧ e.context check_5ba6611f49a4_51.subject = .yes ∧
      (∃ a ∈ check_5ba6611f49a4_51.actions, documented check_5ba6611f49a4_51 e a = true) ∧
      ∀ a ∈ check_5ba6611f49a4_51.actions, e.applicable a = .no ∨ documented check_5ba6611f49a4_51 e a = true :=
  complete_iff check_5ba6611f49a4_51 e
set_option maxRecDepth 4096 in
example : tests check_5ba6611f49a4_51 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_6cb0dcf265d9_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_6cb0dcf265d9_3 (e : Evidence) :
    complete check_6cb0dcf265d9_3 e = true ↔ e.sameCase = true ∧ e.context check_6cb0dcf265d9_3.subject = .yes ∧
      (∃ a ∈ check_6cb0dcf265d9_3.actions, documented check_6cb0dcf265d9_3 e a = true) ∧
      ∀ a ∈ check_6cb0dcf265d9_3.actions, e.applicable a = .no ∨ documented check_6cb0dcf265d9_3 e a = true :=
  complete_iff check_6cb0dcf265d9_3 e
set_option maxRecDepth 4096 in
example : tests check_6cb0dcf265d9_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
