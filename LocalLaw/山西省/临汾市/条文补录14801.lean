import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十条（节选）　城市新区、各类园区、成片开发区域应当按照海绵城市指标要求进行连片建设和全过程管控，推广海绵型建筑与小区、道路与广场、城市绿地、水系保护与修复、地下管网和调蓄设施等工程建设。
同一义务下的连续要求记录
-/
def check_8fd637efd0d6_10 : Rule :=
  ⟨"城市新区、各类园区、成片开发区域", ["按照海绵城市指标要求进行连片建设和全过程管控", "推广海绵型建筑与小区、道路与广场、城市绿地、水系保护与修复、地下管网和调蓄设施等工程建设"]⟩
theorem rule_8fd637efd0d6_10 (e : Evidence) :
    complete check_8fd637efd0d6_10 e = true ↔ e.sameCase = true ∧ e.context check_8fd637efd0d6_10.subject = .yes ∧
      (∃ a ∈ check_8fd637efd0d6_10.actions, documented check_8fd637efd0d6_10 e a = true) ∧
      ∀ a ∈ check_8fd637efd0d6_10.actions, e.applicable a = .no ∨ documented check_8fd637efd0d6_10 e a = true :=
  complete_iff check_8fd637efd0d6_10 e
set_option maxRecDepth 4096 in
example : tests check_8fd637efd0d6_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
