import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三条（节选）　本市立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上推进宁德高质量发展。
同一义务下的连续要求记录
-/
def check_be098a8d2e5b_3 : Rule :=
  ⟨"本市立法", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "保障在法治轨道上推进宁德高质量发展"]⟩
theorem rule_be098a8d2e5b_3 (e : Evidence) :
    complete check_be098a8d2e5b_3 e = true ↔ e.sameCase = true ∧ e.context check_be098a8d2e5b_3.subject = .yes ∧
      (∃ a ∈ check_be098a8d2e5b_3.actions, documented check_be098a8d2e5b_3 e a = true) ∧
      ∀ a ∈ check_be098a8d2e5b_3.actions, e.applicable a = .no ∨ documented check_be098a8d2e5b_3 e a = true :=
  complete_iff check_be098a8d2e5b_3 e
set_option maxRecDepth 4096 in
example : tests check_be098a8d2e5b_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第三条（节选）　矛盾纠纷多元化解工作应当坚持和发展新时代“枫桥经验”，遵循公平合法、属地管理、分级负责、预防在前、调解优先、自愿平等、高效便民的原则。
同一义务下的连续要求记录
-/
def check_cc412dd96e5b_3 : Rule :=
  ⟨"矛盾纠纷多元化解工作", ["坚持和发展新时代“枫桥经验”", "遵循公平合法、属地管理、分级负责、预防在前、调解优先、自愿平等、高效便民的原则"]⟩
theorem rule_cc412dd96e5b_3 (e : Evidence) :
    complete check_cc412dd96e5b_3 e = true ↔ e.sameCase = true ∧ e.context check_cc412dd96e5b_3.subject = .yes ∧
      (∃ a ∈ check_cc412dd96e5b_3.actions, documented check_cc412dd96e5b_3 e a = true) ∧
      ∀ a ∈ check_cc412dd96e5b_3.actions, e.applicable a = .no ∨ documented check_cc412dd96e5b_3 e a = true :=
  complete_iff check_cc412dd96e5b_3 e
set_option maxRecDepth 4096 in
example : tests check_cc412dd96e5b_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
