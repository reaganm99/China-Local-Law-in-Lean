import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十九条（节选）　有关县(市)人民政府接到报告后应当依法处置，采取措施开展援救。
同一义务下的连续要求记录
-/
def check_9fa4ed44f19b_59 : Rule :=
  ⟨"有关县(市)人民政府接到报告后", ["依法处置", "采取措施开展援救"]⟩
theorem rule_9fa4ed44f19b_59 (e : Evidence) :
    complete check_9fa4ed44f19b_59 e = true ↔ e.sameCase = true ∧ e.context check_9fa4ed44f19b_59.subject = .yes ∧
      (∃ a ∈ check_9fa4ed44f19b_59.actions, documented check_9fa4ed44f19b_59 e a = true) ∧
      ∀ a ∈ check_9fa4ed44f19b_59.actions, e.applicable a = .no ∨ documented check_9fa4ed44f19b_59 e a = true :=
  complete_iff check_9fa4ed44f19b_59 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ed44f19b_59 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
