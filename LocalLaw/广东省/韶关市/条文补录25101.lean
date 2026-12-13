import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文节选
第十三条（节选）　市安全生产监督管理部门负责全市烟花爆竹批发点的布点规划，县(市、区)安全生产监督管理部门负责本行政区烟花爆竹零售点的布点规划，规划布点应当遵循保障安全、统一规划、合理布局、总量控制、适度竞争的原则。
明示工作方针与并列要求
-/
def check_394524b89665_13 : Rule :=
  ⟨"市安全生产监督管理部门负责全市烟花爆竹批发点的布点规划，县(市、区)安全生产监督管理部门负责本行政区烟花爆竹零售点的布点规划，规划布点应当遵循保障安全、统一规划、合理布局、总量控制、适度竞争的原则。", ["保障安全", "统一规划", "合理布局", "总量控制", "适度竞争"], .plain⟩
theorem rule_394524b89665_13 (e : Evidence) :
    review check_394524b89665_13 e = .recorded ↔ e.scope check_394524b89665_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_394524b89665_13.items ≠ [] ∧ (∀ x ∈ check_394524b89665_13.items, e.item x = .yes) ∧
      relationFact check_394524b89665_13 e = .yes :=
  recorded_iff check_394524b89665_13 e
example : tests check_394524b89665_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
