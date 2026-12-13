import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三条（节选）　乡村人居环境建设管理坚持政府主导、以人为本、因地制宜、规划先行、建设管理并重的原则。
原则的逐项及关联记录
-/
def check_23f7c63f326b_3 : Rule :=
  ⟨"乡村人居环境建设管理坚持政府主导、以人为本、因地制宜、规划先行、建设管理并重的原则。", ["政府主导", "以人为本", "因地制宜", "规划先行", "建设管理并重"], .link⟩
theorem rule_23f7c63f326b_3 (e : Evidence) :
    review check_23f7c63f326b_3 e = .recorded ↔ e.scope check_23f7c63f326b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_23f7c63f326b_3.items ≠ [] ∧ (∀ x ∈ check_23f7c63f326b_3.items, e.item x = .yes) ∧
      relationFact check_23f7c63f326b_3 e = .yes :=
  recorded_iff check_23f7c63f326b_3 e
example : tests check_23f7c63f326b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
