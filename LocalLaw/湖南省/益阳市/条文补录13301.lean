import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三条（节选）　市人民代表大会及其常务委员会制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完善党委领导、人大主导、政府依托、各方参与的立法工作格局，推动法治益阳建设。
同一义务下的连续要求记录
-/
def check_239aa8b2b51d_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "完善党委领导、人大主导、政府依托、各方参与的立法工作格局", "推动法治益阳建设"]⟩
theorem rule_239aa8b2b51d_3 (e : Evidence) :
    complete check_239aa8b2b51d_3 e = true ↔ e.sameCase = true ∧ e.context check_239aa8b2b51d_3.subject = .yes ∧
      (∃ a ∈ check_239aa8b2b51d_3.actions, documented check_239aa8b2b51d_3 e a = true) ∧
      ∀ a ∈ check_239aa8b2b51d_3.actions, e.applicable a = .no ∨ documented check_239aa8b2b51d_3 e a = true :=
  complete_iff check_239aa8b2b51d_3 e
set_option maxRecDepth 4096 in
example : tests check_239aa8b2b51d_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
