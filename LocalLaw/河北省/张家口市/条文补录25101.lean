import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第十三条（节选）　市、县级人民政府应当按照统筹规划、合理布局、严格控制的原则，适时调控烟花爆竹临时销售网点的布局和数量。
明示工作方针与并列要求
-/
def check_cadff61806c5_13 : Rule :=
  ⟨"市、县级人民政府应当按照统筹规划、合理布局、严格控制的原则，适时调控烟花爆竹临时销售网点的布局和数量。", ["统筹规划", "合理布局", "严格控制"], .plain⟩
theorem rule_cadff61806c5_13 (e : Evidence) :
    review check_cadff61806c5_13 e = .recorded ↔ e.scope check_cadff61806c5_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_cadff61806c5_13.items ≠ [] ∧ (∀ x ∈ check_cadff61806c5_13.items, e.item x = .yes) ∧
      relationFact check_cadff61806c5_13 e = .yes :=
  recorded_iff check_cadff61806c5_13 e
example : tests check_cadff61806c5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
