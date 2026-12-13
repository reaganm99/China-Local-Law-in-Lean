import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四十三条（节选）　立法规划和年度立法计划在实施过程中需要作适当调整的，由常务委员会法制工作委员会根据专门委员会和有关方面的建议提出调整意见，报请主任会议决定。
明示前提的承办核对
-/
def check_239aa8b2b51d_43 : Rule :=
  ⟨"立法规划和年度立法计划在实施过程中需要作适当调整的", .ifCase, "常务委员会法制工作委员会根据专门委员会和有关方面的建议提出调整意见，报请主任会议决定"⟩
theorem rule_239aa8b2b51d_43 (e : Evidence) :
    review check_239aa8b2b51d_43 e = .recorded ↔ e.scope check_239aa8b2b51d_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_239aa8b2b51d_43 e = .yes ∧ e.office check_239aa8b2b51d_43.handling = .yes ∧
      e.action check_239aa8b2b51d_43.handling = .yes :=
  recorded_iff check_239aa8b2b51d_43 e
example : tests check_239aa8b2b51d_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二条（节选）　实施生活垃圾分类管理的具体区域，由市、县（市、区）人民政府按照分步实施、稳步推进的原则确定，并向社会公布。
明列事项的承办核对
-/
def check_6b431ce82e03_2 : Rule :=
  ⟨"实施生活垃圾分类管理的具体区域", .matter, "市、县（市、区）人民政府按照分步实施、稳步推进的原则确定，并向社会公布"⟩
theorem rule_6b431ce82e03_2 (e : Evidence) :
    review check_6b431ce82e03_2 e = .recorded ↔ e.scope check_6b431ce82e03_2.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6b431ce82e03_2 e = .yes ∧ e.office check_6b431ce82e03_2.handling = .yes ∧
      e.action check_6b431ce82e03_2.handling = .yes :=
  recorded_iff check_6b431ce82e03_2 e
example : tests check_6b431ce82e03_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
