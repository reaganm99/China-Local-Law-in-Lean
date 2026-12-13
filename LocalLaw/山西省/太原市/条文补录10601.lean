import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十九条（节选）　因保护古树名木，对有关单位或者个人造成财产损失的，由市、县（市、区）人民政府给予适当补偿。
明示前提的承办核对
-/
def check_0b4e1c458090_19 : Rule :=
  ⟨"因保护古树名木，对有关单位或者个人造成财产损失的", .ifCase, "市、县（市、区）人民政府给予适当补偿"⟩
theorem rule_0b4e1c458090_19 (e : Evidence) :
    review check_0b4e1c458090_19 e = .recorded ↔ e.scope check_0b4e1c458090_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0b4e1c458090_19 e = .yes ∧ e.office check_0b4e1c458090_19.handling = .yes ∧
      e.action check_0b4e1c458090_19.handling = .yes :=
  recorded_iff check_0b4e1c458090_19 e
example : tests check_0b4e1c458090_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十四条（节选）　市容环境卫生责任区的具体范围和责任要求，由市或者县（市、区）市容环境卫生主管部门书面通知责任人。
明列事项的承办核对
-/
def check_978e1ca95937_14 : Rule :=
  ⟨"市容环境卫生责任区的具体范围和责任要求", .matter, "市或者县（市、区）市容环境卫生主管部门书面通知责任人"⟩
theorem rule_978e1ca95937_14 (e : Evidence) :
    review check_978e1ca95937_14 e = .recorded ↔ e.scope check_978e1ca95937_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_978e1ca95937_14 e = .yes ∧ e.office check_978e1ca95937_14.handling = .yes ∧
      e.action check_978e1ca95937_14.handling = .yes :=
  recorded_iff check_978e1ca95937_14 e
example : tests check_978e1ca95937_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第七十七条（节选）　对实施本市地方性法规的有关具体问题的询问，由常务委员会法制工作委员会研究予以答复，并报常务委员会备案。
明列事项的承办核对
-/
def check_ed9f88aacf0d_77 : Rule :=
  ⟨"对实施本市地方性法规的有关具体问题的询问", .matter, "常务委员会法制工作委员会研究予以答复，并报常务委员会备案"⟩
theorem rule_ed9f88aacf0d_77 (e : Evidence) :
    review check_ed9f88aacf0d_77 e = .recorded ↔ e.scope check_ed9f88aacf0d_77.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ed9f88aacf0d_77 e = .yes ∧ e.office check_ed9f88aacf0d_77.handling = .yes ∧
      e.action check_ed9f88aacf0d_77.handling = .yes :=
  recorded_iff check_ed9f88aacf0d_77 e
example : tests check_ed9f88aacf0d_77 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
