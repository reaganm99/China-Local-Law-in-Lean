import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三条（节选）　本市将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，构建亲清政商关系，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。
并列工作原则逐项记录
-/
def check_a7b60cb15b17_3 : Rule :=
  ⟨"本市将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，对中小企业特别是小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，构建亲清政商关系，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_a7b60cb15b17_3 (e : Evidence) :
    review check_a7b60cb15b17_3 e = .recorded ↔ e.scope check_a7b60cb15b17_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a7b60cb15b17_3.items ≠ [] ∧ (∀ x ∈ check_a7b60cb15b17_3.items, e.item x = .yes) ∧
      relationFact check_a7b60cb15b17_3 e = .yes :=
  recorded_iff check_a7b60cb15b17_3 e
example : tests check_a7b60cb15b17_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第十三条（节选）　学校按照业绩优先、兼顾公平的原则,制定学校内部工资分配方案。
并列工作原则逐项记录
-/
def check_95d79d4d917f_13 : Rule :=
  ⟨"学校按照业绩优先、兼顾公平的原则,制定学校内部工资分配方案。", ["业绩优先", "兼顾公平"], .plain⟩
theorem rule_95d79d4d917f_13 (e : Evidence) :
    review check_95d79d4d917f_13 e = .recorded ↔ e.scope check_95d79d4d917f_13.passage = .yes ∧ e.sameCase = .yes ∧
      check_95d79d4d917f_13.items ≠ [] ∧ (∀ x ∈ check_95d79d4d917f_13.items, e.item x = .yes) ∧
      relationFact check_95d79d4d917f_13 e = .yes :=
  recorded_iff check_95d79d4d917f_13 e
example : tests check_95d79d4d917f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第三条（节选）　物业管理实行党委领导下的业主自治、专业服务与政府监督管理和指导相结合的原则，发挥党建引领作用，建立健全党组织领导下居（村）民委员会、业主委员会、业主、物业服务人等共同参与的工作机制。
原则的逐项及关联记录
-/
def check_8eaa158c8689_3 : Rule :=
  ⟨"物业管理实行党委领导下的业主自治、专业服务与政府监督管理和指导相结合的原则，发挥党建引领作用，建立健全党组织领导下居（村）民委员会、业主委员会、业主、物业服务人等共同参与的工作机制。", ["党委领导下的业主自治", "专业服务与政府监督管理和指导相结合"], .link⟩
theorem rule_8eaa158c8689_3 (e : Evidence) :
    review check_8eaa158c8689_3 e = .recorded ↔ e.scope check_8eaa158c8689_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_8eaa158c8689_3.items ≠ [] ∧ (∀ x ∈ check_8eaa158c8689_3.items, e.item x = .yes) ∧
      relationFact check_8eaa158c8689_3 e = .yes :=
  recorded_iff check_8eaa158c8689_3 e
example : tests check_8eaa158c8689_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
