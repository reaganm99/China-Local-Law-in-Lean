import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十条（节选）　责任主体不明确或者需要重新确定的，由县（市、区）人民政府确定。
明示前提的承办核对
-/
def check_9fe9c63433b4_10 : Rule :=
  ⟨"责任主体不明确或者需要重新确定的", .ifCase, "县（市、区）人民政府确定"⟩
theorem rule_9fe9c63433b4_10 (e : Evidence) :
    review check_9fe9c63433b4_10 e = .recorded ↔ e.scope check_9fe9c63433b4_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9fe9c63433b4_10 e = .yes ∧ e.office check_9fe9c63433b4_10.handling = .yes ∧
      e.action check_9fe9c63433b4_10.handling = .yes :=
  recorded_iff check_9fe9c63433b4_10 e
example : tests check_9fe9c63433b4_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十三条（节选）　业主人数少于五十人，且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_704841aea4cf_13 : Rule :=
  ⟨"业主人数少于五十人，且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_704841aea4cf_13 (e : Evidence) :
    review check_704841aea4cf_13 e = .recorded ↔ e.scope check_704841aea4cf_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_704841aea4cf_13 e = .yes ∧ e.office check_704841aea4cf_13.handling = .yes ∧
      e.action check_704841aea4cf_13.handling = .yes :=
  recorded_iff check_704841aea4cf_13 e
example : tests check_704841aea4cf_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十五条（节选）　养护责任人不明确或者有异议的，由县（市、区）人民政府古树名木主管部门确定。
明示前提的承办核对
-/
def check_b1187f136563_15 : Rule :=
  ⟨"养护责任人不明确或者有异议的", .ifCase, "县（市、区）人民政府古树名木主管部门确定"⟩
theorem rule_b1187f136563_15 (e : Evidence) :
    review check_b1187f136563_15 e = .recorded ↔ e.scope check_b1187f136563_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b1187f136563_15 e = .yes ∧ e.office check_b1187f136563_15.handling = .yes ∧
      e.action check_b1187f136563_15.handling = .yes :=
  recorded_iff check_b1187f136563_15 e
example : tests check_b1187f136563_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
