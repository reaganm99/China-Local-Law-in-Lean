import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四条（节选）　环境卫生工作实行统一领导、分区负责、专业人员管理和公众参与相结合的原则。
明示工作方针与协调关系
-/
def check_48e1b85af5a7_4 : Rule :=
  ⟨"环境卫生工作实行统一领导、分区负责、专业人员管理和公众参与相结合的原则。", ["统一领导", "分区负责", "专业人员管理和公众参与相结合"], .link⟩
theorem rule_48e1b85af5a7_4 (e : Evidence) :
    review check_48e1b85af5a7_4 e = .recorded ↔ e.scope check_48e1b85af5a7_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_48e1b85af5a7_4.items ≠ [] ∧ (∀ x ∈ check_48e1b85af5a7_4.items, e.item x = .yes) ∧
      relationFact check_48e1b85af5a7_4 e = .yes :=
  recorded_iff check_48e1b85af5a7_4 e
example : tests check_48e1b85af5a7_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
