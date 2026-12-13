import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四条（节选）　工会审计遵循依法审计、服务大局、突出重点、注重实效的工作方针。
并列工作原则逐项记录
-/
def check_c6bac84f89d1_4 : Rule :=
  ⟨"工会审计遵循依法审计、服务大局、突出重点、注重实效的工作方针。", ["依法审计", "服务大局", "突出重点", "注重实效"], .plain⟩
theorem rule_c6bac84f89d1_4 (e : Evidence) :
    review check_c6bac84f89d1_4 e = .recorded ↔ e.scope check_c6bac84f89d1_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_c6bac84f89d1_4.items ≠ [] ∧ (∀ x ∈ check_c6bac84f89d1_4.items, e.item x = .yes) ∧
      relationFact check_c6bac84f89d1_4 e = .yes :=
  recorded_iff check_c6bac84f89d1_4 e
example : tests check_c6bac84f89d1_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
