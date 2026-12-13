import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州元谋人遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107
原文节选
第三条（节选）　元谋人遗址保护工作坚持中国共产党的领导，以社会主义核心价值观为引领，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，维护遗址的真实性、完整性和文化延续性，实现遗址保护与经济社会发展、生态环境保护相协调。
并列工作原则逐项记录
-/
def check_faceed255dce_3 : Rule :=
  ⟨"元谋人遗址保护工作坚持中国共产党的领导，以社会主义核心价值观为引领，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，维护遗址的真实性、完整性和文化延续性，实现遗址保护与经济社会发展、生态环境保护相协调。", ["保护第一", "加强管理", "挖掘价值", "有效利用", "让文物活起来"], .plain⟩
theorem rule_faceed255dce_3 (e : Evidence) :
    review check_faceed255dce_3 e = .recorded ↔ e.scope check_faceed255dce_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_faceed255dce_3.items ≠ [] ∧ (∀ x ∈ check_faceed255dce_3.items, e.item x = .yes) ∧
      relationFact check_faceed255dce_3 e = .yes :=
  recorded_iff check_faceed255dce_3 e
example : tests check_faceed255dce_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
