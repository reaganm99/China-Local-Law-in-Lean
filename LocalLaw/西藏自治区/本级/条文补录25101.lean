import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第四条（节选）　非物质文化遗产保护工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导和社会参与并重的原则。
明示工作方针与并列要求
-/
def check_2f78473c90f6_4 : Rule :=
  ⟨"非物质文化遗产保护工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导和社会参与并重的原则。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_2f78473c90f6_4 (e : Evidence) :
    review check_2f78473c90f6_4 e = .recorded ↔ e.scope check_2f78473c90f6_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_2f78473c90f6_4.items ≠ [] ∧ (∀ x ∈ check_2f78473c90f6_4.items, e.item x = .yes) ∧
      relationFact check_2f78473c90f6_4 e = .yes :=
  recorded_iff check_2f78473c90f6_4 e
example : tests check_2f78473c90f6_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三条（节选）　自治区消防工作遵循预防为主、防消结合的方针，按照党委统一领导、政府全面统筹、部门依法监管、单位具体负责、公民积极参与的原则，实行消防安全责任制。
明示工作方针与协调关系
-/
def check_a62c00e7ea04_3 : Rule :=
  ⟨"自治区消防工作遵循预防为主、防消结合的方针，按照党委统一领导、政府全面统筹、部门依法监管、单位具体负责、公民积极参与的原则，实行消防安全责任制。", ["预防为主", "防消结合"], .link⟩
theorem rule_a62c00e7ea04_3 (e : Evidence) :
    review check_a62c00e7ea04_3 e = .recorded ↔ e.scope check_a62c00e7ea04_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a62c00e7ea04_3.items ≠ [] ∧ (∀ x ∈ check_a62c00e7ea04_3.items, e.item x = .yes) ∧
      relationFact check_a62c00e7ea04_3 e = .yes :=
  recorded_iff check_a62c00e7ea04_3 e
example : tests check_a62c00e7ea04_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
