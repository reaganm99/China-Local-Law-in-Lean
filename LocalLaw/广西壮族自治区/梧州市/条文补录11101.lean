import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第四条（节选）　养犬管理实行政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_de6a1a24cc7b_4 : Rule :=
  ⟨"养犬管理实行政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。", ["政府监管", "养犬人自律", "基层组织参与和社会公众监督相结合"], .link⟩
theorem rule_de6a1a24cc7b_4 (e : Evidence) :
    review check_de6a1a24cc7b_4 e = .recorded ↔ e.scope check_de6a1a24cc7b_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_de6a1a24cc7b_4.items ≠ [] ∧ (∀ x ∈ check_de6a1a24cc7b_4.items, e.item x = .yes) ∧
      relationFact check_de6a1a24cc7b_4 e = .yes :=
  recorded_iff check_de6a1a24cc7b_4 e
example : tests check_de6a1a24cc7b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
