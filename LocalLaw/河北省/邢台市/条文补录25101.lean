import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第三条（节选）　住宅小区消防安全管理工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，健全完善基层治理体系，全面夯实住宅小区火灾防控基础。
明示工作方针与协调关系
-/
def check_7ea45063f623_3 : Rule :=
  ⟨"住宅小区消防安全管理工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，健全完善基层治理体系，全面夯实住宅小区火灾防控基础。", ["预防为主", "防消结合"], .link⟩
theorem rule_7ea45063f623_3 (e : Evidence) :
    review check_7ea45063f623_3 e = .recorded ↔ e.scope check_7ea45063f623_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_7ea45063f623_3.items ≠ [] ∧ (∀ x ∈ check_7ea45063f623_3.items, e.item x = .yes) ∧
      relationFact check_7ea45063f623_3 e = .yes :=
  recorded_iff check_7ea45063f623_3 e
example : tests check_7ea45063f623_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
