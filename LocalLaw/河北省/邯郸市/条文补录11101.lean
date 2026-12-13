import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第五条（节选）　市政设施管理实行统一规划、配套建设、协调发展、方便群众和规划、建设、养护维修、管理并重的原则。
原则的逐项及关联记录
-/
def check_5357dddde63f_5 : Rule :=
  ⟨"市政设施管理实行统一规划、配套建设、协调发展、方便群众和规划、建设、养护维修、管理并重的原则。", ["统一规划", "配套建设", "协调发展", "方便群众和规划", "建设", "养护维修", "管理并重"], .link⟩
theorem rule_5357dddde63f_5 (e : Evidence) :
    review check_5357dddde63f_5 e = .recorded ↔ e.scope check_5357dddde63f_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_5357dddde63f_5.items ≠ [] ∧ (∀ x ∈ check_5357dddde63f_5.items, e.item x = .yes) ∧
      relationFact check_5357dddde63f_5 e = .yes :=
  recorded_iff check_5357dddde63f_5 e
example : tests check_5357dddde63f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
