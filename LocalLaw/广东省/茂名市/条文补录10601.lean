import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十三条（节选）　常务委员会会议第二次审议地方性法规案，市人民代表大会法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议，由分组会议进一步审议。
明列事项的承办核对
-/
def check_ef6133525b40_43 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，市人民代表大会法制委员会提出关于法规草案修改情况的报告，印发常务委员会会议", .matter, "分组会议进一步审议"⟩
theorem rule_ef6133525b40_43 (e : Evidence) :
    review check_ef6133525b40_43 e = .recorded ↔ e.scope check_ef6133525b40_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ef6133525b40_43 e = .yes ∧ e.office check_ef6133525b40_43.handling = .yes ∧
      e.action check_ef6133525b40_43.handling = .yes :=
  recorded_iff check_ef6133525b40_43 e
example : tests check_ef6133525b40_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十四条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_ef6133525b40_44 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_ef6133525b40_44 (e : Evidence) :
    review check_ef6133525b40_44 e = .recorded ↔ e.scope check_ef6133525b40_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ef6133525b40_44 e = .yes ∧ e.office check_ef6133525b40_44.handling = .yes ∧
      e.action check_ef6133525b40_44.handling = .yes :=
  recorded_iff check_ef6133525b40_44 e
example : tests check_ef6133525b40_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第三十六条（节选）　宅基地所属区域的地形类型，由区（县级市）自然资源主管部门结合国土调查情况具体确定。
明列事项的承办核对
-/
def check_666a5303770d_36 : Rule :=
  ⟨"宅基地所属区域的地形类型", .matter, "区（县级市）自然资源主管部门结合国土调查情况具体确定"⟩
theorem rule_666a5303770d_36 (e : Evidence) :
    review check_666a5303770d_36 e = .recorded ↔ e.scope check_666a5303770d_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_666a5303770d_36 e = .yes ∧ e.office check_666a5303770d_36.handling = .yes ∧
      e.action check_666a5303770d_36.handling = .yes :=
  recorded_iff check_666a5303770d_36 e
example : tests check_666a5303770d_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
