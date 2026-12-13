import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第八条（节选）　全社会应当尊重志愿者及其提供的志愿服务，支持志愿服务活动。
同一义务下的连续要求记录
-/
def check_1baaeea07f40_8 : Rule :=
  ⟨"全社会", ["尊重志愿者及其提供的志愿服务", "支持志愿服务活动"]⟩
theorem rule_1baaeea07f40_8 (e : Evidence) :
    complete check_1baaeea07f40_8 e = true ↔ e.sameCase = true ∧ e.context check_1baaeea07f40_8.subject = .yes ∧
      (∃ a ∈ check_1baaeea07f40_8.actions, documented check_1baaeea07f40_8 e a = true) ∧
      ∀ a ∈ check_1baaeea07f40_8.actions, e.applicable a = .no ∨ documented check_1baaeea07f40_8 e a = true :=
  complete_iff check_1baaeea07f40_8 e
set_option maxRecDepth 4096 in
example : tests check_1baaeea07f40_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
