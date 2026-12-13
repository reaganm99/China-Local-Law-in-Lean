import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第四条（节选）　养犬管理遵循政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_771c48d5516c_4 : Rule :=
  ⟨"养犬管理遵循政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。", ["政府监管", "养犬人自律", "基层组织参与和社会公众监督相结合"], .link⟩
theorem rule_771c48d5516c_4 (e : Evidence) :
    review check_771c48d5516c_4 e = .recorded ↔ e.scope check_771c48d5516c_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_771c48d5516c_4.items ≠ [] ∧ (∀ x ∈ check_771c48d5516c_4.items, e.item x = .yes) ∧
      relationFact check_771c48d5516c_4 e = .yes :=
  recorded_iff check_771c48d5516c_4 e
example : tests check_771c48d5516c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三条（节选）　物业管理遵循业主自治、专业服务、政府监管相结合的原则。
原则的逐项及关联记录
-/
def check_74c4a0b62f43_3 : Rule :=
  ⟨"物业管理遵循业主自治、专业服务、政府监管相结合的原则。", ["业主自治", "专业服务", "政府监管相结合"], .link⟩
theorem rule_74c4a0b62f43_3 (e : Evidence) :
    review check_74c4a0b62f43_3 e = .recorded ↔ e.scope check_74c4a0b62f43_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_74c4a0b62f43_3.items ≠ [] ∧ (∀ x ∈ check_74c4a0b62f43_3.items, e.item x = .yes) ∧
      relationFact check_74c4a0b62f43_3 e = .yes :=
  recorded_iff check_74c4a0b62f43_3 e
example : tests check_74c4a0b62f43_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
