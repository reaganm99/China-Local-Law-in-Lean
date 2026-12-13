import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十九条（节选）　代表在任期内，因故出缺，由原选举单位或者原选区补选。
明列事项的承办核对
-/
def check_da67b11b6fa3_59 : Rule :=
  ⟨"代表在任期内，因故出缺", .matter, "原选举单位或者原选区补选"⟩
theorem rule_da67b11b6fa3_59 (e : Evidence) :
    review check_da67b11b6fa3_59 e = .recorded ↔ e.scope check_da67b11b6fa3_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_da67b11b6fa3_59 e = .yes ∧ e.office check_da67b11b6fa3_59.handling = .yes ∧
      e.action check_da67b11b6fa3_59.handling = .yes :=
  recorded_iff check_da67b11b6fa3_59 e
example : tests check_da67b11b6fa3_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十七条（节选）　凡报经农业技术推广部门审核批准推广的农业技术，由审核批准的农业技术推广部门对推广后果承担责任。
明列事项的承办核对
-/
def check_70da0b228b39_17 : Rule :=
  ⟨"凡报经农业技术推广部门审核批准推广的农业技术", .matter, "审核批准的农业技术推广部门对推广后果承担责任"⟩
theorem rule_70da0b228b39_17 (e : Evidence) :
    review check_70da0b228b39_17 e = .recorded ↔ e.scope check_70da0b228b39_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_70da0b228b39_17 e = .yes ∧ e.office check_70da0b228b39_17.handling = .yes ∧
      e.action check_70da0b228b39_17.handling = .yes :=
  recorded_iff check_70da0b228b39_17 e
example : tests check_70da0b228b39_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
