import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第十三条（节选）　本市对历史城区、大遗址以及其他历史文化遗产和构成西安历史文化名城城址环境的自然山水格局，以连点串线成片方式实行整体保护、系统保护、全面保护。
并列措施记录核对
-/
def check_d27836e9ba4b_13 : Rule :=
  ⟨"本市对历史城区、大遗址以及其他历史文化遗产和构成西安历史文化名城城址环境的自然山水格局，以连点串线成片方式实行整体保护、系统保护、全面保护。", ["整体保护", "系统保护", "全面保护"], .series⟩
theorem rule_d27836e9ba4b_13 (e : Evidence) :
    review check_d27836e9ba4b_13 e = .recorded ↔ e.scope check_d27836e9ba4b_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_d27836e9ba4b_13.items ≠ [] ∧ (∀ x ∈ check_d27836e9ba4b_13.items, e.item x = .yes) ∧
      relationFact check_d27836e9ba4b_13 e = .yes :=
  recorded_iff check_d27836e9ba4b_13 e
example : tests check_d27836e9ba4b_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第四条（节选）　本市出租汽车行业实行统一管理、合法经营、公平竞争、规范服务。
并列措施记录核对
-/
def check_64a2967834fa_4 : Rule :=
  ⟨"本市出租汽车行业实行统一管理、合法经营、公平竞争、规范服务。", ["统一管理", "合法经营", "公平竞争", "规范服务"], .series⟩
theorem rule_64a2967834fa_4 (e : Evidence) :
    review check_64a2967834fa_4 e = .recorded ↔ e.scope check_64a2967834fa_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_64a2967834fa_4.items ≠ [] ∧ (∀ x ∈ check_64a2967834fa_4.items, e.item x = .yes) ∧
      relationFact check_64a2967834fa_4 e = .yes :=
  recorded_iff check_64a2967834fa_4 e
example : tests check_64a2967834fa_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
