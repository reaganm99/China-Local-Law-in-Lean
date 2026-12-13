import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_25a3e998ed82_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_25a3e998ed82_3 (e : Evidence) :
    review check_25a3e998ed82_3 e = .recorded ↔ e.scope check_25a3e998ed82_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_25a3e998ed82_3.items ≠ [] ∧ (∀ x ∈ check_25a3e998ed82_3.items, e.item x = .yes) ∧
      relationFact check_25a3e998ed82_3 e = .yes :=
  recorded_iff check_25a3e998ed82_3 e
example : tests check_25a3e998ed82_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第五条（节选）　预防职务犯罪工作贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，构建内部预防、专门预防、社会预防相结合的防范体系。
明示工作方针与协调关系
-/
def check_8459f33416d3_5 : Rule :=
  ⟨"预防职务犯罪工作贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，构建内部预防、专门预防、社会预防相结合的防范体系。", ["标本兼治", "综合治理", "惩防并举", "注重预防"], .link⟩
theorem rule_8459f33416d3_5 (e : Evidence) :
    review check_8459f33416d3_5 e = .recorded ↔ e.scope check_8459f33416d3_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_8459f33416d3_5.items ≠ [] ∧ (∀ x ∈ check_8459f33416d3_5.items, e.item x = .yes) ∧
      relationFact check_8459f33416d3_5 e = .yes :=
  recorded_iff check_8459f33416d3_5 e
example : tests check_8459f33416d3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第四条（节选）　高句丽王城、王陵及贵族墓葬的保护和管理，坚持保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_37f9f0266aea_4 : Rule :=
  ⟨"高句丽王城、王陵及贵族墓葬的保护和管理，坚持保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_37f9f0266aea_4 (e : Evidence) :
    review check_37f9f0266aea_4 e = .recorded ↔ e.scope check_37f9f0266aea_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_37f9f0266aea_4.items ≠ [] ∧ (∀ x ∈ check_37f9f0266aea_4.items, e.item x = .yes) ∧
      relationFact check_37f9f0266aea_4 e = .yes :=
  recorded_iff check_37f9f0266aea_4 e
example : tests check_37f9f0266aea_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
