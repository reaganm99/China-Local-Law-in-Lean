import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_ca9dd422bfcd_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_ca9dd422bfcd_3 (e : Evidence) :
    review check_ca9dd422bfcd_3 e = .recorded ↔ e.scope check_ca9dd422bfcd_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_ca9dd422bfcd_3.items ≠ [] ∧ (∀ x ∈ check_ca9dd422bfcd_3.items, e.item x = .yes) ∧
      relationFact check_ca9dd422bfcd_3 e = .yes :=
  recorded_iff check_ca9dd422bfcd_3 e
example : tests check_ca9dd422bfcd_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三条（节选）　黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则，实行政府主导与社会参与、流域管理与属地管理、统一管理与分级负责相结合的工作机制。
明示工作方针与并列要求
-/
def check_74cfe4940d55_3 : Rule :=
  ⟨"黄河流域生态保护和高质量发展，坚持中国共产党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则，实行政府主导与社会参与、流域管理与属地管理、统一管理与分级负责相结合的工作机制。", ["重在保护", "要在治理"], .plain⟩
theorem rule_74cfe4940d55_3 (e : Evidence) :
    review check_74cfe4940d55_3 e = .recorded ↔ e.scope check_74cfe4940d55_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_74cfe4940d55_3.items ≠ [] ∧ (∀ x ∈ check_74cfe4940d55_3.items, e.item x = .yes) ∧
      relationFact check_74cfe4940d55_3 e = .yes :=
  recorded_iff check_74cfe4940d55_3 e
example : tests check_74cfe4940d55_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
