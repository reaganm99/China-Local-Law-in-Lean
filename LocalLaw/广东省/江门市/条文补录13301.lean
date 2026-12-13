import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进本市高质量发展。
同一义务下的连续要求记录
-/
def check_3fd52927ae36_3 : Rule :=
  ⟨"地方立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进本市高质量发展"]⟩
theorem rule_3fd52927ae36_3 (e : Evidence) :
    complete check_3fd52927ae36_3 e = true ↔ e.sameCase = true ∧ e.context check_3fd52927ae36_3.subject = .yes ∧
      (∃ a ∈ check_3fd52927ae36_3.actions, documented check_3fd52927ae36_3 e a = true) ∧
      ∀ a ∈ check_3fd52927ae36_3.actions, e.applicable a = .no ∨ documented check_3fd52927ae36_3 e a = true :=
  complete_iff check_3fd52927ae36_3 e
set_option maxRecDepth 4096 in
example : tests check_3fd52927ae36_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十一条（节选）　（五）网络运营者应当营造安全健康的网络环境，对未成年人参与网络游戏的时长、内容及游戏消费等制定具体限制措施。
同一义务下的连续要求记录
-/
def check_a3288ac936e8_21 : Rule :=
  ⟨"（五）网络运营者", ["营造安全健康的网络环境", "对未成年人参与网络游戏的时长、内容及游戏消费等制定具体限制措施"]⟩
theorem rule_a3288ac936e8_21 (e : Evidence) :
    complete check_a3288ac936e8_21 e = true ↔ e.sameCase = true ∧ e.context check_a3288ac936e8_21.subject = .yes ∧
      (∃ a ∈ check_a3288ac936e8_21.actions, documented check_a3288ac936e8_21 e a = true) ∧
      ∀ a ∈ check_a3288ac936e8_21.actions, e.applicable a = .no ∨ documented check_a3288ac936e8_21 e a = true :=
  complete_iff check_a3288ac936e8_21 e
set_option maxRecDepth 4096 in
example : tests check_a3288ac936e8_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
