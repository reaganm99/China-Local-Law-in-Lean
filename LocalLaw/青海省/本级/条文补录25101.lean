import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_355d2b53d59e_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_355d2b53d59e_3 (e : Evidence) :
    review check_355d2b53d59e_3 e = .recorded ↔ e.scope check_355d2b53d59e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_355d2b53d59e_3.items ≠ [] ∧ (∀ x ∈ check_355d2b53d59e_3.items, e.item x = .yes) ∧
      relationFact check_355d2b53d59e_3 e = .yes :=
  recorded_iff check_355d2b53d59e_3 e
example : tests check_355d2b53d59e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三条（节选）　鼠疫防控坚持预防为主、防治结合的方针，遵循政府负责、分级管理、科学防控、社会参与、有效处置、加强宣传的原则。
明示工作方针与协调关系
-/
def check_58cc30052bb3_3 : Rule :=
  ⟨"鼠疫防控坚持预防为主、防治结合的方针，遵循政府负责、分级管理、科学防控、社会参与、有效处置、加强宣传的原则。", ["预防为主", "防治结合"], .link⟩
theorem rule_58cc30052bb3_3 (e : Evidence) :
    review check_58cc30052bb3_3 e = .recorded ↔ e.scope check_58cc30052bb3_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_58cc30052bb3_3.items ≠ [] ∧ (∀ x ∈ check_58cc30052bb3_3.items, e.item x = .yes) ∧
      relationFact check_58cc30052bb3_3 e = .yes :=
  recorded_iff check_58cc30052bb3_3 e
example : tests check_58cc30052bb3_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
