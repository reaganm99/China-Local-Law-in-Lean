import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第三十三条（节选）　非机动车应当在规定的地点、时段，按照规定的方向有序停放。
同一义务下的连续要求记录
-/
def check_abb0fd635a27_33 : Rule :=
  ⟨"非机动车", ["在规定的地点、时段", "按照规定的方向有序停放"]⟩
theorem rule_abb0fd635a27_33 (e : Evidence) :
    complete check_abb0fd635a27_33 e = true ↔ e.sameCase = true ∧ e.context check_abb0fd635a27_33.subject = .yes ∧
      (∃ a ∈ check_abb0fd635a27_33.actions, documented check_abb0fd635a27_33 e a = true) ∧
      ∀ a ∈ check_abb0fd635a27_33.actions, e.applicable a = .no ∨ documented check_abb0fd635a27_33 e a = true :=
  complete_iff check_abb0fd635a27_33 e
set_option maxRecDepth 4096 in
example : tests check_abb0fd635a27_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
