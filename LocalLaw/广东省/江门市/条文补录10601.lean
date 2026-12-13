import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十二条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由常务委员会会议对地方性法规草案、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见进行初步审议。
明列事项的承办核对
-/
def check_3fd52927ae36_42 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明", .matter, "常务委员会会议对地方性法规草案、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见进行初步审议"⟩
theorem rule_3fd52927ae36_42 (e : Evidence) :
    review check_3fd52927ae36_42 e = .recorded ↔ e.scope check_3fd52927ae36_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3fd52927ae36_42 e = .yes ∧ e.office check_3fd52927ae36_42.handling = .yes ∧
      e.action check_3fd52927ae36_42.handling = .yes :=
  recorded_iff check_3fd52927ae36_42 e
example : tests check_3fd52927ae36_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十三条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况的报告，由会议进一步审议。
明列事项的承办核对
-/
def check_3fd52927ae36_43 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况的报告", .matter, "会议进一步审议"⟩
theorem rule_3fd52927ae36_43 (e : Evidence) :
    review check_3fd52927ae36_43 e = .recorded ↔ e.scope check_3fd52927ae36_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3fd52927ae36_43 e = .yes ∧ e.office check_3fd52927ae36_43.handling = .yes ∧
      e.action check_3fd52927ae36_43.handling = .yes :=
  recorded_iff check_3fd52927ae36_43 e
example : tests check_3fd52927ae36_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十四条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_3fd52927ae36_44 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "会议对地方性法规草案修改稿进行审议"⟩
theorem rule_3fd52927ae36_44 (e : Evidence) :
    review check_3fd52927ae36_44 e = .recorded ↔ e.scope check_3fd52927ae36_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3fd52927ae36_44 e = .yes ∧ e.office check_3fd52927ae36_44.handling = .yes ∧
      e.action check_3fd52927ae36_44.handling = .yes :=
  recorded_iff check_3fd52927ae36_44 e
example : tests check_3fd52927ae36_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十六条（节选）　常务委员会会议审议部分修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见，由会议对部分修改地方性法规的决定草案、废止地方性法规的决定草案进行审议。
明列事项的承办核对
-/
def check_3fd52927ae36_46 : Rule :=
  ⟨"常务委员会会议审议部分修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见", .matter, "会议对部分修改地方性法规的决定草案、废止地方性法规的决定草案进行审议"⟩
theorem rule_3fd52927ae36_46 (e : Evidence) :
    review check_3fd52927ae36_46 e = .recorded ↔ e.scope check_3fd52927ae36_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3fd52927ae36_46 e = .yes ∧ e.office check_3fd52927ae36_46.handling = .yes ∧
      e.action check_3fd52927ae36_46.handling = .yes :=
  recorded_iff check_3fd52927ae36_46 e
example : tests check_3fd52927ae36_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十四条（节选）　公告满一年无人主张权利或者无法确定权利人的，由县级人民政府代为管理。
明示前提的承办核对
-/
def check_0e2108622560_24 : Rule :=
  ⟨"公告满一年无人主张权利或者无法确定权利人的", .ifCase, "县级人民政府代为管理"⟩
theorem rule_0e2108622560_24 (e : Evidence) :
    review check_0e2108622560_24 e = .recorded ↔ e.scope check_0e2108622560_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0e2108622560_24 e = .yes ∧ e.office check_0e2108622560_24.handling = .yes ∧
      e.action check_0e2108622560_24.handling = .yes :=
  recorded_iff check_0e2108622560_24 e
example : tests check_0e2108622560_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
