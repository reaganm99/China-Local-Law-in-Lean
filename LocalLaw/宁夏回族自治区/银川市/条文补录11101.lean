import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第五条（节选）　市政设施管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_bf4c1a855f11_5 : Rule :=
  ⟨"市政设施管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。", ["统一规划", "配套建设", "协调发展和建设", "养护", "管理并重"], .link⟩
theorem rule_bf4c1a855f11_5 (e : Evidence) :
    review check_bf4c1a855f11_5 e = .recorded ↔ e.scope check_bf4c1a855f11_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_bf4c1a855f11_5.items ≠ [] ∧ (∀ x ∈ check_bf4c1a855f11_5.items, e.item x = .yes) ∧
      relationFact check_bf4c1a855f11_5 e = .yes :=
  recorded_iff check_bf4c1a855f11_5 e
example : tests check_bf4c1a855f11_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三条（节选）　西夏陵保护工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
并列工作原则逐项记录
-/
def check_0214f6837fd9_3 : Rule :=
  ⟨"西夏陵保护工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。", ["保护第一", "加强管理", "挖掘价值", "有效利用", "让文物活起来"], .plain⟩
theorem rule_0214f6837fd9_3 (e : Evidence) :
    review check_0214f6837fd9_3 e = .recorded ↔ e.scope check_0214f6837fd9_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_0214f6837fd9_3.items ≠ [] ∧ (∀ x ∈ check_0214f6837fd9_3.items, e.item x = .yes) ∧
      relationFact check_0214f6837fd9_3 e = .yes :=
  recorded_iff check_0214f6837fd9_3 e
example : tests check_0214f6837fd9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
