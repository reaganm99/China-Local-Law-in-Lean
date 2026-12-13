import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第三条（节选）　文物保护工作坚持中国共产党的领导，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
并列工作原则逐项记录
-/
def check_7ab21dc29727_3 : Rule :=
  ⟨"文物保护工作坚持中国共产党的领导，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。", ["保护第一", "加强管理", "挖掘价值", "有效利用", "让文物活起来"], .plain⟩
theorem rule_7ab21dc29727_3 (e : Evidence) :
    review check_7ab21dc29727_3 e = .recorded ↔ e.scope check_7ab21dc29727_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_7ab21dc29727_3.items ≠ [] ∧ (∀ x ∈ check_7ab21dc29727_3.items, e.item x = .yes) ∧
      relationFact check_7ab21dc29727_3 e = .yes :=
  recorded_iff check_7ab21dc29727_3 e
example : tests check_7ab21dc29727_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
