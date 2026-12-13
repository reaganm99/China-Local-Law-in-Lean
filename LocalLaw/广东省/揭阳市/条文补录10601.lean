import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十六条（节选）　市人民代表大会常务委员会会议第一次审议地方性法规案时，在全体会议上听取提案人的说明，由分组会议对法规草案、市人民代表大会有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见进行初步审议。
明列事项的承办核对
-/
def check_7c8889f3aa24_46 : Rule :=
  ⟨"市人民代表大会常务委员会会议第一次审议地方性法规案时，在全体会议上听取提案人的说明", .matter, "分组会议对法规草案、市人民代表大会有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见进行初步审议"⟩
theorem rule_7c8889f3aa24_46 (e : Evidence) :
    review check_7c8889f3aa24_46 e = .recorded ↔ e.scope check_7c8889f3aa24_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c8889f3aa24_46 e = .yes ∧ e.office check_7c8889f3aa24_46.handling = .yes ∧
      e.action check_7c8889f3aa24_46.handling = .yes :=
  recorded_iff check_7c8889f3aa24_46 e
example : tests check_7c8889f3aa24_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十八条（节选）　市人民代表大会常务委员会会议第三次审议地方性法规案时，在全体会议上听取市人民代表大会法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_7c8889f3aa24_48 : Rule :=
  ⟨"市人民代表大会常务委员会会议第三次审议地方性法规案时，在全体会议上听取市人民代表大会法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_7c8889f3aa24_48 (e : Evidence) :
    review check_7c8889f3aa24_48 e = .recorded ↔ e.scope check_7c8889f3aa24_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c8889f3aa24_48 e = .yes ∧ e.office check_7c8889f3aa24_48.handling = .yes ∧
      e.action check_7c8889f3aa24_48.handling = .yes :=
  recorded_iff check_7c8889f3aa24_48 e
example : tests check_7c8889f3aa24_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
