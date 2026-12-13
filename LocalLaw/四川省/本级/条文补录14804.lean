import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十六条（节选）　绿化、景观、环卫等公共性用水应当计量缴费，并在指定的公共取水栓取水。
同一义务下的连续要求记录
-/
def check_1bf635de57c3_46 : Rule :=
  ⟨"绿化、景观、环卫等公共性用水", ["计量缴费", "并在指定的公共取水栓取水"]⟩
theorem rule_1bf635de57c3_46 (e : Evidence) :
    complete check_1bf635de57c3_46 e = true ↔ e.sameCase = true ∧ e.context check_1bf635de57c3_46.subject = .yes ∧
      (∃ a ∈ check_1bf635de57c3_46.actions, documented check_1bf635de57c3_46 e a = true) ∧
      ∀ a ∈ check_1bf635de57c3_46.actions, e.applicable a = .no ∨ documented check_1bf635de57c3_46 e a = true :=
  complete_iff check_1bf635de57c3_46 e
set_option maxRecDepth 4096 in
example : tests check_1bf635de57c3_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
