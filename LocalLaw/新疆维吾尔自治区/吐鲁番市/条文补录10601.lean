import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十四条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，宣读地方性法规草案，并听取有关专门委员会的审议意见报告，由分组会议进行审议，召开全体会议就地方性法规草案中的主要问题进行审议。
明列事项的承办核对
-/
def check_6a70113aa015_34 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，宣读地方性法规草案，并听取有关专门委员会的审议意见报告", .matter, "分组会议进行审议，召开全体会议就地方性法规草案中的主要问题进行审议"⟩
theorem rule_6a70113aa015_34 (e : Evidence) :
    review check_6a70113aa015_34 e = .recorded ↔ e.scope check_6a70113aa015_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6a70113aa015_34 e = .yes ∧ e.office check_6a70113aa015_34.handling = .yes ∧
      e.action check_6a70113aa015_34.handling = .yes :=
  recorded_iff check_6a70113aa015_34 e
example : tests check_6a70113aa015_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十六条（节选）　常务委员会会议第二次审议地方性法规案时，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_6a70113aa015_36 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案时，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_6a70113aa015_36 (e : Evidence) :
    review check_6a70113aa015_36 e = .recorded ↔ e.scope check_6a70113aa015_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6a70113aa015_36 e = .yes ∧ e.office check_6a70113aa015_36.handling = .yes ∧
      e.action check_6a70113aa015_36.handling = .yes :=
  recorded_iff check_6a70113aa015_36 e
example : tests check_6a70113aa015_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的属于行政管理事项方面的地方性法规，在实施过程中出现具体应用问题的，由市人民政府进行解释，并报常务委员会备案。
明示前提的承办核对
-/
def check_6a70113aa015_55 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的属于行政管理事项方面的地方性法规，在实施过程中出现具体应用问题的", .ifCase, "市人民政府进行解释，并报常务委员会备案"⟩
theorem rule_6a70113aa015_55 (e : Evidence) :
    review check_6a70113aa015_55 e = .recorded ↔ e.scope check_6a70113aa015_55.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6a70113aa015_55 e = .yes ∧ e.office check_6a70113aa015_55.handling = .yes ∧
      e.action check_6a70113aa015_55.handling = .yes :=
  recorded_iff check_6a70113aa015_55 e
example : tests check_6a70113aa015_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十四条（节选）　对实施本市地方性法规有关具体问题的询问，由常务委员会法制工作机构研究后予以答复，并报常务委员会备案。
明列事项的承办核对
-/
def check_6a70113aa015_64 : Rule :=
  ⟨"对实施本市地方性法规有关具体问题的询问", .matter, "常务委员会法制工作机构研究后予以答复，并报常务委员会备案"⟩
theorem rule_6a70113aa015_64 (e : Evidence) :
    review check_6a70113aa015_64 e = .recorded ↔ e.scope check_6a70113aa015_64.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6a70113aa015_64 e = .yes ∧ e.office check_6a70113aa015_64.handling = .yes ∧
      e.action check_6a70113aa015_64.handling = .yes :=
  recorded_iff check_6a70113aa015_64 e
example : tests check_6a70113aa015_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第十五条（节选）　在植树造林、林木资源保护和管理等方面成绩显著的单位或者个人，由市、区（县）人民政府给予奖励。
明列事项的承办核对
-/
def check_25ff0a544b86_15 : Rule :=
  ⟨"在植树造林、林木资源保护和管理等方面成绩显著的单位或者个人", .matter, "市、区（县）人民政府给予奖励"⟩
theorem rule_25ff0a544b86_15 (e : Evidence) :
    review check_25ff0a544b86_15 e = .recorded ↔ e.scope check_25ff0a544b86_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_25ff0a544b86_15 e = .yes ∧ e.office check_25ff0a544b86_15.handling = .yes ∧
      e.action check_25ff0a544b86_15.handling = .yes :=
  recorded_iff check_25ff0a544b86_15 e
example : tests check_25ff0a544b86_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
