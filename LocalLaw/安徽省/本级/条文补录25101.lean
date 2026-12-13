import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二条（节选）　文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_13b2d9a92c3e_2 : Rule :=
  ⟨"文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_13b2d9a92c3e_2 (e : Evidence) :
    review check_13b2d9a92c3e_2 e = .recorded ↔ e.scope check_13b2d9a92c3e_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_13b2d9a92c3e_2.items ≠ [] ∧ (∀ x ∈ check_13b2d9a92c3e_2.items, e.item x = .yes) ∧
      relationFact check_13b2d9a92c3e_2 e = .yes :=
  recorded_iff check_13b2d9a92c3e_2 e
example : tests check_13b2d9a92c3e_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作体系。
明示工作方针与协调关系
-/
def check_797aea3f5e44_2 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作体系。", ["预防为主", "防消结合"], .link⟩
theorem rule_797aea3f5e44_2 (e : Evidence) :
    review check_797aea3f5e44_2 e = .recorded ↔ e.scope check_797aea3f5e44_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_797aea3f5e44_2.items ≠ [] ∧ (∀ x ∈ check_797aea3f5e44_2.items, e.item x = .yes) ∧
      relationFact check_797aea3f5e44_2 e = .yes :=
  recorded_iff check_797aea3f5e44_2 e
example : tests check_797aea3f5e44_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
