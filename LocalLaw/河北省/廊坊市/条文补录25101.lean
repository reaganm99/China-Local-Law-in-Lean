import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四条（节选）　院前医疗急救服务是政府举办的公益事业，是卫生健康服务体系的重要组成部分，是基本公共服务和城市安全运行保障的重要内容，遵循统筹规划、整合资源、合理配置、提高效能的原则。
明示工作方针与并列要求
-/
def check_47fff0524dc5_4 : Rule :=
  ⟨"院前医疗急救服务是政府举办的公益事业，是卫生健康服务体系的重要组成部分，是基本公共服务和城市安全运行保障的重要内容，遵循统筹规划、整合资源、合理配置、提高效能的原则。", ["统筹规划", "整合资源", "合理配置", "提高效能"], .plain⟩
theorem rule_47fff0524dc5_4 (e : Evidence) :
    review check_47fff0524dc5_4 e = .recorded ↔ e.scope check_47fff0524dc5_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_47fff0524dc5_4.items ≠ [] ∧ (∀ x ∈ check_47fff0524dc5_4.items, e.item x = .yes) ∧
      relationFact check_47fff0524dc5_4 e = .yes :=
  recorded_iff check_47fff0524dc5_4 e
example : tests check_47fff0524dc5_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
