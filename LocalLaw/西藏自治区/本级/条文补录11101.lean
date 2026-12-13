import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第三条（节选）　促进中小企业发展，应当保护和激发市场主体活力，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展创造有利的环境。
并列工作原则逐项记录
-/
def check_f0133d5db50e_3 : Rule :=
  ⟨"促进中小企业发展，应当保护和激发市场主体活力，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展创造有利的环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_f0133d5db50e_3 (e : Evidence) :
    review check_f0133d5db50e_3 e = .recorded ↔ e.scope check_f0133d5db50e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_f0133d5db50e_3.items ≠ [] ∧ (∀ x ∈ check_f0133d5db50e_3.items, e.item x = .yes) ∧
      relationFact check_f0133d5db50e_3 e = .yes :=
  recorded_iff check_f0133d5db50e_3 e
example : tests check_f0133d5db50e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d25459ebc595_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d25459ebc595_2 (e : Evidence) :
    review check_d25459ebc595_2 e = .recorded ↔ e.scope check_d25459ebc595_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d25459ebc595_2.items ≠ [] ∧ (∀ x ∈ check_d25459ebc595_2.items, e.item x = .yes) ∧
      relationFact check_d25459ebc595_2 e = .yes :=
  recorded_iff check_d25459ebc595_2 e
example : tests check_d25459ebc595_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
