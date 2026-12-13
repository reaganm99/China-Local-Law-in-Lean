import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_797c8ad1598d_25 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_797c8ad1598d_25 (e : Evidence) :
    review check_797c8ad1598d_25 e = .recorded ↔ e.scope check_797c8ad1598d_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_797c8ad1598d_25 e = .yes ∧ e.office check_797c8ad1598d_25.handling = .yes ∧
      e.action check_797c8ad1598d_25.handling = .yes :=
  recorded_iff check_797c8ad1598d_25 e
example : tests check_797c8ad1598d_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十四条（节选）　老旧住宅小区的供水管网、二次供水设施以及户表需要改造的，由市、县（区）人民政府组织城市供水行政主管部门和发展改革、住房和城乡建设管理等相关部门编制改造计划，并向社会公布。
明示前提的承办核对
-/
def check_b2664fadfd5f_14 : Rule :=
  ⟨"老旧住宅小区的供水管网、二次供水设施以及户表需要改造的", .ifCase, "市、县（区）人民政府组织城市供水行政主管部门和发展改革、住房和城乡建设管理等相关部门编制改造计划，并向社会公布"⟩
theorem rule_b2664fadfd5f_14 (e : Evidence) :
    review check_b2664fadfd5f_14 e = .recorded ↔ e.scope check_b2664fadfd5f_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2664fadfd5f_14 e = .yes ∧ e.office check_b2664fadfd5f_14.handling = .yes ∧
      e.action check_b2664fadfd5f_14.handling = .yes :=
  recorded_iff check_b2664fadfd5f_14 e
example : tests check_b2664fadfd5f_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第八条（节选）　对在爱国卫生工作中做出突出贡献的单位和个人，由市、县（区）人民政府按照有关规定，予以表彰、表扬和奖励。
明列事项的承办核对
-/
def check_43baf589ed49_8 : Rule :=
  ⟨"对在爱国卫生工作中做出突出贡献的单位和个人", .matter, "市、县（区）人民政府按照有关规定，予以表彰、表扬和奖励"⟩
theorem rule_43baf589ed49_8 (e : Evidence) :
    review check_43baf589ed49_8 e = .recorded ↔ e.scope check_43baf589ed49_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_43baf589ed49_8 e = .yes ∧ e.office check_43baf589ed49_8.handling = .yes ∧
      e.action check_43baf589ed49_8.handling = .yes :=
  recorded_iff check_43baf589ed49_8 e
example : tests check_43baf589ed49_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
