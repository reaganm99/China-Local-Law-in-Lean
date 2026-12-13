import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十二条（节选）　热线实行一号对外、集中受理、归口办理、分级负责、限时办结、监督问责的工作机制。
陈述事项逐项核实
-/
def check_91d11344c4e4_12 : Rule :=
  ⟨"热线实行一号对外、集中受理、归口办理、分级负责、限时办结、监督问责的工作机制。", ["一号对外", "集中受理", "归口办理", "分级负责", "限时办结", "监督问责"], .series⟩
theorem rule_91d11344c4e4_12 (e : Evidence) :
    review check_91d11344c4e4_12 e = .recorded ↔ e.scope check_91d11344c4e4_12.passage = .yes ∧ e.sameCase = .yes ∧
      check_91d11344c4e4_12.items ≠ [] ∧ (∀ x ∈ check_91d11344c4e4_12.items, e.item x = .yes) ∧
      relationFact check_91d11344c4e4_12 e = .yes :=
  recorded_iff check_91d11344c4e4_12 e
example : tests check_91d11344c4e4_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
