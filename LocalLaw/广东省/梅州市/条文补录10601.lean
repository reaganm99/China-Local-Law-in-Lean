import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十三条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见，由常务委员会分组会议对法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议。
明列事项的承办核对
-/
def check_91a94061c1d1_43 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见", .matter, "常务委员会分组会议对法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议"⟩
theorem rule_91a94061c1d1_43 (e : Evidence) :
    review check_91a94061c1d1_43 e = .recorded ↔ e.scope check_91a94061c1d1_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_91a94061c1d1_43 e = .yes ∧ e.office check_91a94061c1d1_43.handling = .yes ∧
      e.action check_91a94061c1d1_43.handling = .yes :=
  recorded_iff check_91a94061c1d1_43 e
example : tests check_91a94061c1d1_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十四条（节选）　常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况和主要问题的报告，印发常务委员会会议，由常务委员会分组会议进一步审议。
明列事项的承办核对
-/
def check_91a94061c1d1_44 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况和主要问题的报告，印发常务委员会会议", .matter, "常务委员会分组会议进一步审议"⟩
theorem rule_91a94061c1d1_44 (e : Evidence) :
    review check_91a94061c1d1_44 e = .recorded ↔ e.scope check_91a94061c1d1_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_91a94061c1d1_44 e = .yes ∧ e.office check_91a94061c1d1_44.handling = .yes ∧
      e.action check_91a94061c1d1_44.handling = .yes :=
  recorded_iff check_91a94061c1d1_44 e
example : tests check_91a94061c1d1_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第四十五条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由常务委员会分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_91a94061c1d1_45 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "常务委员会分组会议对法规草案修改稿进行审议"⟩
theorem rule_91a94061c1d1_45 (e : Evidence) :
    review check_91a94061c1d1_45 e = .recorded ↔ e.scope check_91a94061c1d1_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_91a94061c1d1_45 e = .yes ∧ e.office check_91a94061c1d1_45.handling = .yes ∧
      e.action check_91a94061c1d1_45.handling = .yes :=
  recorded_iff check_91a94061c1d1_45 e
example : tests check_91a94061c1d1_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
