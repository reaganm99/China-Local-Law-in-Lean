import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四条（节选）　订立、变更和履行劳动合同，应当遵循平等自愿、公平公正、协商一致、诚实信用的原则。
并列工作原则逐项记录
-/
def check_99e644f36e45_4 : Rule :=
  ⟨"订立、变更和履行劳动合同，应当遵循平等自愿、公平公正、协商一致、诚实信用的原则。", ["平等自愿", "公平公正", "协商一致", "诚实信用"], .plain⟩
theorem rule_99e644f36e45_4 (e : Evidence) :
    review check_99e644f36e45_4 e = .recorded ↔ e.scope check_99e644f36e45_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_99e644f36e45_4.items ≠ [] ∧ (∀ x ∈ check_99e644f36e45_4.items, e.item x = .yes) ∧
      relationFact check_99e644f36e45_4 e = .yes :=
  recorded_iff check_99e644f36e45_4 e
example : tests check_99e644f36e45_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
