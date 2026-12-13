import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十五条（节选）　如遇极端天气，需要提前或者推迟供热时间，由县（市）人民政府做适当调整，并向社会公布。
明列事项的承办核对
-/
def check_81004d15fdac_15 : Rule :=
  ⟨"如遇极端天气，需要提前或者推迟供热时间", .matter, "县（市）人民政府做适当调整，并向社会公布"⟩
theorem rule_81004d15fdac_15 (e : Evidence) :
    review check_81004d15fdac_15 e = .recorded ↔ e.scope check_81004d15fdac_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_81004d15fdac_15 e = .yes ∧ e.office check_81004d15fdac_15.handling = .yes ∧
      e.action check_81004d15fdac_15.handling = .yes :=
  recorded_iff check_81004d15fdac_15 e
example : tests check_81004d15fdac_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
