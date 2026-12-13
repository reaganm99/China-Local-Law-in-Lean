import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第四条（节选）　对古茶树资源的保护管理和开发利用，应坚持保护优先、科学管理、有序开发、永续利用的原则，实现生态效益、经济效益和社会效益协调发展。
并列工作原则逐项记录
-/
def check_6ef9ae6f3ce0_4 : Rule :=
  ⟨"对古茶树资源的保护管理和开发利用，应坚持保护优先、科学管理、有序开发、永续利用的原则，实现生态效益、经济效益和社会效益协调发展。", ["保护优先", "科学管理", "有序开发", "永续利用"], .plain⟩
theorem rule_6ef9ae6f3ce0_4 (e : Evidence) :
    review check_6ef9ae6f3ce0_4 e = .recorded ↔ e.scope check_6ef9ae6f3ce0_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_6ef9ae6f3ce0_4.items ≠ [] ∧ (∀ x ∈ check_6ef9ae6f3ce0_4.items, e.item x = .yes) ∧
      relationFact check_6ef9ae6f3ce0_4 e = .yes :=
  recorded_iff check_6ef9ae6f3ce0_4 e
example : tests check_6ef9ae6f3ce0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
