import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十四条（节选）　本市坚持精准治污、科学治污、依法治污，协同推进大气、水、土壤、固体废物、噪声、光、新污染物等污染防治。
并列措施记录核对
-/
def check_8e345b48dcf6_34 : Rule :=
  ⟨"本市坚持精准治污、科学治污、依法治污，协同推进大气、水、土壤、固体废物、噪声、光、新污染物等污染防治。", ["精准治污", "科学治污", "依法治污"], .series⟩
theorem rule_8e345b48dcf6_34 (e : Evidence) :
    review check_8e345b48dcf6_34 e = .recorded ↔ e.scope check_8e345b48dcf6_34.passage = .yes ∧ e.sameCase = .yes ∧
      check_8e345b48dcf6_34.items ≠ [] ∧ (∀ x ∈ check_8e345b48dcf6_34.items, e.item x = .yes) ∧
      relationFact check_8e345b48dcf6_34 e = .yes :=
  recorded_iff check_8e345b48dcf6_34 e
example : tests check_8e345b48dcf6_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十五条（节选）　本市坚持生态惠民、生态利民、生态为民，统筹生态资源保护与合理开发，促进生态产品价值实现，推进绿色共富。
并列措施记录核对
-/
def check_8e345b48dcf6_45 : Rule :=
  ⟨"本市坚持生态惠民、生态利民、生态为民，统筹生态资源保护与合理开发，促进生态产品价值实现，推进绿色共富。", ["生态惠民", "生态利民", "生态为民"], .series⟩
theorem rule_8e345b48dcf6_45 (e : Evidence) :
    review check_8e345b48dcf6_45 e = .recorded ↔ e.scope check_8e345b48dcf6_45.passage = .yes ∧ e.sameCase = .yes ∧
      check_8e345b48dcf6_45.items ≠ [] ∧ (∀ x ∈ check_8e345b48dcf6_45.items, e.item x = .yes) ∧
      relationFact check_8e345b48dcf6_45 e = .yes :=
  recorded_iff check_8e345b48dcf6_45 e
example : tests check_8e345b48dcf6_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
