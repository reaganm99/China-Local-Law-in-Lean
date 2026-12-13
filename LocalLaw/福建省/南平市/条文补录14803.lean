import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十九条（节选）　城市生活垃圾按照减量化、资源化、无害化的原则处理，做到分类投放、收集、运输、处置和综合利用。
并列工作原则逐项记录
-/
def check_0d5594b6f57e_29 : Rule :=
  ⟨"城市生活垃圾按照减量化、资源化、无害化的原则处理，做到分类投放、收集、运输、处置和综合利用。", ["减量化", "资源化", "无害化"], .plain⟩
theorem rule_0d5594b6f57e_29 (e : Evidence) :
    review check_0d5594b6f57e_29 e = .recorded ↔ e.scope check_0d5594b6f57e_29.passage = .yes ∧ e.sameCase = .yes ∧
      check_0d5594b6f57e_29.items ≠ [] ∧ (∀ x ∈ check_0d5594b6f57e_29.items, e.item x = .yes) ∧
      relationFact check_0d5594b6f57e_29 e = .yes :=
  recorded_iff check_0d5594b6f57e_29 e
example : tests check_0d5594b6f57e_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
