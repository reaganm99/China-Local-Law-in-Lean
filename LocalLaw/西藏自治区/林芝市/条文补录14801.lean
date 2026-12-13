import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第十六条（节选）　出租人、承租人应当依法签订书面房屋租赁合同，按照规定明确双方的安全管理责任。
同一义务下的连续要求记录
-/
def check_f4fe4f2bf951_16 : Rule :=
  ⟨"出租人、承租人", ["依法签订书面房屋租赁合同", "按照规定明确双方的安全管理责任"]⟩
theorem rule_f4fe4f2bf951_16 (e : Evidence) :
    complete check_f4fe4f2bf951_16 e = true ↔ e.sameCase = true ∧ e.context check_f4fe4f2bf951_16.subject = .yes ∧
      (∃ a ∈ check_f4fe4f2bf951_16.actions, documented check_f4fe4f2bf951_16 e a = true) ∧
      ∀ a ∈ check_f4fe4f2bf951_16.actions, e.applicable a = .no ∨ documented check_f4fe4f2bf951_16 e a = true :=
  complete_iff check_f4fe4f2bf951_16 e
set_option maxRecDepth 4096 in
example : tests check_f4fe4f2bf951_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
