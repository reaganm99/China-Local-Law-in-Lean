import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十七条（节选）　常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议对法规草案修改稿进行审议。
所列节点之后的承办核对
-/
def check_a4984693d1e8_47 : Rule :=
  ⟨"常务委员会会议第二次审议法规案时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议对法规草案修改稿进行审议"⟩
theorem rule_a4984693d1e8_47 (e : Evidence) :
    review check_a4984693d1e8_47 e = .recorded ↔ e.scope check_a4984693d1e8_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a4984693d1e8_47 e = .yes ∧ e.office check_a4984693d1e8_47.handling = .yes ∧
      e.action check_a4984693d1e8_47.handling = .yes :=
  recorded_iff check_a4984693d1e8_47 e
example : tests check_a4984693d1e8_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十九条（节选）　需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议、联组会议或者全体会议进行审议。
所列节点之后的承办核对
-/
def check_a4984693d1e8_49 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后", .later, "分组会议、联组会议或者全体会议进行审议"⟩
theorem rule_a4984693d1e8_49 (e : Evidence) :
    review check_a4984693d1e8_49 e = .recorded ↔ e.scope check_a4984693d1e8_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a4984693d1e8_49 e = .yes ∧ e.office check_a4984693d1e8_49.handling = .yes ∧
      e.action check_a4984693d1e8_49.handling = .yes :=
  recorded_iff check_a4984693d1e8_49 e
example : tests check_a4984693d1e8_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第十条（节选）　业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_c1de956f4ed7_10 : Rule :=
  ⟨"业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_c1de956f4ed7_10 (e : Evidence) :
    review check_c1de956f4ed7_10 e = .recorded ↔ e.scope check_c1de956f4ed7_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c1de956f4ed7_10 e = .yes ∧ e.office check_c1de956f4ed7_10.handling = .yes ∧
      e.action check_c1de956f4ed7_10.handling = .yes :=
  recorded_iff check_c1de956f4ed7_10 e
example : tests check_c1de956f4ed7_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
