import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三条（节选）　自治州住宅物业管理坚持党建引领、政府监管、业主自治的原则。
并列工作原则逐项记录
-/
def check_594403bd1123_3 : Rule :=
  ⟨"自治州住宅物业管理坚持党建引领、政府监管、业主自治的原则。", ["党建引领", "政府监管", "业主自治"], .plain⟩
theorem rule_594403bd1123_3 (e : Evidence) :
    review check_594403bd1123_3 e = .recorded ↔ e.scope check_594403bd1123_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_594403bd1123_3.items ≠ [] ∧ (∀ x ∈ check_594403bd1123_3.items, e.item x = .yes) ∧
      relationFact check_594403bd1123_3 e = .yes :=
  recorded_iff check_594403bd1123_3 e
example : tests check_594403bd1123_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
