import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十七条（节选）　机动车驾驶人应当按照告示牌的要求，在规定时间内有序临时停车。
同一义务下的连续要求记录
-/
def check_ea365291c51e_27 : Rule :=
  ⟨"机动车驾驶人", ["按照告示牌的要求", "在规定时间内有序临时停车"]⟩
theorem rule_ea365291c51e_27 (e : Evidence) :
    complete check_ea365291c51e_27 e = true ↔ e.sameCase = true ∧ e.context check_ea365291c51e_27.subject = .yes ∧
      (∃ a ∈ check_ea365291c51e_27.actions, documented check_ea365291c51e_27 e a = true) ∧
      ∀ a ∈ check_ea365291c51e_27.actions, e.applicable a = .no ∨ documented check_ea365291c51e_27 e a = true :=
  complete_iff check_ea365291c51e_27 e
set_option maxRecDepth 4096 in
example : tests check_ea365291c51e_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
