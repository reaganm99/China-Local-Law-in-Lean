import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第三条（节选）　本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等原则，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展营造良好环境。
并列工作原则逐项记录
-/
def check_8d41e432a84e_3 : Rule :=
  ⟨"本省将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等原则，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，为中小企业创立和发展营造良好环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_8d41e432a84e_3 (e : Evidence) :
    review check_8d41e432a84e_3 e = .recorded ↔ e.scope check_8d41e432a84e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_8d41e432a84e_3.items ≠ [] ∧ (∀ x ∈ check_8d41e432a84e_3.items, e.item x = .yes) ∧
      relationFact check_8d41e432a84e_3 e = .yes :=
  recorded_iff check_8d41e432a84e_3 e
example : tests check_8d41e432a84e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
