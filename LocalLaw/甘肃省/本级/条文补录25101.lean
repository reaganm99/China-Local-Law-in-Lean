import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第三条（节选）　文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_a7cee6142817_3 : Rule :=
  ⟨"文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_a7cee6142817_3 (e : Evidence) :
    review check_a7cee6142817_3 e = .recorded ↔ e.scope check_a7cee6142817_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a7cee6142817_3.items ≠ [] ∧ (∀ x ∈ check_a7cee6142817_3.items, e.item x = .yes) ∧
      relationFact check_a7cee6142817_3 e = .yes :=
  recorded_iff check_a7cee6142817_3 e
example : tests check_a7cee6142817_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_94c68ecf1065_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_94c68ecf1065_3 (e : Evidence) :
    review check_94c68ecf1065_3 e = .recorded ↔ e.scope check_94c68ecf1065_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_94c68ecf1065_3.items ≠ [] ∧ (∀ x ∈ check_94c68ecf1065_3.items, e.item x = .yes) ∧
      relationFact check_94c68ecf1065_3 e = .yes :=
  recorded_iff check_94c68ecf1065_3 e
example : tests check_94c68ecf1065_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
