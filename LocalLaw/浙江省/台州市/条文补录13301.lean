import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第二十三条（节选）　乡镇（街道）居家养老服务中心应当通过多种形式，为居家老年人提供本条例第二条第三款规定的服务。
同一义务下的连续要求记录
-/
def check_173307afd12c_23 : Rule :=
  ⟨"乡镇（街道）居家养老服务中心", ["通过多种形式", "为居家老年人提供本条例第二条第三款规定的服务"]⟩
theorem rule_173307afd12c_23 (e : Evidence) :
    complete check_173307afd12c_23 e = true ↔ e.sameCase = true ∧ e.context check_173307afd12c_23.subject = .yes ∧
      (∃ a ∈ check_173307afd12c_23.actions, documented check_173307afd12c_23 e a = true) ∧
      ∀ a ∈ check_173307afd12c_23.actions, e.applicable a = .no ∨ documented check_173307afd12c_23 e a = true :=
  complete_iff check_173307afd12c_23 e
set_option maxRecDepth 4096 in
example : tests check_173307afd12c_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
