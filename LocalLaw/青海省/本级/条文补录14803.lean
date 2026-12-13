import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四条（节选）　道路运输管理应当遵循公平、公正、公开和便民的原则，维护统一开放、公平竞争、规范有序的道路运输市场秩序。
同一义务下的连续要求记录
-/
def check_2b44766a6920_4 : Rule :=
  ⟨"道路运输管理", ["遵循公平、公正、公开和便民的原则", "维护统一开放、公平竞争、规范有序的道路运输市场秩序"]⟩
theorem rule_2b44766a6920_4 (e : Evidence) :
    complete check_2b44766a6920_4 e = true ↔ e.sameCase = true ∧ e.context check_2b44766a6920_4.subject = .yes ∧
      (∃ a ∈ check_2b44766a6920_4.actions, documented check_2b44766a6920_4 e a = true) ∧
      ∀ a ∈ check_2b44766a6920_4.actions, e.applicable a = .no ∨ documented check_2b44766a6920_4 e a = true :=
  complete_iff check_2b44766a6920_4 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
