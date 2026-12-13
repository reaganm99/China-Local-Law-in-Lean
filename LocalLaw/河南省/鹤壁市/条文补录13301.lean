import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，倡导和弘扬社会主义核心价值观，保障在法治轨道上推进鹤壁高质量发展。
同一义务下的连续要求记录
-/
def check_5839faa4836e_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "倡导和弘扬社会主义核心价值观", "保障在法治轨道上推进鹤壁高质量发展"]⟩
theorem rule_5839faa4836e_3 (e : Evidence) :
    complete check_5839faa4836e_3 e = true ↔ e.sameCase = true ∧ e.context check_5839faa4836e_3.subject = .yes ∧
      (∃ a ∈ check_5839faa4836e_3.actions, documented check_5839faa4836e_3 e a = true) ∧
      ∀ a ∈ check_5839faa4836e_3.actions, e.applicable a = .no ∨ documented check_5839faa4836e_3 e a = true :=
  complete_iff check_5839faa4836e_3 e
set_option maxRecDepth 4096 in
example : tests check_5839faa4836e_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
