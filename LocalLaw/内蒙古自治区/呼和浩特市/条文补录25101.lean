import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第十二条（节选）　烟花爆竹零售点设置应当遵循统一规划、保障安全、合理布局、严格控制的原则。
明示工作方针与并列要求
-/
def check_f589ed6a6f43_12 : Rule :=
  ⟨"烟花爆竹零售点设置应当遵循统一规划、保障安全、合理布局、严格控制的原则。", ["统一规划", "保障安全", "合理布局", "严格控制"], .plain⟩
theorem rule_f589ed6a6f43_12 (e : Evidence) :
    review check_f589ed6a6f43_12 e = .recorded ↔ e.scope check_f589ed6a6f43_12.passage = .yes ∧ e.sameCase = .yes ∧
      check_f589ed6a6f43_12.items ≠ [] ∧ (∀ x ∈ check_f589ed6a6f43_12.items, e.item x = .yes) ∧
      relationFact check_f589ed6a6f43_12 e = .yes :=
  recorded_iff check_f589ed6a6f43_12 e
example : tests check_f589ed6a6f43_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
