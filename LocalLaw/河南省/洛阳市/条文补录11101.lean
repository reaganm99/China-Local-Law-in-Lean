import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第四条（节选）　新建、改（扩）建、大修城市道路时，其他市政设施应当与其配套，统筹规划、同步建设，按照先地下、后地上的原则进行施工，市政设施行政主管部门负责协调和监督。
先后原则逐项记录
-/
def check_9ed1898c7425_4 : Rule :=
  ⟨"新建、改（扩）建、大修城市道路时，其他市政设施应当与其配套，统筹规划、同步建设，按照先地下、后地上的原则进行施工，市政设施行政主管部门负责协调和监督。", ["先地下", "后地上"], .first⟩
theorem rule_9ed1898c7425_4 (e : Evidence) :
    review check_9ed1898c7425_4 e = .recorded ↔ e.scope check_9ed1898c7425_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_9ed1898c7425_4.items ≠ [] ∧ (∀ x ∈ check_9ed1898c7425_4.items, e.item x = .yes) ∧
      relationFact check_9ed1898c7425_4 e = .yes :=
  recorded_iff check_9ed1898c7425_4 e
example : tests check_9ed1898c7425_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .wrongRelation, .pending] := by rfl

end LocalLaw.Supplement
