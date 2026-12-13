import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当坚持合理、适度和可持续的原则，有序推进文物资源的利用，挖掘文物的历史文化内涵，宣传民族文化，促进文物保护与旅游产业、公共文化事业的融合发展。
并列工作原则逐项记录
-/
def check_af0ef165764b_24 : Rule :=
  ⟨"自治州、县（市）人民政府应当坚持合理、适度和可持续的原则，有序推进文物资源的利用，挖掘文物的历史文化内涵，宣传民族文化，促进文物保护与旅游产业、公共文化事业的融合发展。", ["合理", "适度和可持续"], .plain⟩
theorem rule_af0ef165764b_24 (e : Evidence) :
    review check_af0ef165764b_24 e = .recorded ↔ e.scope check_af0ef165764b_24.passage = .yes ∧ e.sameCase = .yes ∧
      check_af0ef165764b_24.items ≠ [] ∧ (∀ x ∈ check_af0ef165764b_24.items, e.item x = .yes) ∧
      relationFact check_af0ef165764b_24 e = .yes :=
  recorded_iff check_af0ef165764b_24 e
example : tests check_af0ef165764b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三条（节选）　红色资源保护传承坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，实行党委领导、政府负责、部门协同、社会参与的工作机制，确保历史真实性、风貌完整性和文化延续性。
并列工作原则逐项记录
-/
def check_2f393b72f51d_3 : Rule :=
  ⟨"红色资源保护传承坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，实行党委领导、政府负责、部门协同、社会参与的工作机制，确保历史真实性、风貌完整性和文化延续性。", ["尊重史实", "科学认定", "分类保护", "分级管理", "合理利用", "强化教育", "永续传承"], .plain⟩
theorem rule_2f393b72f51d_3 (e : Evidence) :
    review check_2f393b72f51d_3 e = .recorded ↔ e.scope check_2f393b72f51d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_2f393b72f51d_3.items ≠ [] ∧ (∀ x ∈ check_2f393b72f51d_3.items, e.item x = .yes) ∧
      relationFact check_2f393b72f51d_3 e = .yes :=
  recorded_iff check_2f393b72f51d_3 e
example : tests check_2f393b72f51d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
