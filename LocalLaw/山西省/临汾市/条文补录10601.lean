import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十五条（节选）　经主席团决定不列入本次会议议程的议案，由主席团交有关专门委员会在市人民代表大会闭会后审议。
明列事项的承办核对
-/
def check_b6a7b4277352_35 : Rule :=
  ⟨"经主席团决定不列入本次会议议程的议案", .matter, "主席团交有关专门委员会在市人民代表大会闭会后审议"⟩
theorem rule_b6a7b4277352_35 (e : Evidence) :
    review check_b6a7b4277352_35 e = .recorded ↔ e.scope check_b6a7b4277352_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6a7b4277352_35 e = .yes ∧ e.office check_b6a7b4277352_35.handling = .yes ∧
      e.action check_b6a7b4277352_35.handling = .yes :=
  recorded_iff check_b6a7b4277352_35 e
example : tests check_b6a7b4277352_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十二条（节选）　市人民代表大会各专门委员会组成人员人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_b6a7b4277352_42 : Rule :=
  ⟨"市人民代表大会各专门委员会组成人员人选", .matter, "主席团在代表中提名"⟩
theorem rule_b6a7b4277352_42 (e : Evidence) :
    review check_b6a7b4277352_42 e = .recorded ↔ e.scope check_b6a7b4277352_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6a7b4277352_42 e = .yes ∧ e.office check_b6a7b4277352_42.handling = .yes ∧
      e.action check_b6a7b4277352_42.handling = .yes :=
  recorded_iff check_b6a7b4277352_42 e
example : tests check_b6a7b4277352_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十五条（节选）　常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议对法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_832ca0ef4d41_45 : Rule :=
  ⟨"常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议对法规草案修改稿进行审议"⟩
theorem rule_832ca0ef4d41_45 (e : Evidence) :
    review check_832ca0ef4d41_45 e = .recorded ↔ e.scope check_832ca0ef4d41_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_832ca0ef4d41_45 e = .yes ∧ e.office check_832ca0ef4d41_45.handling = .yes ∧
      e.action check_832ca0ef4d41_45.handling = .yes :=
  recorded_iff check_832ca0ef4d41_45 e
example : tests check_832ca0ef4d41_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
