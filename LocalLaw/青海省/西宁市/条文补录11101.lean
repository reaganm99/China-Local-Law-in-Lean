import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第四条（节选）　市政设施管理坚持统一规划、配套建设、协调发展、安全便民和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_972e51a6eb71_4 : Rule :=
  ⟨"市政设施管理坚持统一规划、配套建设、协调发展、安全便民和建设、养护、管理并重的原则。", ["统一规划", "配套建设", "协调发展", "安全便民和建设", "养护", "管理并重"], .link⟩
theorem rule_972e51a6eb71_4 (e : Evidence) :
    review check_972e51a6eb71_4 e = .recorded ↔ e.scope check_972e51a6eb71_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_972e51a6eb71_4.items ≠ [] ∧ (∀ x ∈ check_972e51a6eb71_4.items, e.item x = .yes) ∧
      relationFact check_972e51a6eb71_4 e = .yes :=
  recorded_iff check_972e51a6eb71_4 e
example : tests check_972e51a6eb71_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第四条（节选）　开发、利用、保护水资源和防治水害，坚持全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，实行计划用水、节约用水，发挥水资源的多种功能。
并列措施记录核对
-/
def check_87d5b40165a1_4 : Rule :=
  ⟨"开发、利用、保护水资源和防治水害，坚持全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，实行计划用水、节约用水，发挥水资源的多种功能。", ["全面规划", "统筹兼顾", "标本兼治", "综合利用", "讲求效益"], .series⟩
theorem rule_87d5b40165a1_4 (e : Evidence) :
    review check_87d5b40165a1_4 e = .recorded ↔ e.scope check_87d5b40165a1_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_87d5b40165a1_4.items ≠ [] ∧ (∀ x ∈ check_87d5b40165a1_4.items, e.item x = .yes) ∧
      relationFact check_87d5b40165a1_4 e = .yes :=
  recorded_iff check_87d5b40165a1_4 e
example : tests check_87d5b40165a1_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
