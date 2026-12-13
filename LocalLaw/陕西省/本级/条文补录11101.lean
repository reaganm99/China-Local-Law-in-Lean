import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三条（节选）　本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和高质量发展营造稳定、公平、透明、可预期的环境。
并列工作原则逐项记录
-/
def check_4bdb5d66fb2b_3 : Rule :=
  ⟨"本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和高质量发展营造稳定、公平、透明、可预期的环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_4bdb5d66fb2b_3 (e : Evidence) :
    review check_4bdb5d66fb2b_3 e = .recorded ↔ e.scope check_4bdb5d66fb2b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_4bdb5d66fb2b_3.items ≠ [] ∧ (∀ x ∈ check_4bdb5d66fb2b_3.items, e.item x = .yes) ∧
      relationFact check_4bdb5d66fb2b_3 e = .yes :=
  recorded_iff check_4bdb5d66fb2b_3 e
example : tests check_4bdb5d66fb2b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织,实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_30bb1f1dd100_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织,实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_30bb1f1dd100_2 (e : Evidence) :
    review check_30bb1f1dd100_2 e = .recorded ↔ e.scope check_30bb1f1dd100_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_30bb1f1dd100_2.items ≠ [] ∧ (∀ x ∈ check_30bb1f1dd100_2.items, e.item x = .yes) ∧
      relationFact check_30bb1f1dd100_2 e = .yes :=
  recorded_iff check_30bb1f1dd100_2 e
example : tests check_30bb1f1dd100_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四条（节选）　本省对草原实行科学规划、全面保护、重点建设、合理利用、严格管理的方针。
并列工作原则逐项记录
-/
def check_f7d01ea47b07_4 : Rule :=
  ⟨"本省对草原实行科学规划、全面保护、重点建设、合理利用、严格管理的方针。", ["科学规划", "全面保护", "重点建设", "合理利用", "严格管理"], .plain⟩
theorem rule_f7d01ea47b07_4 (e : Evidence) :
    review check_f7d01ea47b07_4 e = .recorded ↔ e.scope check_f7d01ea47b07_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_f7d01ea47b07_4.items ≠ [] ∧ (∀ x ∈ check_f7d01ea47b07_4.items, e.item x = .yes) ∧
      relationFact check_f7d01ea47b07_4 e = .yes :=
  recorded_iff check_f7d01ea47b07_4 e
example : tests check_f7d01ea47b07_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第四条（节选）　野生植物资源坚持重点保护、科学繁育、合理利用、严格管理的原则。
并列工作原则逐项记录
-/
def check_dfa9e110d150_4 : Rule :=
  ⟨"野生植物资源坚持重点保护、科学繁育、合理利用、严格管理的原则。", ["重点保护", "科学繁育", "合理利用", "严格管理"], .plain⟩
theorem rule_dfa9e110d150_4 (e : Evidence) :
    review check_dfa9e110d150_4 e = .recorded ↔ e.scope check_dfa9e110d150_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_dfa9e110d150_4.items ≠ [] ∧ (∀ x ∈ check_dfa9e110d150_4.items, e.item x = .yes) ∧
      relationFact check_dfa9e110d150_4 e = .yes :=
  recorded_iff check_dfa9e110d150_4 e
example : tests check_dfa9e110d150_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
