import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第五十条（节选）　渔政、渔港监督等执法人员执行职务必须两人以上，并严格按规定着装、佩戴标志、出示证件。
同一义务下的连续要求记录
-/
def check_4b4d8eff6f11_50 : Rule :=
  ⟨"渔政、渔港监督等执法人员执行职务", ["两人以上", "并严格按规定着装、佩戴标志、出示证件"]⟩
theorem rule_4b4d8eff6f11_50 (e : Evidence) :
    complete check_4b4d8eff6f11_50 e = true ↔ e.sameCase = true ∧ e.context check_4b4d8eff6f11_50.subject = .yes ∧
      (∃ a ∈ check_4b4d8eff6f11_50.actions, documented check_4b4d8eff6f11_50 e a = true) ∧
      ∀ a ∈ check_4b4d8eff6f11_50.actions, e.applicable a = .no ∨ documented check_4b4d8eff6f11_50 e a = true :=
  complete_iff check_4b4d8eff6f11_50 e
set_option maxRecDepth 4096 in
example : tests check_4b4d8eff6f11_50 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
