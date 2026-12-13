import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十六条（节选）　快递企业运递快件的专用车辆应当喷涂快递专用标志，依法办理道路运输证。
同一义务下的连续要求记录
-/
def check_0d2d1d5d9e34_46 : Rule :=
  ⟨"快递企业运递快件的专用车辆", ["喷涂快递专用标志", "依法办理道路运输证"]⟩
theorem rule_0d2d1d5d9e34_46 (e : Evidence) :
    complete check_0d2d1d5d9e34_46 e = true ↔ e.sameCase = true ∧ e.context check_0d2d1d5d9e34_46.subject = .yes ∧
      (∃ a ∈ check_0d2d1d5d9e34_46.actions, documented check_0d2d1d5d9e34_46 e a = true) ∧
      ∀ a ∈ check_0d2d1d5d9e34_46.actions, e.applicable a = .no ∨ documented check_0d2d1d5d9e34_46 e a = true :=
  complete_iff check_0d2d1d5d9e34_46 e
set_option maxRecDepth 4096 in
example : tests check_0d2d1d5d9e34_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
