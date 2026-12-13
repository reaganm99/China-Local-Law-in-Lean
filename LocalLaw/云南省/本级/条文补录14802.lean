import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三条（节选）　消费者应当尊重经营者的劳动，依法行使权利。
同一义务下的连续要求记录
-/
def check_213c6e873c81_3 : Rule :=
  ⟨"消费者", ["尊重经营者的劳动", "依法行使权利"]⟩
theorem rule_213c6e873c81_3 (e : Evidence) :
    complete check_213c6e873c81_3 e = true ↔ e.sameCase = true ∧ e.context check_213c6e873c81_3.subject = .yes ∧
      (∃ a ∈ check_213c6e873c81_3.actions, documented check_213c6e873c81_3 e a = true) ∧
      ∀ a ∈ check_213c6e873c81_3.actions, e.applicable a = .no ∨ documented check_213c6e873c81_3 e a = true :=
  complete_iff check_213c6e873c81_3 e
set_option maxRecDepth 4096 in
example : tests check_213c6e873c81_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
