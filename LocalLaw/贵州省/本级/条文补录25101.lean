import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第五条（节选）　安顺屯堡文化遗产保护工作坚持保护为主、抢救第一、合理利用、传承发展、加强管理的方针，贯彻政府主导、社会协同、公众参与的原则，注重其真实性、整体性和传承性。
明示工作方针与并列要求
-/
def check_f0a9db752601_5 : Rule :=
  ⟨"安顺屯堡文化遗产保护工作坚持保护为主、抢救第一、合理利用、传承发展、加强管理的方针，贯彻政府主导、社会协同、公众参与的原则，注重其真实性、整体性和传承性。", ["保护为主", "抢救第一", "合理利用", "传承发展", "加强管理"], .plain⟩
theorem rule_f0a9db752601_5 (e : Evidence) :
    review check_f0a9db752601_5 e = .recorded ↔ e.scope check_f0a9db752601_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_f0a9db752601_5.items ≠ [] ∧ (∀ x ∈ check_f0a9db752601_5.items, e.item x = .yes) ∧
      relationFact check_f0a9db752601_5 e = .yes :=
  recorded_iff check_f0a9db752601_5 e
example : tests check_f0a9db752601_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二条（节选）　消防工作坚持中国共产党的领导，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_662daf1c56b6_2 : Rule :=
  ⟨"消防工作坚持中国共产党的领导，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_662daf1c56b6_2 (e : Evidence) :
    review check_662daf1c56b6_2 e = .recorded ↔ e.scope check_662daf1c56b6_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_662daf1c56b6_2.items ≠ [] ∧ (∀ x ∈ check_662daf1c56b6_2.items, e.item x = .yes) ∧
      relationFact check_662daf1c56b6_2 e = .yes :=
  recorded_iff check_662daf1c56b6_2 e
example : tests check_662daf1c56b6_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第四条（节选）　对非物质文化遗产实行保护为主、抢救第一、合理利用、传承发展的方针，坚持真实性和整体性的原则。
明示工作方针与并列要求
-/
def check_7fb59c48724e_4 : Rule :=
  ⟨"对非物质文化遗产实行保护为主、抢救第一、合理利用、传承发展的方针，坚持真实性和整体性的原则。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_7fb59c48724e_4 (e : Evidence) :
    review check_7fb59c48724e_4 e = .recorded ↔ e.scope check_7fb59c48724e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_7fb59c48724e_4.items ≠ [] ∧ (∀ x ∈ check_7fb59c48724e_4.items, e.item x = .yes) ∧
      relationFact check_7fb59c48724e_4 e = .yes :=
  recorded_iff check_7fb59c48724e_4 e
example : tests check_7fb59c48724e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
