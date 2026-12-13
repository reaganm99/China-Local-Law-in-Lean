import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十四条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会提出关于法规草案修改情况和主要问题的报告，由会议进一步审议。
明列事项的承办核对
-/
def check_e7f25b64f67b_44 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会提出关于法规草案修改情况和主要问题的报告", .matter, "会议进一步审议"⟩
theorem rule_e7f25b64f67b_44 (e : Evidence) :
    review check_e7f25b64f67b_44 e = .recorded ↔ e.scope check_e7f25b64f67b_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e7f25b64f67b_44 e = .yes ∧ e.office check_e7f25b64f67b_44.handling = .yes ∧
      e.action check_e7f25b64f67b_44.handling = .yes :=
  recorded_iff check_e7f25b64f67b_44 e
example : tests check_e7f25b64f67b_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第四十五条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_e7f25b64f67b_45 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "会议对法规草案修改稿进行审议"⟩
theorem rule_e7f25b64f67b_45 (e : Evidence) :
    review check_e7f25b64f67b_45 e = .recorded ↔ e.scope check_e7f25b64f67b_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e7f25b64f67b_45 e = .yes ∧ e.office check_e7f25b64f67b_45.handling = .yes ∧
      e.action check_e7f25b64f67b_45.handling = .yes :=
  recorded_iff check_e7f25b64f67b_45 e
example : tests check_e7f25b64f67b_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第十九条（节选）　（三）道路、公共绿地、市政河道管理范围内的，由管理单位负责。
明示前提的承办核对
-/
def check_e5f345f5d0d8_19 : Rule :=
  ⟨"（三）道路、公共绿地、市政河道管理范围内的", .ifCase, "管理单位负责"⟩
theorem rule_e5f345f5d0d8_19 (e : Evidence) :
    review check_e5f345f5d0d8_19 e = .recorded ↔ e.scope check_e5f345f5d0d8_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e5f345f5d0d8_19 e = .yes ∧ e.office check_e5f345f5d0d8_19.handling = .yes ∧
      e.action check_e5f345f5d0d8_19.handling = .yes :=
  recorded_iff check_e5f345f5d0d8_19 e
example : tests check_e5f345f5d0d8_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
