import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_de3dc0281809_73 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_de3dc0281809_73 (e : Evidence) :
    review check_de3dc0281809_73 e = .recorded ↔ e.scope check_de3dc0281809_73.passage = .yes ∧ e.sameCase = .yes ∧
      check_de3dc0281809_73.items ≠ [] ∧ (∀ x ∈ check_de3dc0281809_73.items, e.item x = .yes) ∧
      relationFact check_de3dc0281809_73 e = .yes :=
  recorded_iff check_de3dc0281809_73 e
example : tests check_de3dc0281809_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十八条（节选）　对于验收涉及的测绘工作，实行一次委托、联合测绘、成果共享。
并列措施记录核对
-/
def check_69cd73b828e4_18 : Rule :=
  ⟨"对于验收涉及的测绘工作，实行一次委托、联合测绘、成果共享。", ["一次委托", "联合测绘", "成果共享"], .series⟩
theorem rule_69cd73b828e4_18 (e : Evidence) :
    review check_69cd73b828e4_18 e = .recorded ↔ e.scope check_69cd73b828e4_18.passage = .yes ∧ e.sameCase = .yes ∧
      check_69cd73b828e4_18.items ≠ [] ∧ (∀ x ∈ check_69cd73b828e4_18.items, e.item x = .yes) ∧
      relationFact check_69cd73b828e4_18 e = .yes :=
  recorded_iff check_69cd73b828e4_18 e
example : tests check_69cd73b828e4_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
