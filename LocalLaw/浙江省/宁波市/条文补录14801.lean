import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十八条（节选）　爱卫会应当组织开展吸烟有害健康的宣传，鼓励创建无烟单位。
同一义务下的连续要求记录
-/
def check_6189c2d16e07_18 : Rule :=
  ⟨"爱卫会", ["组织开展吸烟有害健康的宣传", "鼓励创建无烟单位"]⟩
theorem rule_6189c2d16e07_18 (e : Evidence) :
    complete check_6189c2d16e07_18 e = true ↔ e.sameCase = true ∧ e.context check_6189c2d16e07_18.subject = .yes ∧
      (∃ a ∈ check_6189c2d16e07_18.actions, documented check_6189c2d16e07_18 e a = true) ∧
      ∀ a ∈ check_6189c2d16e07_18.actions, e.applicable a = .no ∨ documented check_6189c2d16e07_18 e a = true :=
  complete_iff check_6189c2d16e07_18 e
set_option maxRecDepth 4096 in
example : tests check_6189c2d16e07_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
